import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_palette.dart';
import 'package:material_ui/material_ui.dart';

extension LyricCardPalettePresentation on LyricCardPalette {
  String label(BuildContext context) => switch (this) {
    LyricCardPalette.ink => context.t.lyrics.paletteInk,
    LyricCardPalette.violet => context.t.lyrics.paletteViolet,
    LyricCardPalette.sand => context.t.lyrics.paletteSand,
    LyricCardPalette.tide => context.t.lyrics.paletteTide,
    LyricCardPalette.rose => context.t.lyrics.paletteRose,
    LyricCardPalette.slate => context.t.lyrics.paletteSlate,
    LyricCardPalette.moss => context.t.lyrics.paletteMoss,
    LyricCardPalette.amber => context.t.lyrics.paletteAmber,
  };
}
