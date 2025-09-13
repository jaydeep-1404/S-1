import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sufalamtech_s_application_2/core/services/permission_service.dart';

class DownloadService {
  final Map<String, String> _downloadedFiles = {};
  final Set<String> _downloadsInProgress = {};

  Future<bool> downloadToDownloadsFolder({
    required BuildContext ctx,
    required String url,
    required String fileName,
    required String docId,
  }) async {
    if (_downloadsInProgress.contains(docId)) {
      _showSnackBar(ctx, 'Download already in progress.');
      return false;
    }

    _downloadsInProgress.add(docId);

    final permissionGranted = await PermissionService.requestStorageAccess();
    if (!permissionGranted) {
      final isPermanentlyDenied = await PermissionService.isStoragePermanentlyDenied();

      if (isPermanentlyDenied) {
        _showPermissionDeniedSnackBar(ctx);
      } else {
        _showSnackBar(ctx, 'Storage permission denied.');
      }

      _downloadsInProgress.remove(docId);
      return false;
    }

    final downloadsDir = Directory('/storage/emulated/0/Download');
    String newFileName = _sanitizeFileName(fileName);
    String filePath = '${downloadsDir.path}/$newFileName';
    File file = File(filePath);

    int duplicateCounter = 1;
    while (await file.exists()) {
      final nameWithoutExtension = fileName.contains('.')
          ? fileName.substring(0, fileName.lastIndexOf('.'))
          : fileName;
      final extension = fileName.contains('.')
          ? fileName.substring(fileName.lastIndexOf('.'))
          : '';

      newFileName = '${nameWithoutExtension}_$duplicateCounter$extension';
      filePath = '${downloadsDir.path}/$newFileName';
      file = File(filePath);
      duplicateCounter++;
    }

    try {
      final taskId = await FlutterDownloader.enqueue(
        url: url,
        savedDir: downloadsDir.path,
        fileName: newFileName,
        showNotification: true,
        openFileFromNotification: true,
      );

      if (taskId == null) {
        _showSnackBar(ctx, 'Failed to start download.');
        return false;
      }

      _downloadedFiles[docId] = filePath;

      return true;
    } catch (e, stack) {
      debugPrint('Download failed: $e');
      debugPrint('Stack trace: $stack');
      _showSnackBar(ctx, 'Download failed: ${e.toString()}');
      return false;
    } finally {
      _downloadsInProgress.remove(docId);
    }
  }

  bool isDownloading(String docId) => _downloadsInProgress.contains(docId);

  Future<void> preloadFile({
    required String url,
    required String fileName,
    required String docId,
  }) async {
    if (_downloadedFiles.containsKey(docId) &&
        await File(_downloadedFiles[docId]!).exists()) return;

    final permissionGranted = await PermissionService.requestStorageAccess();
    if (!permissionGranted) return;

    try {
      final dir = await getTemporaryDirectory();
      final filePath = '${dir.path}/$fileName';

      await Dio().download(url, filePath);
      _downloadedFiles[docId] = filePath;
    } catch (e) {
      debugPrint('Preload failed: $e');
    }
  }

  Future<void> shareDocument(BuildContext ctx, String docId, String title) async {
    final filePath = _downloadedFiles[docId];

    if (filePath != null && await File(filePath).exists()) {
      await Share.shareXFiles([XFile(filePath)], text: title);
    } else {
      _showSnackBar(ctx, 'Please download the document first.');
    }
  }

  Future<void> shareDocumentUrl(BuildContext ctx, String url, String title) async {
    try {
      await Share.share(
        "$title\n\n$url",
      );
    } catch (e) {
      _showSnackBar(ctx, 'Unable to share document.');
    }
  }

  String? getDownloadedFilePath(String docId) => _downloadedFiles[docId];

  bool isPdf(String url) => url.toLowerCase().endsWith('.pdf');
  bool isImage(String url) =>
      url.toLowerCase().endsWith('.jpg') ||
          url.toLowerCase().endsWith('.jpeg') ||
          url.toLowerCase().endsWith('.png') ||
          url.toLowerCase().endsWith('.webp');

  void _showSnackBar(BuildContext ctx, String msg) => ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: Text(msg)));

  void _showPermissionDeniedSnackBar(BuildContext ctx) {
    ScaffoldMessenger.of(ctx).showSnackBar(
      SnackBar(
        content: const Text('Storage permission is permanently denied. Please enable it in App Settings.',),
        action: SnackBarAction(
          label: 'Open',
          onPressed: () => PermissionService.openSettings(),
        ),
      ),
    );
  }

  String _sanitizeFileName(String fileName) {
    String sanitized = fileName.replaceAll(RegExp(r'\s+'), "_");
    sanitized = sanitized.replaceAll(RegExp(r'[<>:"/\\|?*]'), "_");
    return sanitized;
  }

}
