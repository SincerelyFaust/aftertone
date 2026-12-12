import 'package:aftertone/src/features/library/widgets/library_song_tile.dart';
import 'package:aftertone/src/features/lyrics/models/song_metadata.dart';
import 'package:aftertone/src/features/lyrics/widgets/song_tile.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:material_ui/material_ui.dart';

class LibrarySongList extends StatelessWidget {
  const new({super.key, required this.songs, required this.collection});

  final List<SongMetadata> songs;
  final LibrarySongCollection collection;

  @override
  Widget build(BuildContext context) {
    if (songs.isEmpty) return const SizedBox.shrink();

    return SlidableAutoCloseBehavior(
      child: Column(
        children: [
          for (final (index, song) in songs.indexed) ...[
            if (index > 0) SongTile.separator,
            LibrarySongTile(
              key: ValueKey(song.id),
              song: song,
              collection: collection,
            ),
          ],
        ],
      ),
    );
  }
}
