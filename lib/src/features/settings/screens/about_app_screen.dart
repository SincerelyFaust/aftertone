import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/core/providers/package_info_provider.dart';
import 'package:aftertone/src/features/settings/widgets/settings_detail_scaffold.dart';
import 'package:aftertone/src/widgets/app_section_heading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Application identity, installed version details, and open-source licenses.
class AboutAppScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t.settings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final package = ref.watch(packageInfoProvider);
    return SettingsDetailScaffold(
      title: t.about,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              Image.asset(
                'assets/branding/aftertone-logomark.png',
                width: 84,
                height: 84,
              ),
              const SizedBox(height: 16),
              Text(
                'aftertone.',
                style: theme.textTheme.headlineLarge?.copyWith(
                  color: scheme.onSurface,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                t.tagline,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(t.aboutDescription, style: theme.textTheme.bodyLarge),
        const SizedBox(height: 28),
        AppSectionHeading(t.information),
        const SizedBox(height: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _InfoCard(label: t.version, value: package.version),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _InfoCard(
                    label: t.buildNumber,
                    value: package.buildNumber,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _InfoCard(label: t.platforms, value: t.platformNames),
            const SizedBox(height: 28),
            AppSectionHeading(t.legal),
            const SizedBox(height: 12),
            Card(
              color: scheme.surfaceContainerLow,
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                leading: Icon(Icons.article_outlined, color: scheme.primary),
                title: Text(t.licenses),
                subtitle: Text(t.licensesSubtitle),
                trailing: const Icon(Icons.arrow_forward_rounded),
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: 'Aftertone',
                  applicationVersion: package.version,
                  applicationIcon: Image.asset(
                    'assets/branding/aftertone-logomark.png',
                    width: 56,
                    height: 56,
                  ),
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
