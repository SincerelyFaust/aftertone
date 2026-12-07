import 'package:aftertone/src/core/extensions/app_locale_extensions.dart';
import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/settings/providers/language_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class LanguageSelector extends ConsumerWidget {
  const new({super.key});

  Future<void> _choose(
    BuildContext context,
    WidgetRef ref,
    AppLocale locale,
  ) async {
    try {
      await ref.read(languageProvider.notifier).setLocale(locale);
    } on Object {
      if (context.mounted) {
        context.showMessage(context.t.settings.language.saveError);
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(languageProvider);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      children: [
        for (final locale in AppLocale.values)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Semantics(
              selected: current == locale,
              button: true,
              child: Material(
                color: current == locale
                    ? scheme.primaryContainer
                    : scheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(16),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _choose(context, ref, locale),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    child: Row(
                      children: [
                        ExcludeSemantics(
                          child: Text(
                            locale.flagEmoji,
                            style: const TextStyle(fontSize: 24),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            locale.displayName,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: current == locale
                                  ? scheme.onPrimaryContainer
                                  : scheme.onSurface,
                            ),
                          ),
                        ),
                        Icon(
                          current == locale
                              ? Icons.check_circle_rounded
                              : Icons.circle_outlined,
                          color: current == locale
                              ? scheme.primary
                              : scheme.outline,
                          size: 22,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
