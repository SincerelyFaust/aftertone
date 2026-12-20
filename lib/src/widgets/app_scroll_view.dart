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
    final topInset = MediaQuery.paddingOf(context).top;
    final background = theme.scaffoldBackgroundColor;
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
        child: Stack(
          fit: StackFit.expand,
          children: [
            CustomScrollView(
              controller: controller,
              physics: const ScrollPhysics(),
              keyboardDismissBehavior: keyboardDismissBehavior,
              slivers: [appBar, ...slivers],
            ),
            // The primary app bar protects its own controls. When it scrolls
            // away, fade content behind the status bar instead of clipping it.
            if (topInset > 0 && !appBar.pinned)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: topInset + 8,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          background,
                          background.withValues(alpha: 0.94),
                          background.withValues(alpha: 0),
                        ],
                        stops: const [0, 0.65, 1],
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
