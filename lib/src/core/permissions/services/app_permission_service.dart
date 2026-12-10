import 'package:aftertone/src/core/permissions/models/app_permission_access.dart';
import 'package:permission_handler/permission_handler.dart';

/// Centralizes permission checks, requests and device Settings access.
///
/// Callers decide which permission is required and whether a limited grant
/// is sufficient, without depending on photo-specific types or messages.
class AppPermissionService {
  const new();

  Future<AppPermissionAccess> check(
    Permission permission, {
    bool allowLimited = false,
  }) async => _access(await permission.status, allowLimited: allowLimited);

  Future<AppPermissionAccess> request(
    Permission permission, {
    bool allowLimited = false,
  }) async => _access(await permission.request(), allowLimited: allowLimited);

  AppPermissionAccess _access(
    PermissionStatus status, {
    required bool allowLimited,
  }) {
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
