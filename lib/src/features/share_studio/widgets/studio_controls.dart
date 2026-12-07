import 'dart:math' as math;

import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/share_studio/extensions/lyric_card_format_extensions.dart';
import 'package:aftertone/src/features/share_studio/extensions/lyric_card_layout_extensions.dart';
import 'package:aftertone/src/features/share_studio/extensions/lyric_card_palette_extensions.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_design.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_format.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_layout.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_palette.dart';
import 'package:material_ui/material_ui.dart';

/// Presentation-only editor controls. The screen owns the current design.
class StudioControls extends StatelessWidget {
  const new({
    super.key,
    required this.design,
    required this.maxFontSize,
    required this.hasAlbum,
    required this.disabled,
    required this.onChanged,
  });

  final LyricCardDesign design;
  final double maxFontSize;
  final bool hasAlbum;
  final bool disabled;
  final ValueChanged<LyricCardDesign> onChanged;

  double get _minFontSize =>
      math.min(8, math.min(design.fontSize, maxFontSize / 2));

  bool get _isBold =>
      design.bold ??
      (design.layout.defaultFontWeight.value >= FontWeight.bold.value);
  bool get _isItalic =>
      design.italic ?? (design.layout.defaultFontStyle == FontStyle.italic);

  @override
  Widget build(BuildContext context) {
    final t = context.t.shareStudio;
    final text = Theme.of(context).textTheme;
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      sliver: SliverToBoxAdapter(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _StudioGroupHeading(
                  title: t.card.title,
                  icon: Icons.dashboard_customize_outlined,
                ),
                const SizedBox(height: 14),
                Text(t.card.format.title, style: text.labelLarge),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final format in LyricCardFormat.values)
                      ChoiceChip(
                        showCheckmark: false,
                        avatar: Icon(
                          design.format == format
                              ? Icons.check_rounded
                              : format.icon,
                          size: 18,
                        ),
                        label: Text(format.label(context)),
                        selected: design.format == format,
                        onSelected: disabled
                            ? null
                            : (_) => onChanged(design.copyWith(format: format)),
                      ),
                  ],
                ),
                Text(
                  '${design.format.exportWidth} × '
                  '${design.format.exportHeight}',
                  style: text.bodySmall,
                ),
                const SizedBox(height: 18),
                Text(t.card.layout.title, style: text.labelLarge),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final layout in LyricCardLayout.values)
                      ChoiceChip(
                        showCheckmark: false,
                        avatar: Icon(
                          design.layout == layout
                              ? Icons.check_rounded
                              : layout.icon,
                          size: 18,
                        ),
                        label: Text(layout.label(context)),
                        selected: design.layout == layout,
                        onSelected: disabled
                            ? null
                            : (_) => onChanged(design.copyWith(layout: layout)),
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(t.card.palette.title, style: text.labelLarge),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  children: [
                    for (final palette in LyricCardPalette.values)
                      Tooltip(
                        message: palette.label(context),
                        child: ChoiceChip(
                          showCheckmark: false,
                          avatar: design.palette == palette
                              ? const Icon(Icons.check_rounded, size: 18)
                              : DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: palette.background,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: palette.accent,
                                      width: 3,
                                    ),
                                  ),
                                  child: const SizedBox.square(dimension: 22),
                                ),
                          label: Text(palette.label(context)),
                          selected: design.palette == palette,
                          onSelected: disabled
                              ? null
                              : (_) => onChanged(
                                  design.copyWith(palette: palette),
                                ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 20),
                _StudioGroupHeading(
                  title: t.text.title,
                  icon: Icons.text_fields_rounded,
                ),
                const SizedBox(height: 14),
                Text(t.text.size, style: text.labelLarge),
                SizedBox(
                  width: double.infinity,
                  child: Slider(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    value: design.fontSize.clamp(_minFontSize, maxFontSize),
                    min: _minFontSize,
                    max: maxFontSize,
                    onChanged: disabled
                        ? null
                        : (value) =>
                              onChanged(design.copyWith(fontSize: value)),
                  ),
                ),
                const SizedBox(height: 18),
                Text(t.text.style.title, style: text.labelLarge),
                Wrap(
                  spacing: 8,
                  children: [
                    FilterChip(
                      showCheckmark: false,
                      avatar: Icon(
                        _isBold ? Icons.check_rounded : Icons.format_bold,
                        size: 18,
                      ),
                      label: Text(t.text.style.bold),
                      selected: _isBold,
                      onSelected: disabled
                          ? null
                          : (value) => onChanged(design.copyWith(bold: value)),
                    ),
                    FilterChip(
                      showCheckmark: false,
                      avatar: Icon(
                        _isItalic ? Icons.check_rounded : Icons.format_italic,
                        size: 18,
                      ),
                      label: Text(t.text.style.italic),
                      selected: _isItalic,
                      onSelected: disabled
                          ? null
                          : (value) =>
                                onChanged(design.copyWith(italic: value)),
                    ),
                    FilterChip(
                      showCheckmark: false,
                      avatar: Icon(
                        design.underline
                            ? Icons.check_rounded
                            : Icons.format_underlined,
                        size: 18,
                      ),
                      label: Text(t.text.style.underline),
                      selected: design.underline,
                      onSelected: disabled
                          ? null
                          : (value) =>
                                onChanged(design.copyWith(underline: value)),
                    ),
                    FilterChip(
                      showCheckmark: false,
                      avatar: Icon(
                        design.strikethrough
                            ? Icons.check_rounded
                            : Icons.format_strikethrough,
                        size: 18,
                      ),
                      label: Text(t.text.style.strikethrough),
                      selected: design.strikethrough,
                      onSelected: disabled
                          ? null
                          : (value) => onChanged(
                              design.copyWith(strikethrough: value),
                            ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 20),
                _StudioGroupHeading(
                  title: t.song.title,
                  icon: Icons.music_note_outlined,
                ),
                const SizedBox(height: 14),
                MergeSemantics(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(t.song.includeAlbum, style: text.bodyLarge),
                      ),
                      const SizedBox(width: 8),
                      Switch(
                        value: design.includeAlbum,
                        onChanged: disabled || !hasAlbum
                            ? null
                            : (value) => onChanged(
                                design.copyWith(includeAlbum: value),
                              ),
                      ),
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

/// Compact, unboxed heading for a group of editor controls.
class _StudioGroupHeading extends StatelessWidget {
  const new({required this.title, required this.icon});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;
    return Semantics(
      header: true,
      child: Row(
        children: [
          ExcludeSemantics(child: Icon(icon, size: 18, color: color)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.labelLarge?.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}
