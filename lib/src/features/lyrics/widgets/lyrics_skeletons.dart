import 'package:aftertone/src/features/lyrics/widgets/song_tile.dart';
import 'package:aftertone/src/widgets/app_skeleton.dart';
import 'package:material_ui/material_ui.dart';

/// Same leading thumbnail and text arrangement as a real SongTile.
class SongTileSkeleton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: SongTile.minTileHeight),
    child: const Padding(
      padding: SongTile.contentPadding,
      child: Row(
        children: [
          AppSkeletonBlock(
            width: SongTile.thumbnailSize,
            height: SongTile.thumbnailSize,
            radius: 14,
          ),
          SizedBox(width: SongTile.titleGap),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSkeletonLine(fraction: 0.72, height: 16),
                SizedBox(height: 8),
                AppSkeletonLine(fraction: 0.48, height: 12),
              ],
            ),
          ),
          SizedBox(width: SongTile.titleGap),
          SizedBox(
            width: 24,
            child: Center(child: AppSkeletonBlock(width: 16, height: 16)),
          ),
        ],
      ),
    ),
  );
}

/// Inline song placeholders for an already scrollable parent (e.g. Home).
class SongListSkeleton extends StatelessWidget {
  const new({super.key, this.count = 4});

  final int count;

  @override
  Widget build(BuildContext context) => AppSkeleton(
    child: Column(
      children: [
        for (var index = 0; index < count; index++) ...[
          if (index > 0) SongTile.separator,
          const SongTileSkeleton(),
        ],
      ],
    ),
  );
}

class LyricsReaderSkeleton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: EdgeInsets.fromLTRB(
      20,
      8,
      20,
      24 + MediaQuery.paddingOf(context).bottom,
    ),
    sliver: SliverList.list(
      children: const [
        AppSkeleton(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppSkeletonLine(fraction: 0.78, height: 34),
              SizedBox(height: 8),
              AppSkeletonLine(fraction: 0.46, height: 20),
              SizedBox(height: 4),
              AppSkeletonLine(fraction: 0.58),
              SizedBox(height: 30),
              AppSkeletonLine(fraction: 0.52, height: 12),
              SizedBox(height: 18),
              _StanzaSkeleton(fractions: [0.88, 0.70, 0.94, 0.57]),
              SizedBox(height: 30),
              _StanzaSkeleton(fractions: [0.74, 0.91, 0.64, 0.82]),
              SizedBox(height: 30),
              _StanzaSkeleton(fractions: [0.92, 0.67, 0.79, 0.53]),
            ],
          ),
        ),
      ],
    ),
  );
}

class _StanzaSkeleton extends StatelessWidget {
  const new({required this.fractions});

  final List<double> fractions;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (final fraction in fractions)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 8),
          child: AppSkeletonLine(fraction: fraction, height: 28),
        ),
    ],
  );
}
