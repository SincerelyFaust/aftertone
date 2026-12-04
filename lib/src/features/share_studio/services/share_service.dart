import 'package:aftertone/src/core/permissions/models/app_permission_access.dart';
import 'package:aftertone/src/core/permissions/services/app_permission_service.dart';
import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:gal/gal.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';

/// Platform sharing, clipboard and gallery operations.
class ShareService {
  const new(this._permissions);

  final AppPermissionService _permissions;

  Future<AppPermissionAccess> requestGalleryAccess() async {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return await _permissions.request(
        Permission.photosAddOnly,
        allowLimited: true,
      );
    }
    if (defaultTargetPlatform == TargetPlatform.android) {
      // Gal knows whether this Android version needs legacy storage access.
      // Modern MediaStore writes need no permission to read the user's photos.
      if (await Gal.hasPermission()) return AppPermissionAccess.granted;
      return await _permissions.request(Permission.storage);
    }
    return AppPermissionAccess.denied;
  }

  Future<bool> openSettings() => _permissions.openSettings();

  Future<void> saveImage(Uint8List bytes) => Gal.putImageBytes(
    bytes,
    name: 'aftertone-${DateTime.now().millisecondsSinceEpoch}',
  );

  Future<void> copyLyrics(String lyrics) =>
      Clipboard.setData(ClipboardData(text: lyrics));

  Future<void> shareSelection(SavedLines selection, {Rect? origin}) async {
    final text =
        '${selection.text}\n\n— ${selection.song.trackName}, '
        '${selection.song.artistName}\nAftertone';
    await SharePlus.instance.share(
      ShareParams(text: text, sharePositionOrigin: origin),
    );
  }

  Future<void> shareImage(Uint8List bytes, {Rect? origin}) async {
    await SharePlus.instance.share(
      ShareParams(
        files: [
          XFile.fromData(bytes, mimeType: 'image/png', name: 'aftertone.png'),
        ],
        fileNameOverrides: ['aftertone.png'],
        sharePositionOrigin: origin,
      ),
    );
  }
}
