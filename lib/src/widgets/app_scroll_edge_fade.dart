import 'package:material_ui/material_ui.dart';

/// Softens the leading edge of a vertical scrollable when content scrolls
/// beneath a stationary header.
class AppScrollEdgeFade extends StatefulWidget {
  const new({
    super.key,
    required this.child,
    this.height = 32,
    this.activationDistance = 12,
  }) : assert(height > 0, 'Fade height must be positive'),
       assert(activationDistance > 0, 'Activation distance must be positive');

  final Widget child;
  final double height;
  final double activationDistance;

  @override
  State<AppScrollEdgeFade> createState() => _AppScrollEdgeFadeState();
}

class _AppScrollEdgeFadeState extends State<AppScrollEdgeFade> {
  double _opacity = 0;

  void _updateFade(ScrollMetrics metrics, int depth) {
    if (depth != 0 || metrics.axisDirection != AxisDirection.down) return;

    final opacity = (metrics.extentBefore / widget.activationDistance).clamp(
      0.0,
      1.0,
    );

    if (opacity == _opacity) return;

    setState(() => _opacity = opacity);
  }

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
          fit: StackFit.expand,
          children: [
            widget.child,
            if (_opacity > 0)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: widget.height,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          surface.withValues(alpha: _opacity),
                          surface.withValues(alpha: _opacity * 0.65),
                          surface.withValues(alpha: 0),
                        ],
                        stops: const [0.0, 0.45, 1.0],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
