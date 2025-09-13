import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/services/download_service.dart';

class DocDownloadProvider extends ChangeNotifier {
  final DownloadService _downloadService = DownloadService();

  bool isDownloading = false;

  /// Download Document and manage UI state
  Future<void> downloadDocument(BuildContext context, String url, String fileName, String docId) async {
    isDownloading = true;
    notifyListeners();

    await _downloadService.downloadToDownloadsFolder(
      ctx: context,
      url: url,
      fileName: fileName,
      docId: docId,
    );

    isDownloading = false;
    notifyListeners();
  }

  /// Preload Document (for viewer)
  Future<void> loadDocument(String url, String fileName, String documentId) async {
    isDownloading = true;
    notifyListeners();

    await _downloadService.preloadFile(
      url: url,
      fileName: fileName,
      docId: documentId,
    );

    isDownloading = false;
    notifyListeners();
  }

  /// Share Document
  Future<void> shareDocument(BuildContext context, String docId, String title) async {
    await _downloadService.shareDocumentUrl(context, docId, title);
  }

  /// Get Local Cached Path of Document
  String? getDownloadedFilePath(String docId) {
    return _downloadService.getDownloadedFilePath(docId);
  }

  /// File Type Helpers
  bool isPdf(String url) => _downloadService.isPdf(url);
  bool isImage(String url) => _downloadService.isImage(url);

  String getFileName(String url, String? id) {
    try {
      final uri = Uri.parse(url);
      final fileName = uri.pathSegments.last;
      final extension = fileName.split('.').last.toLowerCase();

      if (extension == "pdf") {
        return "$id.pdf";
      } else {
        return "$id.$extension";
      }
    } catch (_) {
      return "$id.unknown";
    }
  }

  DocumentFileType? getFileType(String url) {
    try {
      final uri = Uri.parse(url);
      final fileName = uri.pathSegments.last;
      final extension = fileName.split('.').last.toLowerCase();

      if (extension == "pdf") {
        return DocumentFileType.pdf;
      } else if (["png", "jpg", "jpeg", "gif", "bmp", "webp"].contains(extension)) {
        return DocumentFileType.image;
      }
    } catch (_) {}

    return DocumentFileType.unknown;
  }

}

enum DocumentFileType {
  pdf,
  image,
  unknown,
}