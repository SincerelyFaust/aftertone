import 'package:aftertone/src/widgets/app_back_button.dart';
import 'package:aftertone/src/widgets/app_scroll_view.dart';
import 'package:material_ui/material_ui.dart';

/// Consistent padding and navigation chrome for Settings destination pages.
class SettingsDetailScaffold extends StatelessWidget {
  const new({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: AppScrollView(
      appBar: SliverAppBar(
        primary: false,
        leading: const AppBackButton(fallbackPath: '/settings'),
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
