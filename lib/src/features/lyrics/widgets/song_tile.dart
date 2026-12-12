import 'dart:async';

import 'package:aftertone/src/features/lyrics/models/song_metadata.dart';
import 'package:aftertone/src/theme/app_shapes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SongTile extends StatelessWidget {
  const new({super.key, required this.song, this.onOpen});

  static const horizontalPadding = 12.0;
  static const thumbnailSize = 52.0;
  static const titleGap = 12.0;
  static const minTileHeight = 68.0;
  static const contentPadding = EdgeInsets.symmetric(
    horizontal: horizontalPadding,
    vertical: 4,
  );
  static const separator = Divider(
    indent: horizontalPadding + thumbnailSize + titleGap,
    endIndent: horizontalPadding,
  );

  final SongMetadata song;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const shape = RoundedRectangleBorder(borderRadius: AppShapes.songTile);

    return Material(
      color: scheme.surface,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        shape: shape,
        contentPadding: contentPadding,
        minVerticalPadding: 6,
        minTileHeight: minTileHeight,
        minLeadingWidth: thumbnailSize,
        horizontalTitleGap: titleGap,
        leading: Container(
          width: thumbnailSize,
          height: thumbnailSize,
          decoration: BoxDecoration(
            color: scheme.primaryContainer,
            borderRadius: AppShapes.songTile,
          ),
          child: Icon(
            Icons.music_note_rounded,
            color: scheme.onPrimaryContainer,
          ),
        ),
        title: Text(
          song.trackName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          [
            song.artistName,
            song.albumName,
          ].where((value) => value.isNotEmpty).join(' · '),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () {
          onOpen?.call();
          unawaited(context.push<void>('/songs/${song.id}'));
        },
      ),
    );
  }
}
