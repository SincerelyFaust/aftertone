import 'package:aftertone/src/widgets/app_back_button.dart';
import 'package:aftertone/src/widgets/app_scroll_view.dart';
import 'package:material_ui/material_ui.dart';

/// Consistent padding and navigation chrome for Settings destination pages.
class SettingsDetailScaffold extends StatelessWidget {
  const new({
    super.key,
    required this.title,
    required this.children,
    this.bottomNavigationBar,
    this.backEnabled = true,
  });

  final String title;
  final List<Widget> children;
  final Widget? bottomNavigationBar;
  final bool backEnabled;

  @override
  Widget build(BuildContext context) => Scaffold(
    bottomNavigationBar: bottomNavigationBar,
    body: AppScrollView(
      appBar: SliverAppBar(
        primary: false,
        leading: AppBackButton(fallbackPath: '/settings', enabled: backEnabled),
        titleSpacing: 8,
        title: Text(title),
      ),
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            20,
            16,
            20,
            36 + MediaQuery.paddingOf(context).bottom,
          ),
          sliver: SliverList.list(children: children),
        ),
      ],
    ),
  );
}
