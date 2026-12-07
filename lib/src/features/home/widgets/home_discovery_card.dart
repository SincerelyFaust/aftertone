import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeDiscoveryCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final foreground = scheme.onPrimaryContainer;

    return Material(
      color: scheme.primaryContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          PositionedDirectional(
            top: -50,
            end: -65,
            child: ExcludeSemantics(child: _RecordArtwork(color: foreground)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Icon(
                    Icons.format_quote_rounded,
                    color: foreground,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  t.common.tagline,
                  style: theme.textTheme.displaySmall?.copyWith(
                    color: foreground,
                    height: 1.08,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  t.search.prompt,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: foreground,
                  ),
                ),
                const SizedBox(height: 22),
                Semantics(
                  button: true,
                  child: Material(
                    color: scheme.primary,
                    borderRadius: BorderRadius.circular(16),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => context.go('/search'),
                      splashColor: scheme.onPrimary.withValues(alpha: 0.12),
                      highlightColor: scheme.onPrimary.withValues(alpha: 0.06),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 15,
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.search_rounded, color: scheme.onPrimary),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                t.search.hint,
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: scheme.onPrimary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(
                              Icons.arrow_forward_rounded,
                              color: scheme.onPrimary,
                            ),
                          ],
                        ),
                      ),
                    ),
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

/// Decorative record grooves, with no external artwork or network requests.
class _RecordArtwork extends StatelessWidget {
  const new({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 220,
    height: 220,
    child: Stack(
      alignment: Alignment.center,
      children: [
        for (final diameter in [220.0, 184.0, 148.0, 112.0, 76.0])
          Container(
            width: diameter,
            height: diameter,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: color.withValues(alpha: 0.10)),
            ),
          ),
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: 0.12),
          ),
        ),
      ],
    ),
  );
}
