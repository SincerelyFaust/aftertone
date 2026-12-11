import 'package:aftertone/src/features/home/home_screen.dart';
import 'package:aftertone/src/features/library/library_screen.dart';
import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:aftertone/src/features/lyrics/lyrics_screen.dart';
import 'package:aftertone/src/features/search/search_screen.dart';
import 'package:aftertone/src/features/settings/screens/about_app_screen.dart';
import 'package:aftertone/src/features/settings/screens/cache_screen.dart';
import 'package:aftertone/src/features/settings/screens/export_screen.dart';
import 'package:aftertone/src/features/settings/screens/import_screen.dart';
import 'package:aftertone/src/features/settings/settings_screen.dart';
import 'package:aftertone/src/features/share_studio/share_studio_screen.dart';
import 'package:aftertone/src/navigation/main_navigation_shell.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

final appNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: appNavigatorKey,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (_, _, navigationShell) =>
          MainNavigationShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [GoRoute(path: '/', builder: (_, _) => const HomeScreen())],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/search', builder: (_, _) => const SearchScreen()),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(path: '/library', builder: (_, _) => const LibraryScreen()),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/songs/:id',
      builder: (_, state) =>
          LyricsScreen(id: int.tryParse(state.pathParameters['id'] ?? '')),
    ),
    GoRoute(
      path: '/studio',
      redirect: (_, state) => state.extra is SavedLines ? null : '/library',
      builder: (_, state) =>
          ShareStudioScreen(selection: state.extra! as SavedLines),
    ),
    GoRoute(
      path: '/settings',
      builder: (_, _) => const SettingsScreen(),
      routes: [
        GoRoute(path: 'cache', builder: (_, _) => const CacheScreen()),
        GoRoute(path: 'import', builder: (_, _) => const ImportScreen()),
        GoRoute(path: 'export', builder: (_, _) => const ExportScreen()),
        GoRoute(path: 'about', builder: (_, _) => const AboutAppScreen()),
      ],
    ),
  ],
);
