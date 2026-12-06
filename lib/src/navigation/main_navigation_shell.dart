import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Space after the last scroll item for the floating navigation and safe inset.
double mainNavigationBottomPadding(BuildContext context) =>
    80 + MediaQuery.paddingOf(context).bottom;

/// The navigation floats over branch content and remains visible while
/// scrolling. Secondary routes live outside this shell.
class MainNavigationShell extends StatelessWidget {
  const new({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final showBar = MediaQuery.viewInsetsOf(context).bottom == 0;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Scaffold(
      body: Stack(
        children: [
          navigationShell,
          Positioned(
            left: 16,
            right: 16,
            bottom: MediaQuery.paddingOf(context).bottom + 6,
            child: Center(
              child: ExcludeSemantics(
                excluding: !showBar,
                child: IgnorePointer(
                  ignoring: !showBar,
                  child: AnimatedSlide(
                    offset: showBar ? Offset.zero : const Offset(0, 1.6),
                    duration: reduceMotion
                        ? Duration.zero
                        : const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    child: AnimatedOpacity(
                      opacity: showBar ? 1 : 0,
                      duration: reduceMotion
                          ? Duration.zero
                          : const Duration(milliseconds: 170),
                      child: _CompactNavigation(
                        selectedIndex: navigationShell.currentIndex,
                        onTap: navigationShell.goBranch,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactNavigation extends StatelessWidget {
  const new({required this.selectedIndex, required this.onTap});

  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surfaceContainer,
      elevation: 5,
      shadowColor: scheme.shadow.withValues(alpha: 0.16),
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _NavigationItem(
              label: t.lyrics.home,
              icon: Icons.home_outlined,
              selected: selectedIndex == 0,
              onTap: () => onTap(0),
            ),
            const SizedBox(width: 3),
            _NavigationItem(
              label: t.lyrics.search,
              icon: Icons.search_rounded,
              selected: selectedIndex == 1,
              onTap: () => onTap(1),
            ),
            const SizedBox(width: 3),
            _NavigationItem(
              label: t.lyrics.library,
              icon: Icons.bookmark_border_rounded,
              selected: selectedIndex == 2,
              onTap: () => onTap(2),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavigationItem extends StatelessWidget {
  const new({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final enabled = onTap != null;
    final color = enabled
        ? (selected ? scheme.onSurface : scheme.onSurfaceVariant)
        : scheme.onSurfaceVariant.withValues(alpha: 0.45);
    return Semantics(
      label: label,
      selected: selected,
      button: true,
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: Material(
          color: selected ? scheme.surfaceContainerHighest : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 19, color: color),
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(end: selected ? 1 : 0),
                    duration: MediaQuery.disableAnimationsOf(context)
                        ? Duration.zero
                        : const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, child) => ClipRect(
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        widthFactor: value,
                        child: Opacity(opacity: value, child: child),
                      ),
                    ),
                    child: ExcludeSemantics(
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(start: 7),
                        child: Text(
                          label,
                          maxLines: 1,
                          softWrap: false,
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: color,
                              ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
