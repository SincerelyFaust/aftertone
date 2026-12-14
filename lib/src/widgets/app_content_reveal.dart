import 'package:material_ui/material_ui.dart';

/// Reveals resolved content without delaying data
/// or retaining old placeholders.
/// The sliver constructor preserves lazy lists and
/// the existing scroll viewport.
class AppContentReveal extends StatefulWidget {
  const new({super.key, required this.loading, required this.child})
    : _sliver = false;

  const new sliver({super.key, required this.loading, required this.child})
    : _sliver = true;

  final bool loading;
  final Widget child;
  final bool _sliver;

  @override
  State<AppContentReveal> createState() => _AppContentRevealState();
}

class _AppContentRevealState extends State<AppContentReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 200),
    value: 1,
  );
  late final Animation<double> _opacity = _controller.drive(
    Tween<double>(begin: 0.7, end: 1).chain(CurveTween(curve: Curves.easeOut)),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    }
  }

  @override
  void didUpdateWidget(covariant AppContentReveal oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.loading || MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else if (oldWidget.loading) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget._sliver
      ? SliverFadeTransition(opacity: _opacity, sliver: widget.child)
      : FadeTransition(opacity: _opacity, child: widget.child);
}
