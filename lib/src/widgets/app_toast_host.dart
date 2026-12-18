import 'dart:async';
import 'dart:collection';

import 'package:material_ui/material_ui.dart';

enum ToastType { info, success, error }

class _Toast {
  const new(this.message, this.type);

  final String message;
  final ToastType type;
}

/// Keeps messages visible across route changes, below the loading barrier.
class AppToastHost extends StatefulWidget {
  const new({super.key, required this.child});

  final Widget child;

  static void show(BuildContext context, String message, ToastType type) {
    context.findAncestorStateOfType<_AppToastHostState>()!._enqueue(
      _Toast(message, type),
    );
  }

  @override
  State<AppToastHost> createState() => _AppToastHostState();
}

class _AppToastHostState extends State<AppToastHost>
    with SingleTickerProviderStateMixin {
  final _queue = Queue<_Toast>();
  Timer? _timer;

  late final _toastEntry = OverlayEntry(builder: _buildToastLayer);

  late final _animation = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 240),
  );

  late final Animation<Offset> _offset = Tween<Offset>(
    begin: const Offset(0, 1),
    end: Offset.zero,
  ).chain(CurveTween(curve: Curves.easeOutCubic)).animate(_animation);

  void _enqueue(_Toast toast) {
    _queue.addLast(toast);
    if (_queue.length == 1) {
      _toastEntry.markNeedsBuild();
      unawaited(_show());
    }
  }

  Future<void> _show() async {
    if (MediaQuery.disableAnimationsOf(context)) {
      _animation.value = 1;
    } else {
      await _animation.forward(from: 0);
    }
    if (!mounted) return;
    final seconds = _queue.first.type == ToastType.error ? 6 : 3;
    _timer = Timer(Duration(seconds: seconds), _hide);
  }

  Future<void> _hide() async {
    _timer?.cancel();
    if (!MediaQuery.disableAnimationsOf(context)) {
      await _animation.reverse();
    }
    if (mounted) _advance();
  }

  void _advance() {
    _timer?.cancel();
    _animation.stop();
    _queue.removeFirst();
    _toastEntry.markNeedsBuild();
    if (_queue.isNotEmpty) unawaited(_show());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animation.dispose();
    _toastEntry
      ..remove()
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      widget.child,
      // Give toast tooltips an Overlay without changing the route overlay.
      Overlay(initialEntries: [_toastEntry]),
    ],
  );

  Widget _buildToastLayer(BuildContext context) {
    if (_queue.isEmpty) return const SizedBox.shrink();

    return Positioned.fill(
      bottom: MediaQuery.viewInsetsOf(context).bottom,
      child: ClipRect(
        child: Align(
          alignment: Alignment.bottomCenter,
          child: _buildToast(context, _queue.first),
        ),
      ),
    );
  }

  Widget _buildToast(BuildContext context, _Toast toast) {
    final theme = Theme.of(context).snackBarTheme;
    // Include the resting inset in both slide distances. Only the screen
    // edge (or the keyboard) should hide the moving card.
    return SlideTransition(
      position: _offset,
      child: Dismissible(
        key: ObjectKey(toast),
        direction: DismissDirection.down,
        behavior: HitTestBehavior.deferToChild,
        resizeDuration: null,
        onDismissed: (_) {
          if (_queue.firstOrNull == toast) _advance();
        },
        child: SafeArea(
          top: false,
          child: Padding(
            padding: theme.insetPadding ?? EdgeInsets.zero,
            child: Semantics(
              liveRegion: true,
              onDismiss: _hide,
              child: Material(
                color: theme.backgroundColor,
                shape: theme.shape,
                elevation: theme.elevation ?? 0,
                textStyle: theme.contentTextStyle,
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(14, 2, 0, 2),
                  child: _buildContent(context, toast),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, _Toast toast) {
    final scheme = Theme.of(context).colorScheme;
    final (icon, color) = switch (toast.type) {
      ToastType.info => (Icons.info_outline_rounded, scheme.onSurfaceVariant),
      ToastType.success => (Icons.check_circle_outline_rounded, scheme.primary),
      ToastType.error => (Icons.error_outline_rounded, scheme.error),
    };
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 8),
        Expanded(child: Text(toast.message)),
        IconButton(
          tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
          onPressed: _hide,
          style: ButtonStyle(
            foregroundColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.hovered) ||
                  states.contains(WidgetState.focused)) {
                return scheme.onSurface;
              }
              return scheme.onSurfaceVariant;
            }),
            overlayColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.pressed) ||
                  states.contains(WidgetState.focused)) {
                return scheme.onSurface.withValues(alpha: 0.12);
              }
              if (states.contains(WidgetState.hovered)) {
                return scheme.onSurface.withValues(alpha: 0.08);
              }
              return null;
            }),
            minimumSize: const WidgetStatePropertyAll(Size(32, 32)),
            fixedSize: const WidgetStatePropertyAll(Size(32, 32)),
            padding: const WidgetStatePropertyAll(EdgeInsets.zero),
            shape: const WidgetStatePropertyAll(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(6)),
              ),
            ),
            visualDensity: VisualDensity.standard,
            tapTargetSize: MaterialTapTargetSize.padded,
          ),
          iconSize: 16,
          icon: const Icon(Icons.close_rounded),
        ),
      ],
    );
  }
}
