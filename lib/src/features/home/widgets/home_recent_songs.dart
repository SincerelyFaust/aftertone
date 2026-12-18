import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/library/widgets/library_song_list.dart';
import 'package:aftertone/src/features/library/widgets/library_song_tile.dart';
import 'package:aftertone/src/features/lyrics/models/song_metadata.dart';
import 'package:aftertone/src/widgets/app_state_view.dart';
import 'package:material_ui/material_ui.dart';

class HomeRecentSongs extends StatelessWidget {
  const new({super.key, required this.songs});

  final List<SongMetadata> songs;

  @override
  Widget build(BuildContext context) {
    if (songs.isEmpty) {
      return EmptySection(
        icon: Icons.history_rounded,
        message: context.t.home.recent.empty,
      );
    }

    return LibrarySongList(
      songs: songs,
      collection: LibrarySongCollection.recent,
    );
  }
}
