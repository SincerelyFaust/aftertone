import 'package:aftertone/src/core/permissions/models/app_permission_access.dart';
import 'package:aftertone/src/core/permissions/services/app_permission_service.dart';
import 'package:flutter/foundation.dart';
import 'package:gal/gal.dart';
import 'package:permission_handler/permission_handler.dart';

/// Device gallery writes and the permissions required to perform them.
/// Permission prompts and image saving stay separate so callers can request
/// access before doing expensive work such as rendering an image.
class GalleryService {
  const new(this._permissions);

  final AppPermissionService _permissions;

  Future<AppPermissionAccess> checkAccess() async {
    if (kIsWeb) return AppPermissionAccess.denied;
    switch (defaultTargetPlatform) {
      case TargetPlatform.iOS:
        return await _permissions.check(
          Permission.photosAddOnly,
          allowLimited: true,
        );
      case TargetPlatform.android:
        // Modern MediaStore writes need no permission to read photos. Gal
        // determines whether legacy storage permission is actually needed.
        if (await Gal.hasPermission()) return AppPermissionAccess.granted;
        return await _permissions.check(Permission.storage);
      case TargetPlatform.fuchsia:
      case TargetPlatform.linux:
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
        return AppPermissionAccess.denied;
    }
  }

  Future<AppPermissionAccess> requestAccess() async {
    final access = await checkAccess();
    if (access != AppPermissionAccess.denied || kIsWeb) return access;
    return switch (defaultTargetPlatform) {
      TargetPlatform.iOS => await _permissions.request(
        Permission.photosAddOnly,
        allowLimited: true,
      ),
      TargetPlatform.android => await _permissions.request(Permission.storage),
      TargetPlatform.fuchsia ||
      TargetPlatform.linux ||
      TargetPlatform.macOS ||
      TargetPlatform.windows => AppPermissionAccess.denied,
    };
  }

  /// Recheck access at the point of saving rather than explicitly requesting
  /// permission from an image export or a loading overlay.
  Future<void> saveImage(Uint8List bytes, {String? name}) async {
    if (await checkAccess() != AppPermissionAccess.granted) {
      throw StateError('Gallery access is unavailable');
    }
    await Gal.putImageBytes(
      bytes,
      name: name ?? 'aftertone-${DateTime.now().millisecondsSinceEpoch}',
    );
  }
}
