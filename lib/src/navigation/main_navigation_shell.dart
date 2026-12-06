import 'dart:async';

import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:flutter/rendering.dart' show ScrollDirection;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Space after the last scroll item for the floating navigation and safe inset.
double mainNavigationBottomPadding(BuildContext context) =>
    80 + MediaQuery.paddingOf(context).bottom;

/// Requests a reveal after an explicit content reset in the active branch.
class MainNavigationRevealNotification extends Notification {
  const new(this.source);

  final BuildContext source;
}

/// Restores navigation when a non-scrollable state replaces a list.
class MainNavigationRevealOnMount extends StatefulWidget {
  const new({super.key, required this.child});

  final Widget child;

  @override
  State<MainNavigationRevealOnMount> createState() =>
      _MainNavigationRevealOnMountState();
}

class _MainNavigationRevealOnMountState
    extends State<MainNavigationRevealOnMount> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        MainNavigationRevealNotification(context).dispatch(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// The navigation floats over the branch content instead of reducing the
/// scrolling viewport. Secondary routes live outside this shell.
class MainNavigationShell extends StatefulWidget {
  const new({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  static const _revealDelay = Duration(milliseconds: 400);

  Timer? _revealTimer;
  bool _visible = true;
  bool _keyboardOpen = false;
  bool _routeIsCurrent = true;
  late int _activeBranchIndex;

  @override
  void initState() {
    super.initState();
    _activeBranchIndex = widget.navigationShell.currentIndex;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    final routeIsCurrent = ModalRoute.isCurrentOf(context) ?? true;

    if (_keyboardOpen != keyboardOpen || _routeIsCurrent != routeIsCurrent) {
      _keyboardOpen = keyboardOpen;
      _routeIsCurrent = routeIsCurrent;
      // A build already follows this lifecycle callback.
      _resetVisibility();
    }
  }

  @override
  void didUpdateWidget(covariant MainNavigationShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    final index = widget.navigationShell.currentIndex;
    if (_activeBranchIndex != index) {
      _activeBranchIndex = index;
      _resetVisibility();
    }
  }

  @override
  void dispose() {
    _cancelReveal();
    super.dispose();
  }

  void _cancelReveal() {
    _revealTimer?.cancel();
    _revealTimer = null;
  }

  void _resetVisibility() {
    _cancelReveal();
    _visible = true;
  }

  void _showNavigation() {
    _cancelReveal();
    if (mounted && !_visible) setState(_resetVisibility);
  }

  void _hideNavigation() {
    _cancelReveal();
    if (_visible) setState(() => _visible = false);
  }

  void _scheduleReveal(BuildContext? source) {
    _cancelReveal();
    if (_visible) return;

    _revealTimer = Timer(_revealDelay, () {
      _revealTimer = null;
      if (mounted && !_keyboardOpen && _isActiveSource(source)) {
        _showNavigation();
      }
    });
  }

  bool _isActiveSource(BuildContext? source) {
    if (source == null || !source.mounted || !_routeIsCurrent) return false;

    // IndexedStack retains other branches, including their scrollables.
    final branch = widget
        .navigationShell
        .route
        .branches[widget.navigationShell.currentIndex];
    final navigator = branch.navigatorKey.currentState;
    return navigator != null && Navigator.maybeOf(source) == navigator;
  }

  bool _acceptsScroll(ScrollMetrics metrics, int depth, BuildContext? source) =>
      depth == 0 &&
      metrics.axis == Axis.vertical &&
      !_keyboardOpen &&
      _isActiveSource(source);

  bool _onReveal(MainNavigationRevealNotification notification) {
    if (!_isActiveSource(notification.source)) return false;
    _showNavigation();
    return true;
  }

  bool _atTopOrNotScrollable(ScrollMetrics metrics) =>
      metrics.extentBefore <= 0 ||
      metrics.maxScrollExtent <= metrics.minScrollExtent;

  bool _onScroll(ScrollNotification notification) {
    final metrics = notification.metrics;
    if (!_acceptsScroll(metrics, notification.depth, notification.context)) {
      return false;
    }

    // Cancel a pending reveal when a new gesture or scroll movement starts.
    if (notification is ScrollStartNotification ||
        notification is ScrollUpdateNotification ||
        notification is OverscrollNotification) {
      _cancelReveal();
    }

    if (_atTopOrNotScrollable(metrics)) {
      _showNavigation();
    } else if (notification is ScrollEndNotification) {
      // ScrollEnd also waits for ballistic scrolling to settle.
      _scheduleReveal(notification.context);
    } else if (notification is UserScrollNotification) {
      switch (notification.direction) {
        case ScrollDirection.forward:
          _showNavigation();
        case ScrollDirection.reverse:
          _hideNavigation();
        case ScrollDirection.idle:
          break;
      }
    } else if (notification is ScrollUpdateNotification) {
      // Direction notifications only fire when direction changes. A drag
      // that starts at offset zero must also be able to hide the bar.
      final delta = notification.scrollDelta ?? 0;
      if (notification.dragDetails != null && delta > 0) {
        _hideNavigation();
      } else if (notification.dragDetails != null && delta < 0) {
        _showNavigation();
      }
    }
    return false;
  }

  bool _onMetricsChanged(ScrollMetricsNotification notification) {
    final metrics = notification.metrics;
    if (_acceptsScroll(metrics, notification.depth, notification.context) &&
        _atTopOrNotScrollable(metrics)) {
      // Ordinary extent changes must not interrupt hide-on-scroll.
      _showNavigation();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final showBar = _visible && !_keyboardOpen;

    return Scaffold(
      body: Stack(
        children: [
          NotificationListener<MainNavigationRevealNotification>(
            onNotification: _onReveal,
            child: NotificationListener<ScrollMetricsNotification>(
              onNotification: _onMetricsChanged,
              child: NotificationListener<ScrollNotification>(
                onNotification: _onScroll,
                child: widget.navigationShell,
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: MediaQuery.paddingOf(context).bottom + 6,
            child: Center(
              child: IgnorePointer(
                ignoring: !showBar,
                child: AnimatedSlide(
                  offset: showBar ? Offset.zero : const Offset(0, 1.6),
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  child: AnimatedOpacity(
                    opacity: showBar ? 1 : 0,
                    duration: const Duration(milliseconds: 170),
                    child: _CompactNavigation(
                      selectedIndex: widget.navigationShell.currentIndex,
                      onTap: (index) {
                        widget.navigationShell.goBranch(index);
                        _showNavigation();
                      },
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
