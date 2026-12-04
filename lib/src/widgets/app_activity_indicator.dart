import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/widgets/app_loading_pulse.dart';
import 'package:material_ui/material_ui.dart';

/// Aftertone's small, audio-inspired loading mark. No circular spinner.
class AppActivityIndicator extends StatelessWidget {
  const new({super.key, this.size = 24, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final foreground = color ?? Theme.of(context).colorScheme.primary;
    return Semantics(
      label: context.t.common.loading,
      excludeSemantics: true,
      child: AppLoadingPulse(
        child: SizedBox.square(
          dimension: size,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (final (index, fraction) in [0.42, 0.86, 0.62].indexed) ...[
                if (index != 0) SizedBox(width: size * 0.10),
                Container(
                  width: size * 0.17,
                  height: size * fraction,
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
