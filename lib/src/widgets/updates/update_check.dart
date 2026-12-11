import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/loading/app_loading.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/core/providers/package_info_provider.dart';
import 'package:aftertone/src/core/updates/models/app_release.dart';
import 'package:aftertone/src/core/updates/providers/update_providers.dart';
import 'package:aftertone/src/core/updates/services/update_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

/// Shared presentation for startup and explicit checks. Background failures
/// are silent; a manual check always reports its result.
Future<void> checkForUpdates(
  BuildContext context,
  WidgetRef ref, {
  bool automatic = false,
}) async {
  if (!UpdateService.isSupported) return;
  final controller = ref.read(updateCheckControllerProvider.notifier);
  final service = ref.read(updateServiceProvider);
  final preferences = ref.read(updatePreferencesProvider);
  final package = ref.read(packageInfoProvider);

  await controller.run(() async {
    final AppRelease? release;
    try {
      release = await service.check(
        installedVersion: package.version,
        platform: defaultTargetPlatform,
      );
    } on Object {
      if (!automatic && context.mounted) {
        context.showMessage(context.t.updates.checkError);
      }
      return;
    }
    if (!context.mounted) return;

    final update = release;
    if (update == null) {
      if (!automatic) context.showMessage(context.t.updates.upToDate);
      return;
    }
    if (automatic) {
      try {
        if (await preferences.getSkippedVersion() ==
            update.version.toString()) {
          return;
        }
      } on Object {
        // Unavailable preferences should not prevent an update notification.
      }
      if (!context.mounted) return;
      if (AppLoading.isBusy ||
          WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) {
        return;
      }
    }
    final action = await showDialog<_UpdateAction>(
      context: context,
      builder: (context) => _UpdateDialog(release: update),
    );
    if (!context.mounted) return;
    switch (action) {
      case _UpdateAction.skip:
        try {
          await preferences.skip(update.version.toString());
        } on Object {
          if (context.mounted) context.showMessage(context.t.common.saveError);
        }
      case _UpdateAction.download:
        await _openLink(context, update.downloadUri);
      case _UpdateAction.later:
      case null:
        break;
    }
  });
}

enum _UpdateAction { later, skip, download }

Future<void> _openLink(BuildContext context, Uri uri) async {
  try {
    if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
  } on Object {
    // Treat a missing browser and plugin failures the same way.
  }
  if (context.mounted) context.showMessage(context.t.updates.openError);
}

/// The release's formatted Markdown stays on the website. Preview it as
/// plain text, or the complete body if no such heading exists.
String _notesPreview(String notes) {
  final heading = RegExp(
    r'^#{1,6}\s+What.s (?:new|included)\s*$',
    caseSensitive: false,
    multiLine: true,
  ).firstMatch(notes);
  final body = heading == null ? notes : notes.substring(heading.end).trim();
  final nextHeading = heading == null
      ? null
      : RegExp(r'^#{1,6}\s+', multiLine: true).firstMatch(body);
  final excerpt = nextHeading == null
      ? body
      : body.substring(0, nextHeading.start);
  return excerpt.trim().replaceAll(RegExp('^[-*] ', multiLine: true), '• ');
}

class _UpdateDialog extends StatelessWidget {
  const new({required this.release});

  final AppRelease release;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final theme = Theme.of(context);
    final notes = _notesPreview(release.notes);
    return AlertDialog(
      icon: const Icon(Icons.system_update_alt_rounded),
      title: Text(t.updates.available),
      scrollable: true,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Aftertone ${release.version}',
            style: theme.textTheme.titleMedium,
          ),
          if (notes.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(t.updates.whatsNew, style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            Text(notes),
          ],
          TextButton(
            onPressed: () => _openLink(context, release.releaseUri),
            child: Text(t.updates.viewRelease),
          ),
          const SizedBox(height: 8),
          Text(
            defaultTargetPlatform == TargetPlatform.iOS
                ? t.updates.iosInstructions
                : t.updates.androidInstructions,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, _UpdateAction.later),
          child: Text(t.updates.notNow),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _UpdateAction.skip),
          child: Text(t.updates.skipVersion),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _UpdateAction.download),
          child: Text(t.updates.download),
        ),
      ],
    );
  }
}
