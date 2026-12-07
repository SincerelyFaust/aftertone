import 'dart:math' as math;

import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:aftertone/src/features/share_studio/extensions/lyric_card_layout_extensions.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_format.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_layout.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_palette.dart';
import 'package:aftertone/src/widgets/app_logotype.dart';
import 'package:material_ui/material_ui.dart';

/// A fixed-width composition used by both the live preview and PNG export.
/// Lyrics use the available width and fit by font size, never by truncation.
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
    this.onMaxFontSizeChanged,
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
  final ValueChanged<double>? onMaxFontSizeChanged;

  static const double maxFontSize = 32;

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

  TextStyle _lyricStyle(double size) => TextStyle(
    inherit: false,
    fontFamily: 'Inter',
    color: _lyricColor,
    fontSize: switch (layout) {
      LyricCardLayout.poster => size * 1.3,
      LyricCardLayout.statement => size * 1.45,
      _ => size,
    },
    letterSpacing: switch (layout) {
      LyricCardLayout.poster => -.8 * size / 21,
      LyricCardLayout.statement => -1.2 * size / 21,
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
    leadingDistribution: layout == LyricCardLayout.highlight
        ? TextLeadingDistribution.even
        : null,
    height: switch (layout) {
      LyricCardLayout.classic => 1.25,
      LyricCardLayout.highlight => 1.2,
      LyricCardLayout.poster || LyricCardLayout.statement => 1.15,
      _ => 1.4,
    },
  );

  Widget _lyrics() => Expanded(
    child: LayoutBuilder(
      builder: (context, constraints) {
        final direction = Directionality.of(context);
        final locale = Localizations.maybeLocaleOf(context);
        final boldText = MediaQuery.boldTextOf(context);
        final highlighted = layout == LyricCardLayout.highlight;

        TextStyle styleFor(double size) {
          final style = _lyricStyle(size);
          return boldText ? style.copyWith(fontWeight: FontWeight.bold) : style;
        }

        _LyricTextLayout measure(double size) => _LyricTextLayout.measure(
          text: selection.text,
          style: styleFor(size),
          width: constraints.maxWidth,
          textAlign: _textAlign,
          direction: direction,
          locale: locale,
          highlighted: highlighted,
        );

        bool fits(double size) => measure(size).height <= constraints.maxHeight;

        // Find the largest font that fits the real lyric area, rewrapping at
        // each candidate size rather than shrinking an already wrapped block.
        double largestFittingSize(double limit) {
          if (fits(limit)) return limit;

          var lower = .5;
          var upper = limit;

          for (var i = 0; i < 12; i++) {
            final middle = (lower + upper) / 2;
            if (fits(middle)) {
              lower = middle;
            } else {
              upper = middle;
            }
          }
          return (lower * 10).floorToDouble() / 10;
        }

        final maximum = largestFittingSize(maxFontSize);
        final requested = math.min(fontSize, maximum);
        final requestedLayout = measure(requested);
        final fitted = requestedLayout.height <= constraints.maxHeight
            ? requested
            : largestFittingSize(requested);
        final measured = fitted == requested
            ? requestedLayout
            : measure(fitted);
        final style = styleFor(fitted);
        final onChanged = onMaxFontSizeChanged;
        if (onChanged != null) {
          WidgetsBinding.instance.addPostFrameCallback(
            (_) => onChanged(maximum),
          );
        }

        return Align(
          alignment: _alignment,
          child: SizedBox(
            width: constraints.maxWidth,
            child: highlighted
                ? _HighlightedLyrics(
                    text: selection.text,
                    lines: measured.lines,
                    style: style,
                    color: palette.accent,
                    direction: direction,
                    locale: locale,
                  )
                : RichText(
                    text: TextSpan(text: selection.text, style: style),
                    textAlign: _textAlign,
                    textDirection: direction,
                    locale: locale,
                  ),
          ),
        );
      },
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

/// Measures the same text and padding used by the rendered lyric widgets.
class _LyricTextLayout {
  const new({required this.height, this.lines = const []});

  factory measure({
    required String text,
    required TextStyle style,
    required double width,
    required TextAlign textAlign,
    required TextDirection direction,
    required Locale? locale,
    required bool highlighted,
  }) {
    TextPainter painterFor(String value, double maxWidth) => TextPainter(
      text: TextSpan(text: value, style: style),
      textAlign: textAlign,
      textDirection: direction,
      locale: locale,
    )..layout(maxWidth: maxWidth);

    if (!highlighted) {
      final painter = painterFor(text, width)
        ..layout(minWidth: width, maxWidth: width);
      final height = painter.height;
      painter.dispose();
      return _LyricTextLayout(height: height);
    }

    final lineWidth = math.max<double>(
      0,
      width - 2 * _HighlightedLyrics.horizontalPadding,
    );
    final lines = <String>[];
    var height = 0.0;

    // Resolve soft wraps at the final available text width, preserving hard
    // line breaks and empty lines. Each visual line gets its own padding.
    for (final paragraph in text.split(RegExp(r'\r\n|[\n\r\u2028\u2029]'))) {
      if (paragraph.isEmpty) {
        lines.add('');
        continue;
      }

      final painter = painterFor(paragraph, lineWidth);
      var offset = 0;
      while (offset < paragraph.length) {
        final boundary = painter.getLineBoundary(TextPosition(offset: offset));
        final end = boundary.end;
        if (end <= offset || end > paragraph.length) {
          // Retain the remaining text if a platform reports an invalid range.
          lines.add(paragraph.substring(offset).trimRight());
          break;
        }
        lines.add(paragraph.substring(offset, end).trimRight());
        offset = end;
      }
      painter.dispose();
    }

    for (final line in lines) {
      final painter = painterFor(line.isEmpty ? ' ' : line, lineWidth);
      height += painter.height + 2 * _HighlightedLyrics.verticalPadding;
      painter.dispose();
    }

    height += math.max(0, lines.length - 1) * _HighlightedLyrics.lineGap;
    return _LyricTextLayout(height: height, lines: lines);
  }

  final double height;
  final List<String> lines;
}

/// Separate padded backgrounds keep the gap and padding independent of font
/// metrics and avoid drawing a second, potentially misaligned text layout.
class _HighlightedLyrics extends StatelessWidget {
  const new({
    required this.text,
    required this.lines,
    required this.style,
    required this.color,
    required this.direction,
    required this.locale,
  });

  final String text;
  final List<String> lines;
  final TextStyle style;
  final Color color;
  final TextDirection direction;
  final Locale? locale;

  static const double horizontalPadding = 6;
  static const double verticalPadding = 3;
  static const double lineGap = 4;

  @override
  Widget build(BuildContext context) => Semantics(
    label: text,
    excludeSemantics: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < lines.length; i++) ...[
          if (i > 0) const SizedBox(height: lineGap),
          ColoredBox(
            color: lines[i].trim().isEmpty ? Colors.transparent : color,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: verticalPadding,
              ),
              child: RichText(
                text: TextSpan(
                  text: lines[i].isEmpty ? ' ' : lines[i],
                  style: style,
                ),
                textDirection: direction,
                locale: locale,
              ),
            ),
          ),
        ],
      ],
    ),
  );
}
