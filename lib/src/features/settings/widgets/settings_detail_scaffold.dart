import 'package:aftertone/src/widgets/app_back_button.dart';
import 'package:aftertone/src/widgets/app_scroll_edge_fade.dart';
import 'package:material_ui/material_ui.dart';

/// Consistent padding and navigation chrome for Settings destination pages.
class SettingsDetailScaffold extends StatelessWidget {
  const new({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: const AppBackButton(fallbackPath: '/settings'),
      titleSpacing: 8,
      title: Text(title),
    ),
    body: SafeArea(
      top: false,
      bottom: false,
      child: AppScrollEdgeFade(
        child: ListView(
          physics: const ScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            20,
            16,
            20,
            36 + MediaQuery.paddingOf(context).bottom,
          ),
          children: children,
        ),
      ),
    ),
  );
}
