import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/home/widgets/home_discovery_card.dart';
import 'package:aftertone/src/features/home/widgets/home_library_preview.dart';
import 'package:aftertone/src/features/home/widgets/home_library_skeleton.dart';
import 'package:aftertone/src/features/home/widgets/home_recent_songs.dart';
import 'package:aftertone/src/features/library/providers/library_provider.dart';
import 'package:aftertone/src/features/lyrics/widgets/lyrics_skeletons.dart';
import 'package:aftertone/src/navigation/main_navigation_shell.dart';
import 'package:aftertone/src/widgets/app_content_reveal.dart';
import 'package:aftertone/src/widgets/app_logomark.dart';
import 'package:aftertone/src/widgets/app_logotype.dart';
import 'package:aftertone/src/widgets/app_scroll_view.dart';
import 'package:aftertone/src/widgets/app_section_heading.dart';
import 'package:aftertone/src/widgets/app_state_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final library = ref.watch(libraryProvider);

    return Scaffold(
      body: AppScrollView(
        appBar: SliverAppBar(
          title: const Row(
            children: [
              AppLogomark(size: 34),
              SizedBox(width: 9),
              AppLogotype(height: 22),
            ],
          ),
          actions: [
            IconButton(
              tooltip: context.t.settings.title,
              onPressed: () => context.push('/settings'),
              icon: const Icon(Icons.settings_outlined),
            ),
          ],
        ),
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              20,
              12,
              20,
              mainNavigationBottomPadding(context),
            ),
            sliver: SliverList.list(
              children: [
                const HomeDiscoveryCard(),
                const SizedBox(height: 20),
                AppContentReveal(
                  loading:
                      library.isLoading &&
                      !library.hasValue &&
                      !library.hasError,
                  child: library.when(
                    skipLoadingOnRefresh: true,
                    skipLoadingOnReload: library.hasValue || library.hasError,
                    loading: () => Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const HomeLibrarySkeleton(),
                        const SizedBox(height: 28),
                        AppSectionHeading(t.home.recent.title),
                        const SizedBox(height: 10),
                        const SongListSkeleton(count: 3),
                      ],
                    ),
                    error: (_, _) => AppErrorView(
                      message: t.common.loadError,
                      onRetry: () => ref.invalidate(libraryProvider),
                      retrying: library.isLoading,
                    ),
                    data: (data) => Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        HomeLibraryPreview(data: data),
                        const SizedBox(height: 28),
                        AppSectionHeading(t.home.recent.title),
                        const SizedBox(height: 10),
                        HomeRecentSongs(songs: data.recent),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
