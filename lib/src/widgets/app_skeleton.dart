import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/widgets/app_loading_pulse.dart';
import 'package:material_ui/material_ui.dart';

/// Wrap a placeholder layout once, rather than animating each individual bar.
class AppSkeleton extends StatelessWidget {
  const new({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.t.common.loadingContent,
    liveRegion: true,
    excludeSemantics: true,
    child: AppLoadingPulse(child: child),
  );
}

class AppSkeletonBlock extends StatelessWidget {
  const new({
    super.key,
    required this.height,
    this.width = double.infinity,
    this.radius = 8,
  });

  final double height;
  final double width;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(radius),
    ),
  );
}

class AppSkeletonLine extends StatelessWidget {
  const new({super.key, this.fraction = 1, this.height = 14});

  final double fraction;
  final double height;

  @override
  Widget build(BuildContext context) => FractionallySizedBox(
    alignment: AlignmentDirectional.centerStart,
    widthFactor: fraction,
    child: AppSkeletonBlock(height: height),
  );
}
