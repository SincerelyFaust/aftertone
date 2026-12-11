import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/core/providers/package_info_provider.dart';
import 'package:aftertone/src/core/updates/providers/update_providers.dart';
import 'package:aftertone/src/core/updates/services/update_service.dart';
import 'package:aftertone/src/features/settings/widgets/settings_detail_scaffold.dart';
import 'package:aftertone/src/widgets/app_activity_indicator.dart';
import 'package:aftertone/src/widgets/app_logomark.dart';
import 'package:aftertone/src/widgets/app_logotype.dart';
import 'package:aftertone/src/widgets/app_section_heading.dart';
import 'package:aftertone/src/widgets/updates/update_check.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Application identity, installed version details, and open-source licenses.
class AboutAppScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final package = ref.watch(packageInfoProvider);
    final checking = ref.watch(updateCheckControllerProvider);
    return SettingsDetailScaffold(
      title: t.settings.about.title,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              const AppLogomark(size: 84),
              const SizedBox(height: 16),
              const AppLogotype(height: 32),
              const SizedBox(height: 8),
              Text(
                t.common.tagline,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(t.settings.about.description, style: theme.textTheme.bodyLarge),
        const SizedBox(height: 28),
        AppSectionHeading(t.settings.information),
        const SizedBox(height: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _InfoCard(
                    label: t.settings.about.version,
                    value: package.version,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _InfoCard(
                    label: t.settings.about.buildNumber,
                    value: package.buildNumber,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _InfoCard(
              label: t.settings.about.platforms,
              value: t.settings.about.platformNames,
            ),
            if (UpdateService.isSupported) ...[
              const SizedBox(height: 10),
              Card(
                color: scheme.surfaceContainerLow,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: Icon(
                    Icons.system_update_alt_rounded,
                    color: scheme.primary,
                  ),
                  title: Text(t.updates.check),
                  subtitle: Text(
                    checking ? t.updates.checking : t.updates.checkDescription,
                  ),
                  trailing: checking
                      ? const AppActivityIndicator(size: 24)
                      : const Icon(Icons.arrow_forward_rounded),
                  onTap: checking ? null : () => checkForUpdates(context, ref),
                ),
              ),
            ],
            const SizedBox(height: 28),
            AppSectionHeading(t.settings.about.legal),
            const SizedBox(height: 12),
            Card(
              color: scheme.surfaceContainerLow,
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                leading: Icon(Icons.article_outlined, color: scheme.primary),
                title: Text(t.settings.about.licenses.title),
                subtitle: Text(t.settings.about.licenses.subtitle),
                trailing: const Icon(Icons.arrow_forward_rounded),
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: 'Aftertone',
                  applicationVersion: package.version,
                  applicationIcon: const AppLogomark(size: 56),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  const new({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 6),
          Text(value, style: theme.textTheme.titleMedium),
        ],
      ),
    );
  }
}
