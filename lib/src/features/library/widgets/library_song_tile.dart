import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/library/providers/library_provider.dart';
import 'package:aftertone/src/features/lyrics/models/song_metadata.dart';
import 'package:aftertone/src/features/lyrics/widgets/song_tile.dart';
import 'package:aftertone/src/theme/app_shapes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:material_ui/material_ui.dart';

enum LibrarySongCollection { recent, favourites }

/// Removes a song from this collection only; saved excerpts are independent.
class LibrarySongTile extends ConsumerStatefulWidget {
  const new({super.key, required this.song, required this.collection});

  final SongMetadata song;
  final LibrarySongCollection collection;

  @override
  ConsumerState<LibrarySongTile> createState() => _LibrarySongTileState();
}

class _LibrarySongTileState extends ConsumerState<LibrarySongTile> {
  bool _removing = false;

  Future<void> _remove() async {
    if (_removing) return;
    setState(() => _removing = true);
    try {
      final controller = ref.read(libraryProvider.notifier);
      await switch (widget.collection) {
        LibrarySongCollection.recent => controller.removeRecent(widget.song.id),
        LibrarySongCollection.favourites => controller.removeFavourite(
          widget.song.id,
        ),
      };
    } on Object {
      if (mounted) context.showMessage(context.t.lyrics.saveError);
    } finally {
      if (mounted) setState(() => _removing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final label = context.t.common.delete;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: ClipRRect(
        borderRadius: AppShapes.songTile,
        child: Slidable(
          groupTag: widget.collection,
          enabled: !_removing,
          endActionPane: ActionPane(
            motion: const BehindMotion(),
            extentRatio: 0.28,
            children: [
              SlidableAction(
                onPressed: (_) => _remove(),
                backgroundColor: scheme.errorContainer,
                foregroundColor: scheme.onErrorContainer,
                icon: Icons.delete_outline_rounded,
                label: label,
              ),
            ],
          ),
          child: SongTile(
            song: widget.song,
            trailing: PopupMenuButton<String>(
              tooltip: label,
              enabled: !_removing,
              icon: const Icon(Icons.more_horiz_rounded),
              onSelected: (_) => _remove(),
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete_outline_rounded, color: scheme.error),
                      const SizedBox(width: 12),
                      Text(label, style: TextStyle(color: scheme.error)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
