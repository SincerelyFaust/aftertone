import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// An edge-to-edge sliver viewport with safe app bar controls and side insets.
/// Bottom spacing remains the responsibility of the screen and its controls.
class AppScrollView extends StatelessWidget {
  const new({
    super.key,
    required this.appBar,
    required this.slivers,
    this.controller,
    this.keyboardDismissBehavior = ScrollViewKeyboardDismissBehavior.manual,
  });

  final SliverAppBar appBar;
  final List<Widget> slivers;
  final ScrollController? controller;
  final ScrollViewKeyboardDismissBehavior keyboardDismissBehavior;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value:
          theme.appBarTheme.systemOverlayStyle ??
          SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarBrightness: theme.brightness,
            statusBarIconBrightness: theme.brightness == Brightness.dark
                ? Brightness.light
                : Brightness.dark,
          ),
      child: SafeArea(
        top: false,
        bottom: false,
        child: CustomScrollView(
          controller: controller,
          physics: const ScrollPhysics(),
          keyboardDismissBehavior: keyboardDismissBehavior,
          slivers: [appBar, ...slivers],
        ),
      ),
    );
  }
}
