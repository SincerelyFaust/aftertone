import 'package:aftertone/src/core/permissions/models/app_permission_access.dart';
import 'package:permission_handler/permission_handler.dart';

/// Centralizes permission_handler status mapping and device Settings access.
///
/// Feature services decide *which* permission is required and whether a
/// limited grant is sufficient. Other features can reuse this service without
/// depending on photo-specific types or messages.
class AppPermissionService {
  const new();

  Future<AppPermissionAccess> request(
    Permission permission, {
    bool allowLimited = false,
  }) async {
    final status = await permission.request();
    if (status.isGranted || (allowLimited && status.isLimited)) {
      return AppPermissionAccess.granted;
    }
    if (status.isPermanentlyDenied || status.isRestricted) {
      return AppPermissionAccess.blocked;
    }
    return AppPermissionAccess.denied;
  }

  Future<bool> openSettings() => openAppSettings();
}
