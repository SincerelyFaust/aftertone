import 'package:material_ui/material_ui.dart';

/// Softens vertical scroll boundaries beneath stationary UI.
class AppScrollEdgeFade extends StatefulWidget {
  const new({
    super.key,
    required this.child,
    this.height = 56,
    this.fadeBottom = false,
  }) : assert(height > 0, 'Fade height must be positive');

  final Widget child;
  final double height;

  /// Also soften the trailing edge when a fixed action bar bounds the viewport.
  final bool fadeBottom;

  @override
  State<AppScrollEdgeFade> createState() => _AppScrollEdgeFadeState();
}

class _AppScrollEdgeFadeState extends State<AppScrollEdgeFade> {
  static const _duration = Duration(milliseconds: 160);
  static const Cubic _curve = Curves.easeOut;

  static const _gradientStops = [
    0.0,
    0.125,
    0.25,
    0.375,
    0.5,
    0.625,
    0.75,
    0.875,
    1.0,
  ];

  bool _showTop = false;
  bool _showBottom = false;

  void _updateFade(ScrollMetrics metrics, int depth) {
    if (depth != 0 || metrics.axisDirection != AxisDirection.down) return;

    final showTop = metrics.extentBefore > 0;
    final showBottom = metrics.extentAfter > 0;

    if (showTop == _showTop && showBottom == _showBottom) return;

    setState(() {
      _showTop = showTop;
      _showBottom = showBottom;
    });
  }

  /// Produces a smooth transition with no abrupt changes at either end.
  double _gradientOpacity(double t) => 1 - t * t * (3 - 2 * t);

  Widget _gradient(Color surface, bool visible, {bool bottom = false}) =>
      IgnorePointer(
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : _duration,
          curve: _curve,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: bottom ? Alignment.bottomCenter : Alignment.topCenter,
                end: bottom ? Alignment.topCenter : Alignment.bottomCenter,
                colors: [
                  for (final stop in _gradientStops)
                    surface.withValues(alpha: _gradientOpacity(stop)),
                ],
                stops: _gradientStops,
              ),
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;

    return NotificationListener<ScrollMetricsNotification>(
      onNotification: (notification) {
        _updateFade(notification.metrics, notification.depth);
        return false;
      },
      child: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          _updateFade(notification.metrics, notification.depth);
          return false;
        },
        child: Stack(
          // Preserve shrink-wrapping scroll views, including bottom sheets.
          fit: StackFit.passthrough,
          children: [
            widget.child,
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: widget.height,
              child: _gradient(surface, _showTop),
            ),
            if (widget.fadeBottom)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                height: widget.height,
                child: _gradient(surface, _showBottom, bottom: true),
              ),
          ],
        ),
      ),
    );
  }
}
