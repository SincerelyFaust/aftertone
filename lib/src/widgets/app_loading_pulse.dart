import 'package:material_ui/material_ui.dart';

/// Shared subtle pulse for loading visuals. Respects reduced-motion settings
/// and lets Flutter's TickerMode pause animation in offstage routes.
class AppLoadingPulse extends StatefulWidget {
  const new({super.key, required this.child});

  final Widget child;

  @override
  State<AppLoadingPulse> createState() => _AppLoadingPulseState();
}

class _AppLoadingPulseState extends State<AppLoadingPulse>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 850),
    value: 1,
  );
  late final Animation<double> _opacity = _controller.drive(
    Tween<double>(
      begin: 0.55,
      end: 1,
    ).chain(CurveTween(curve: Curves.easeInOut)),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller
        ..stop()
        ..value = 1;
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      FadeTransition(opacity: _opacity, child: widget.child);
}
