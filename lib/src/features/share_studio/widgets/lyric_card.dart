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
  static const double _marginIndent = 20;

  double get _contentWidth =>
      LyricCardFormat.logicalWidth -
      2 * _padding -
      (layout == LyricCardLayout.margin ? _marginIndent : 0);

  bool get _centered => layout == LyricCardLayout.still;
  bool get _rightAligned => layout == LyricCardLayout.offset;

  Color get _lyricColor => switch (layout) {
    LyricCardLayout.highlight => palette.background,
    LyricCardLayout.statement => palette.accent,
    _ => palette.foreground,
  };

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

  TextStyle get _lyricStyle => TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    color: _lyricColor,
    fontSize: switch (layout) {
      LyricCardLayout.poster => fontSize * 1.3,
      LyricCardLayout.statement => fontSize * 1.45,
      _ => fontSize,
    },
    letterSpacing: switch (layout) {
      LyricCardLayout.poster => -.8,
      LyricCardLayout.statement => -1.2,
      _ => null,
    },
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
    decorationColor: _lyricColor,
    height: switch (layout) {
      LyricCardLayout.classic => 1.25,
      LyricCardLayout.highlight => 1.55,
      LyricCardLayout.poster || LyricCardLayout.statement => 1.15,
      _ => 1.4,
    },
  );

  Widget _lyrics() => Expanded(
    child: Align(
      alignment: _alignment,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: _alignment,
        child: SizedBox(
          width: _contentWidth,
          child: layout == LyricCardLayout.highlight
              ? _HighlightedLyrics(
                  text: selection.text,
                  style: _lyricStyle,
                  color: palette.accent,
                )
              : Text(selection.text, textAlign: _textAlign, style: _lyricStyle),
        ),
      ),
    ),
  );

  Widget _attribution({Color? color}) => Column(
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
          color: color ?? palette.foreground,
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
                  color: (color ?? palette.foreground).withValues(
                    alpha: color == null ? .4 : .7,
                  ),
                ),
              ),
              TextSpan(
                text: selection.song.albumName.trim(),
                style: TextStyle(
                  color: (color ?? palette.foreground).withValues(
                    alpha: color == null ? .65 : .95,
                  ),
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
          color: (color ?? palette.foreground).withValues(
            alpha: color == null ? .8 : 1,
          ),
          fontSize: 12,
          height: 1.3,
        ),
      ),
    ],
  );

  Widget _logo({Color? background}) => AppLogotype(
    height: 13,
    backgroundBrightness: ThemeData.estimateBrightnessForColor(
      background ?? palette.background,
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

  List<Widget> _still() => [
    _rule(width: 20),
    const SizedBox(height: 20),
    _lyrics(),
    const SizedBox(height: 20),
    _attribution(),
    const SizedBox(height: 16),
    _logo(),
  ];

  List<Widget> _offset() => [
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

  List<Widget> _highlight() => [
    _lyrics(),
    const SizedBox(height: 20),
    _attribution(),
    const SizedBox(height: 12),
    Align(alignment: Alignment.centerRight, child: _logo()),
  ];

  List<Widget> _poster() => [
    _attribution(),
    const SizedBox(height: 20),
    _lyrics(),
    const SizedBox(height: 20),
    _logo(),
  ];

  List<Widget> _split() => [
    Expanded(
      child: Padding(
        padding: const EdgeInsets.all(_padding),
        child: Column(children: [_lyrics()]),
      ),
    ),
    ColoredBox(
      color: palette.accent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: _padding, vertical: 20),
        child: Row(
          children: [
            Expanded(child: _attribution(color: palette.background)),
            const SizedBox(width: 12),
            _logo(background: palette.accent),
          ],
        ),
      ),
    ),
  ];

  List<Widget> _margin() => [
    _attribution(),
    const SizedBox(height: 20),
    _lyrics(),
    const SizedBox(height: 20),
    _logo(),
  ];

  List<Widget> _statement() => [
    Align(alignment: Alignment.centerRight, child: _logo()),
    const SizedBox(height: 20),
    _lyrics(),
    const SizedBox(height: 20),
    _attribution(),
  ];

  @override
  Widget build(BuildContext context) {
    final composition = Column(
      crossAxisAlignment: layout == LyricCardLayout.split
          ? CrossAxisAlignment.stretch
          : _crossAxisAlignment,
      children: switch (layout) {
        LyricCardLayout.classic => _classic(),
        LyricCardLayout.still => _still(),
        LyricCardLayout.offset => _offset(),
        LyricCardLayout.highlight => _highlight(),
        LyricCardLayout.poster => _poster(),
        LyricCardLayout.split => _split(),
        LyricCardLayout.margin => _margin(),
        LyricCardLayout.statement => _statement(),
      },
    );
    return MediaQuery.withNoTextScaling(
      child: ColoredBox(
        color: palette.background,
        child: Padding(
          padding: layout == LyricCardLayout.split
              ? EdgeInsets.zero
              : const EdgeInsets.all(_padding),
          child: layout == LyricCardLayout.margin
              ? DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border(
                      left: BorderSide(color: palette.accent, width: 3),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: _marginIndent),
                    child: composition,
                  ),
                )
              : composition,
        ),
      ),
    );
  }
}

/// Paints a separate highlight behind each visual line, including soft wraps.
class _HighlightedLyrics extends StatelessWidget {
  const new({required this.text, required this.style, required this.color});

  final String text;
  final TextStyle style;
  final Color color;

  static const double _horizontalPadding = 6;
  static const double _lineGap = 4;

  @override
  Widget build(BuildContext context) {
    final direction = Directionality.of(context);
    final locale = Localizations.maybeLocaleOf(context);
    final effectiveStyle = MediaQuery.boldTextOf(context)
        ? style.merge(const TextStyle(fontWeight: FontWeight.bold))
        : style;
    return CustomPaint(
      painter: _LyricHighlightPainter(
        text: text,
        style: effectiveStyle,
        color: color,
        direction: direction,
        locale: locale,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: _horizontalPadding),
        child: Text(
          text,
          style: style,
          textAlign: TextAlign.start,
          textDirection: direction,
          locale: locale,
          textHeightBehavior: const TextHeightBehavior(),
          textWidthBasis: TextWidthBasis.parent,
        ),
      ),
    );
  }
}

class _LyricHighlightPainter extends CustomPainter {
  const new({
    required this.text,
    required this.style,
    required this.color,
    required this.direction,
    required this.locale,
  });

  final String text;
  final TextStyle style;
  final Color color;
  final TextDirection direction;
  final Locale? locale;

  @override
  void paint(Canvas canvas, Size size) {
    const padding = _HighlightedLyrics._horizontalPadding;
    const gap = _HighlightedLyrics._lineGap;
    final width = size.width - 2 * padding;
    if (width <= 0) return;

    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: direction,
      locale: locale,
      textHeightBehavior: const TextHeightBehavior(),
    )..layout(minWidth: width, maxWidth: width);

    final lines = painter.computeLineMetrics();
    final paint = Paint()..color = color;
    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      if (line.width <= 0) continue;

      final top = line.baseline - line.ascent;
      final bottom = i + 1 < lines.length
          ? lines[i + 1].baseline - lines[i + 1].ascent
          : painter.height;
      // Reserve half the gap on either side of every line boundary.
      // The text is inset by [padding] on both sides of its highlight.
      canvas.drawRect(
        Rect.fromLTRB(
          line.left,
          top + gap / 2,
          line.left + line.width + 2 * padding,
          bottom - gap / 2,
        ),
        paint,
      );
    }
    painter.dispose();
  }

  @override
  bool shouldRepaint(covariant _LyricHighlightPainter oldDelegate) =>
      text != oldDelegate.text ||
      style != oldDelegate.style ||
      color != oldDelegate.color ||
      direction != oldDelegate.direction ||
      locale != oldDelegate.locale;
}
