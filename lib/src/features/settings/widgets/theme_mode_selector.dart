import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/settings/providers/theme_mode_provider.dart';
import 'package:aftertone/src/theme/aftertone_color_schemes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Visual, immediately applied appearance choices.
class ThemeModeSelector extends ConsumerWidget {
  const new({super.key});

  Future<void> _choose(
    BuildContext context,
    WidgetRef ref,
    ThemeMode mode,
  ) async {
    try {
      await ref.read(themeModeProvider.notifier).setMode(mode);
    } on Object {
      if (context.mounted) {
        context.showErrorMessage(context.t.settings.theme.saveError);
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t.settings.theme;
    final current = ref.watch(themeModeProvider);
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final mode in ThemeMode.values) ...[
              if (mode != ThemeMode.system) const SizedBox(width: 8),
              Expanded(
                child: _ThemeOption(
                  mode: mode,
                  title: switch (mode) {
                    ThemeMode.system => t.system.title,
                    ThemeMode.light => t.light.title,
                    ThemeMode.dark => t.dark.title,
                  },
                  selected: current == mode,
                  onTap: () => _choose(context, ref, mode),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 12),
        Text(
          switch (current) {
            ThemeMode.system => t.system.description,
            ThemeMode.light => t.light.description,
            ThemeMode.dark => t.dark.description,
          },
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: scheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

class _ThemeOption extends StatelessWidget {
  const new({
    required this.mode,
    required this.title,
    required this.selected,
    required this.onTap,
  });

  final ThemeMode mode;
  final String title;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? scheme.primaryContainer : scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: selected ? scheme.primary : scheme.outlineVariant,
            width: selected ? 1.5 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                ExcludeSemantics(child: _ThemePreview(mode: mode)),
                const SizedBox(height: 10),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: selected
                        ? scheme.onPrimaryContainer
                        : scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 6),
                ExcludeSemantics(
                  child: Icon(
                    selected
                        ? Icons.check_circle_rounded
                        : Icons.circle_outlined,
                    color: selected ? scheme.primary : scheme.outline,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ThemePreview extends StatelessWidget {
  const new({required this.mode});

  final ThemeMode mode;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: SizedBox(
      height: 74,
      child: Row(
        children: [
          if (mode != ThemeMode.dark)
            Expanded(child: _PreviewPane(scheme: AftertoneColorSchemes.light)),
          if (mode != ThemeMode.light)
            Expanded(child: _PreviewPane(scheme: AftertoneColorSchemes.dark)),
        ],
      ),
    ),
  );
}

class _PreviewPane extends StatelessWidget {
  const new({required this.scheme});

  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: scheme.surface,
    child: Padding(
      padding: const EdgeInsets.all(6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Icon(
              Icons.format_quote_rounded,
              color: scheme.primary,
              size: 16,
            ),
          ),
          const SizedBox(height: 5),
          Container(height: 4, color: scheme.onSurface.withValues(alpha: 0.8)),
          const SizedBox(height: 4),
          FractionallySizedBox(
            alignment: AlignmentDirectional.centerStart,
            widthFactor: 0.7,
            child: Container(height: 4, color: scheme.onSurfaceVariant),
          ),
          const Spacer(),
          Container(
            height: 14,
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ],
      ),
    ),
  );
}
