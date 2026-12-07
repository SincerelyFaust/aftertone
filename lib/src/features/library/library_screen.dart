import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/library/providers/library_provider.dart';
import 'package:aftertone/src/features/library/widgets/library_skeleton.dart';
import 'package:aftertone/src/features/library/widgets/library_song_tile.dart';
import 'package:aftertone/src/features/library/widgets/saved_lines_card.dart';
import 'package:aftertone/src/navigation/main_navigation_shell.dart';
import 'package:aftertone/src/widgets/app_scroll_view.dart';
import 'package:aftertone/src/widgets/app_section_heading.dart';
import 'package:aftertone/src/widgets/app_state_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:material_ui/material_ui.dart';

class LibraryScreen extends ConsumerWidget {
  const new({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    return Scaffold(
      body: AppScrollView(
        appBar: SliverAppBar(primary: false, title: Text(t.library.title)),
        slivers: [
          ref
              .watch(libraryProvider)
              .when(
                loading: () => const LibrarySkeleton(),
                error: (_, _) => SliverFillRemaining(
                  hasScrollBody: false,
                  child: AppErrorView(
                    message: t.common.saveError,
                    onRetry: () => ref.invalidate(libraryProvider),
                  ),
                ),
                data: (data) => SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    20,
                    12,
                    20,
                    mainNavigationBottomPadding(context),
                  ),
                  sliver: SliverList.list(
                    children: [
                      AppSectionHeading(t.library.savedSongs.title),
                      const SizedBox(height: 10),
                      if (data.favourites.isEmpty)
                        Text(t.library.savedSongs.empty),
                      SlidableAutoCloseBehavior(
                        child: Column(
                          children: [
                            for (final song in data.favourites)
                              LibrarySongTile(
                                key: ValueKey(song.id),
                                song: song,
                                collection: LibrarySongCollection.favourites,
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                      AppSectionHeading(t.library.savedLines.title),
                      const SizedBox(height: 12),
                      if (data.lines.isEmpty) Text(t.library.savedLines.empty),
                      for (final selection in data.lines)
                        Padding(
                          key: ValueKey((selection.song.id, selection.text)),
                          padding: const EdgeInsets.only(bottom: 12),
                          child: SavedLinesCard(selection: selection),
                        ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
