import 'dart:math' as math;

import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:material_ui/material_ui.dart';

/// Aftertone's audio-inspired loading mark with independently moving bars.
class AppActivityIndicator extends StatefulWidget {
  const new({super.key, this.size = 24, this.color});

  final double size;
  final Color? color;

  @override
  State<AppActivityIndicator> createState() => _AppActivityIndicatorState();
}

class _AppActivityIndicatorState extends State<AppActivityIndicator>
    with SingleTickerProviderStateMixin {
  static const _restingHeights = [0.42, 0.86, 0.62];

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _heightFraction(int index, bool reduceMotion) {
    if (reduceMotion) return _restingHeights[index];

    final phase = 2 * math.pi * (_controller.value - index / 3);
    return 0.58 + 0.28 * math.sin(phase);
  }

  @override
  Widget build(BuildContext context) {
    final foreground = widget.color ?? Theme.of(context).colorScheme.primary;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final size = widget.size;

    return Semantics(
      label: context.t.common.loading,
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: size,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var index = 0; index < _restingHeights.length; index++) ...[
                if (index != 0) SizedBox(width: size * 0.10),
                Container(
                  width: size * 0.17,
                  height: size * _heightFraction(index, reduceMotion),
                  decoration: BoxDecoration(
                    color: foreground,
                    borderRadius: BorderRadius.circular(size),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
