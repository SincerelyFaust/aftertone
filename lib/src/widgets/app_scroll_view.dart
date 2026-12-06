import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// A single sliver viewport that stays inside the top and side safe areas.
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
    // The safe top inset stays visible even when the app bar scrolls away.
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
