import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/settings/widgets/language_selector.dart';
import 'package:aftertone/src/features/settings/widgets/theme_mode_selector.dart';
import 'package:aftertone/src/widgets/app_back_button.dart';
import 'package:aftertone/src/widgets/app_logomark.dart';
import 'package:aftertone/src/widgets/app_logotype.dart';
import 'package:aftertone/src/widgets/app_scroll_view.dart';
import 'package:aftertone/src/widgets/app_section_heading.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SettingsScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Scaffold(
      body: AppScrollView(
        appBar: SliverAppBar(
          primary: false,
          leading: const AppBackButton(fallbackPath: '/'),
          titleSpacing: 8,
          title: Text(t.settings.title),
        ),
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              20,
              12,
              20,
              36 + MediaQuery.paddingOf(context).bottom,
            ),
            sliver: SliverList.list(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    children: [
                      const AppLogomark(size: 58),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const AppLogotype(height: 24),
                            const SizedBox(height: 4),
                            Text(
                              t.common.tagline,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                AppSectionHeading(
                  t.settings.appearance,
                  subtitle: t.settings.theme.description,
                ),
                const SizedBox(height: 14),
                const ThemeModeSelector(),
                const SizedBox(height: 32),
                AppSectionHeading(
                  t.settings.language.title,
                  subtitle: t.settings.language.description,
                ),
                const SizedBox(height: 14),
                const LanguageSelector(),
                const SizedBox(height: 24),
                AppSectionHeading(t.settings.data),
                const SizedBox(height: 14),
                Card(
                  color: scheme.surfaceContainerLow,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: Icon(Icons.storage_rounded, color: scheme.primary),
                    title: Text(
                      t.settings.cache.title,
                      style: theme.textTheme.titleMedium,
                    ),
                    subtitle: Text(t.settings.cache.description),
                    trailing: const Icon(Icons.arrow_forward_rounded),
                    onTap: () => context.push('/settings/cache'),
                  ),
                ),
                const SizedBox(height: 10),
                Card(
                  color: scheme.surfaceContainerLow,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: Icon(
                      Icons.download_rounded,
                      color: scheme.primary,
                    ),
                    title: Text(
                      t.settings.backup.importTitle,
                      style: theme.textTheme.titleMedium,
                    ),
                    subtitle: Text(t.settings.backup.importDescription),
                    trailing: const Icon(Icons.arrow_forward_rounded),
                    onTap: () => context.push('/settings/import'),
                  ),
                ),
                const SizedBox(height: 10),
                Card(
                  color: scheme.surfaceContainerLow,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: Icon(Icons.upload_rounded, color: scheme.primary),
                    title: Text(
                      t.settings.backup.exportTitle,
                      style: theme.textTheme.titleMedium,
                    ),
                    subtitle: Text(t.settings.backup.exportDescription),
                    trailing: const Icon(Icons.arrow_forward_rounded),
                    onTap: () => context.push('/settings/export'),
                  ),
                ),
                const SizedBox(height: 24),
                AppSectionHeading(t.settings.information),
                const SizedBox(height: 14),
                Card(
                  color: scheme.surfaceContainerLow,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: Icon(
                      Icons.info_outline_rounded,
                      color: scheme.primary,
                    ),
                    title: Text(
                      t.settings.about.title,
                      style: theme.textTheme.titleMedium,
                    ),
                    subtitle: Text(t.settings.about.subtitle),
                    trailing: const Icon(Icons.arrow_forward_rounded),
                    onTap: () => context.push('/settings/about'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
