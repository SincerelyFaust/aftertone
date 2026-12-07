import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/library/widgets/library_song_tile.dart';
import 'package:aftertone/src/features/lyrics/models/song_metadata.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:material_ui/material_ui.dart';

class HomeRecentSongs extends StatelessWidget {
  const new({super.key, required this.songs});

  final List<SongMetadata> songs;

  @override
  Widget build(BuildContext context) {
    if (songs.isEmpty) {
      final theme = Theme.of(context);
      final scheme = theme.colorScheme;

      return Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Icon(Icons.history_rounded, color: scheme.primary, size: 28),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  context.t.home.recent.empty,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return SlidableAutoCloseBehavior(
      child: Column(
        children: [
          for (final song in songs)
            LibrarySongTile(
              key: ValueKey(song.id),
              song: song,
              collection: LibrarySongCollection.recent,
            ),
        ],
      ),
    );
  }
}
