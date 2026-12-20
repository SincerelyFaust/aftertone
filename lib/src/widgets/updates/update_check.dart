import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/loading/app_loading.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/core/providers/package_info_provider.dart';
import 'package:aftertone/src/core/updates/models/app_release.dart';
import 'package:aftertone/src/core/updates/providers/update_preferences_provider.dart';
import 'package:aftertone/src/core/updates/providers/update_providers.dart';
import 'package:aftertone/src/core/updates/services/update_service.dart';
import 'package:aftertone/src/widgets/app_logomark.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

/// Shared presentation for startup and explicit checks. Background failures
/// are silent; an attempted manual check reports its result.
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

  await controller.run(
    automatic: automatic,
    check: () => service.check(
      installedVersion: package.version,
      platform: defaultTargetPlatform,
    ),
    onError: () {
      if (!automatic && context.mounted) {
        context.showErrorMessage(context.t.updates.checkError);
      }
    },
    onResult: (release) async {
      if (!context.mounted) return false;

      if (release == null) {
        if (!automatic) context.showSuccessMessage(context.t.updates.upToDate);
        return true;
      }
      if (automatic) {
        try {
          if (await preferences.getSkippedVersion() ==
              release.version.toString()) {
            return true;
          }
        } on Object {
          // Unavailable preferences should not prevent an update notification.
        }
        if (!context.mounted) return false;
        if (AppLoading.isBusy ||
            WidgetsBinding.instance.lifecycleState !=
                AppLifecycleState.resumed) {
          return false;
        }
      }
      final action = await showModalBottomSheet<_UpdateAction>(
        context: context,
        useRootNavigator: true,
        useSafeArea: true,
        isScrollControlled: true,
        builder: (context) => _UpdateSheet(release: release),
      );
      if (!context.mounted) return false;
      switch (action) {
        case _UpdateAction.skip:
          try {
            await preferences.skip(release.version.toString());
          } on Object {
            if (context.mounted) {
              context.showErrorMessage(context.t.common.saveError);
            }
          }
        case _UpdateAction.download:
          await _openLink(context, release.downloadUri);
        case null:
          break;
      }
      return true;
    },
  );
}

enum _UpdateAction { skip, download }

Future<void> _openLink(BuildContext context, Uri uri) async {
  try {
    if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
  } on Object {
    // Treat a missing browser and plugin failures the same way.
  }
  if (context.mounted) context.showErrorMessage(context.t.updates.openError);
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

class _UpdateSheet extends StatelessWidget {
  const new({required this.release});

  final AppRelease release;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final notes = _notesPreview(release.notes);

    return SingleChildScrollView(
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const AppLogomark(size: 48),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          t.updates.available,
                          style: theme.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Aftertone ${release.version}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (notes.isNotEmpty)
                    Expanded(
                      child: Text(
                        t.updates.whatsNew,
                        style: theme.textTheme.titleMedium,
                      ),
                    )
                  else
                    const Spacer(),
                  const SizedBox(width: 8),
                  TextButton.icon(
                    onPressed: () => _openLink(context, release.releaseUri),
                    icon: const Icon(Icons.arrow_outward_rounded, size: 16),
                    iconAlignment: IconAlignment.end,
                    label: Text(t.updates.viewRelease),
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  ),
                ],
              ),
              if (notes.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text.rich(
                  TextSpan(
                    children: [
                      for (final (index, line)
                          in notes.split('\n').indexed) ...[
                        if (index > 0) const TextSpan(text: '\n'),
                        if (line.startsWith('• ')) ...[
                          TextSpan(
                            text: '•',
                            style: TextStyle(color: scheme.primary),
                          ),
                          TextSpan(text: line.substring(1)),
                        ] else
                          TextSpan(text: line),
                      ],
                    ],
                  ),
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
              ],
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 16),
              Text(
                defaultTargetPlatform == TargetPlatform.iOS
                    ? t.updates.iosInstructions
                    : t.updates.androidInstructions,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => Navigator.pop(context, _UpdateAction.download),
                icon: const Icon(Icons.download_rounded),
                label: Text(t.updates.download),
              ),
              const SizedBox(height: 4),
              Center(
                child: TextButton(
                  onPressed: () => Navigator.pop(context, _UpdateAction.skip),
                  style: TextButton.styleFrom(
                    foregroundColor: scheme.onSurfaceVariant,
                  ),
                  child: Text(t.updates.skipVersion),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
