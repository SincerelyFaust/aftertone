import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:aftertone/src/features/share_studio/extensions/lyric_card_layout_extensions.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_format.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_layout.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_palette.dart';
import 'package:aftertone/src/widgets/app_logotype.dart';
import 'package:material_ui/material_ui.dart';

/// A fixed-width composition used by both the live preview and PNG export.
/// Long lyrics scale down within the available space, never get ellipsised.
class LyricCard extends StatelessWidget {
  const new({
    super.key,
    required this.selection,
    required this.palette,
    required this.layout,
    required this.fontSize,
    this.includeAlbum = false,
    this.bold,
    this.italic,
    this.underline = false,
    this.strikethrough = false,
  });

  final SavedLines selection;
  final LyricCardPalette palette;
  final LyricCardLayout layout;
  final double fontSize;
  final bool includeAlbum;
  // Null keeps the layout's original typography until explicitly changed.
  final bool? bold;
  final bool? italic;
  final bool underline;
  final bool strikethrough;

  static const double _padding = 28;
  static const double _framePadding = 12;

  double get _contentWidth =>
      LyricCardFormat.logicalWidth -
      2 * _padding -
      (layout == LyricCardLayout.framed ? 2 * _framePadding : 0);

  bool get _centered =>
      layout == LyricCardLayout.minimal || layout == LyricCardLayout.framed;
  bool get _rightAligned => layout == LyricCardLayout.linerNotes;

  Alignment get _alignment => _centered
      ? Alignment.center
      : _rightAligned
      ? Alignment.centerRight
      : Alignment.centerLeft;

  TextAlign get _textAlign => _centered
      ? TextAlign.center
      : _rightAligned
      ? TextAlign.end
      : TextAlign.start;

  CrossAxisAlignment get _crossAxisAlignment => _centered
      ? CrossAxisAlignment.center
      : _rightAligned
      ? CrossAxisAlignment.end
      : CrossAxisAlignment.start;

  Widget _rule({double width = 32}) => SizedBox(
    width: width,
    height: 2,
    child: ColoredBox(color: palette.accent),
  );

  Widget _lyrics() => Expanded(
    child: Align(
      alignment: _alignment,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: _alignment,
        child: SizedBox(
          width: _contentWidth,
          child: Text(
            selection.text,
            textAlign: _textAlign,
            style: TextStyle(
              inherit: false,
              fontFamily: 'Inter',
              color: palette.foreground,
              fontSize: fontSize,
              fontWeight: switch (bold) {
                true => FontWeight.bold,
                false => FontWeight.normal,
                null => layout.defaultFontWeight,
              },
              fontStyle: switch (italic) {
                true => FontStyle.italic,
                false => FontStyle.normal,
                null => layout.defaultFontStyle,
              },
              decoration: TextDecoration.combine([
                if (underline) TextDecoration.underline,
                if (strikethrough) TextDecoration.lineThrough,
              ]),
              decorationColor: palette.foreground,
              height: layout == LyricCardLayout.classic ? 1.25 : 1.4,
            ),
          ),
        ),
      ),
    ),
  );

  Widget _attribution() => Column(
    crossAxisAlignment: _crossAxisAlignment,
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        selection.song.trackName,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        textAlign: _textAlign,
        style: TextStyle(
          inherit: false,
          fontFamily: 'Inter',
          color: palette.foreground,
          fontSize: 14,
          fontWeight: FontWeight.w700,
          height: 1.25,
        ),
      ),
      const SizedBox(height: 3),
      Text.rich(
        TextSpan(
          text: selection.song.artistName,
          children: [
            if (includeAlbum && selection.song.albumName.trim().isNotEmpty) ...[
              TextSpan(
                text: ' · ',
                style: TextStyle(
                  color: palette.foreground.withValues(alpha: .4),
                ),
              ),
              TextSpan(
                text: selection.song.albumName.trim(),
                style: TextStyle(
                  color: palette.foreground.withValues(alpha: .65),
                ),
              ),
            ],
          ],
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: _textAlign,
        style: TextStyle(
          inherit: false,
          fontFamily: 'Inter',
          color: palette.foreground.withValues(alpha: .8),
          fontSize: 12,
          height: 1.3,
        ),
      ),
    ],
  );

  Widget _logo() => AppLogotype(
    height: 13,
    backgroundBrightness: ThemeData.estimateBrightnessForColor(
      palette.background,
    ),
  );

  List<Widget> _classic() => [
    Icon(Icons.format_quote_rounded, color: palette.accent, size: 36),
    const SizedBox(height: 8),
    _lyrics(),
    const SizedBox(height: 16),
    _rule(),
    const SizedBox(height: 12),
    _attribution(),
    const SizedBox(height: 12),
    _logo(),
  ];

  List<Widget> _editorial() => [
    _rule(width: _contentWidth),
    const SizedBox(height: 14),
    _attribution(),
    const SizedBox(height: 20),
    _lyrics(),
    const SizedBox(height: 20),
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _logo(),
        Icon(Icons.format_quote_rounded, color: palette.accent, size: 24),
      ],
    ),
  ];

  List<Widget> _minimal() => [
    _rule(width: 20),
    const SizedBox(height: 20),
    _lyrics(),
    const SizedBox(height: 20),
    _attribution(),
    const SizedBox(height: 16),
    _logo(),
  ];

  List<Widget> _framed() => [
    Icon(Icons.format_quote_rounded, color: palette.accent, size: 24),
    const SizedBox(height: 8),
    _lyrics(),
    const SizedBox(height: 12),
    _attribution(),
    const SizedBox(height: 12),
    _rule(width: 20),
    const SizedBox(height: 12),
    _logo(),
  ];

  List<Widget> _linerNotes() => [
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(Icons.format_quote_rounded, color: palette.accent, size: 30),
        _logo(),
      ],
    ),
    const SizedBox(height: 20),
    _lyrics(),
    const SizedBox(height: 16),
    _rule(width: _contentWidth),
    const SizedBox(height: 12),
    _attribution(),
  ];

  @override
  Widget build(BuildContext context) {
    final composition = Column(
      crossAxisAlignment: _crossAxisAlignment,
      children: switch (layout) {
        LyricCardLayout.classic => _classic(),
        LyricCardLayout.editorial => _editorial(),
        LyricCardLayout.minimal => _minimal(),
        LyricCardLayout.framed => _framed(),
        LyricCardLayout.linerNotes => _linerNotes(),
      },
    );
    return MediaQuery.withNoTextScaling(
      child: ColoredBox(
        color: palette.background,
        child: Padding(
          padding: const EdgeInsets.all(_padding),
          child: layout == LyricCardLayout.framed
              ? DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(color: palette.accent),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(_framePadding),
                    child: composition,
                  ),
                )
              : composition,
        ),
      ),
    );
  }
}
