
import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  /// Request Storage/Media Permissions (Scoped Storage Compliant)
  static Future<bool> requestStorageAccess() async {
    final List<Permission> permissions = [
      Permission.storage,
      Permission.photos,
      Permission.manageExternalStorage,
    ];

    for (var permission in permissions) {
      if (await permission.isGranted) return true;
    }

    // Request each permission sequentially until granted
    for (var permission in permissions) {
      if (await permission.request().isGranted) return true;
    }

    return false; // All Denied
  }

  /// Check if any of the permissions are permanently denied
  static Future<bool> isStoragePermanentlyDenied() async {
    final List<Permission> permissions = [
      Permission.storage,
      Permission.photos,
      Permission.manageExternalStorage,
    ];

    for (var permission in permissions) {
      if (await permission.isPermanentlyDenied) return true;
    }

    return false;
  }

  /// Open App Settings
  static Future<void> openSettings() async {
    await openAppSettings();
  }
}
