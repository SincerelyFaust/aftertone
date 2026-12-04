import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Returns to the previous page, or to a safe destination on a deep link.
class AppBackButton extends StatelessWidget {
  const new({super.key, required this.fallbackPath});

  final String fallbackPath;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(start: 12),
    child: IconButton(
      tooltip: context.t.common.back,
      icon: const Icon(Icons.arrow_back_rounded),
      onPressed: () {
        if (context.canPop()) {
          context.pop();
        } else {
          context.go(fallbackPath);
        }
      },
    ),
  );
}
