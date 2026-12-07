import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_format.dart';
import 'package:material_ui/material_ui.dart';

/// The same fixed-size card is fitted into a responsive editor viewport.
class StudioPreview extends StatelessWidget {
  const new({
    super.key,
    required this.format,
    required this.maxHeight,
    required this.previewKey,
    required this.card,
  });

  static const double _minPinnedHeight = 480;

  final LyricCardFormat format;
  final double maxHeight;
  final GlobalKey<State<StatefulWidget>> previewKey;
  final Widget card;

  /// Check the mounted sliver rather than recomputing a viewport threshold.
  static bool isPinned(GlobalKey<State<StatefulWidget>> previewKey) =>
      previewKey.currentContext
          ?.findAncestorWidgetOfExactType<PinnedHeaderSliver>() !=
      null;

  @override
  Widget build(BuildContext context) {
    final preview = ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 340,
              maxHeight: (maxHeight * .42).clamp(120.0, 340.0),
            ),
            child: AspectRatio(
              aspectRatio: format.aspectRatio,
              child: FittedBox(
                child: RepaintBoundary(
                  key: previewKey,
                  child: SizedBox(
                    width: LyricCardFormat.logicalWidth,
                    height: format.logicalHeight,
                    child: card,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    // Keep the card visible when there is room to edit below it.
    return maxHeight >= _minPinnedHeight
        ? PinnedHeaderSliver(child: preview)
        : SliverToBoxAdapter(child: preview);
  }
}

/// Enlarges the current design without changing its logical canvas size.
class StudioFullscreenPreview extends StatelessWidget {
  const new({super.key, required this.format, required this.card});

  final LyricCardFormat format;
  final Widget card;

  @override
  Widget build(BuildContext context) => Dialog.fullscreen(
    child: Scaffold(
      appBar: AppBar(
        title: Text(context.t.shareStudio.preview.title),
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close_rounded),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: FittedBox(
              child: SizedBox(
                width: LyricCardFormat.logicalWidth,
                height: format.logicalHeight,
                child: card,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
