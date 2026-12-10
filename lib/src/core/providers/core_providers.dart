import 'package:aftertone/src/core/clipboard/services/clipboard_service.dart';
import 'package:aftertone/src/core/gallery/services/gallery_service.dart';
import 'package:aftertone/src/core/permissions/services/app_permission_service.dart';
import 'package:aftertone/src/core/rendering/widget_image_renderer.dart';
import 'package:aftertone/src/core/sharing/services/share_service.dart';
import 'package:aftertone/src/core/storage/preferences_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// App-wide preferences storage. Feature-specific preferences have their own
/// providers in the owning feature.
final preferencesStoreProvider = Provider<PreferencesStore>(
  (ref) =>
      throw StateError('PreferencesStore must be initialized before runApp.'),
);

final widgetImageRendererProvider = Provider<WidgetImageRenderer>(
  (ref) => const WidgetImageRenderer(),
);

final appPermissionServiceProvider = Provider<AppPermissionService>(
  (ref) => const AppPermissionService(),
);

final galleryServiceProvider = Provider<GalleryService>(
  (ref) => GalleryService(ref.watch(appPermissionServiceProvider)),
);

final shareServiceProvider = Provider<ShareService>(
  (ref) => const ShareService(),
);

final clipboardServiceProvider = Provider<ClipboardService>(
  (ref) => const ClipboardService(),
);
