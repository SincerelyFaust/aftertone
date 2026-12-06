import 'package:aftertone/src/features/share_studio/models/lyric_card_format.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_layout.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_palette.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/lyric_card_design.freezed.dart';

/// The screen-local settings for a lyric card. No persistence is required.
@freezed
abstract class LyricCardDesign with _$LyricCardDesign {
  const factory({
    @Default(LyricCardPalette.ink) LyricCardPalette palette,
    @Default(LyricCardLayout.classic) LyricCardLayout layout,
    @Default(LyricCardFormat.square) LyricCardFormat format,
    @Default(21.0) double fontSize,
    @Default(false) bool includeAlbum,
    // Null preserves the typography supplied by the selected layout.
    bool? bold,
    bool? italic,
    @Default(false) bool underline,
    @Default(false) bool strikethrough,
  }) = _LyricCardDesign;
}
