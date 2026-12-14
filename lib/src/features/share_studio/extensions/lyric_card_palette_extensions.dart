import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_palette.dart';
import 'package:material_ui/material_ui.dart';

extension LyricCardPalettePresentation on LyricCardPalette {
  String label(BuildContext context) => switch (this) {
    LyricCardPalette.ink => context.t.shareStudio.card.palette.ink,
    LyricCardPalette.violet => context.t.shareStudio.card.palette.violet,
    LyricCardPalette.sand => context.t.shareStudio.card.palette.sand,
    LyricCardPalette.tide => context.t.shareStudio.card.palette.tide,
    LyricCardPalette.rose => context.t.shareStudio.card.palette.rose,
    LyricCardPalette.slate => context.t.shareStudio.card.palette.slate,
    LyricCardPalette.moss => context.t.shareStudio.card.palette.moss,
    LyricCardPalette.amber => context.t.shareStudio.card.palette.amber,
    LyricCardPalette.obsidian => context.t.shareStudio.card.palette.obsidian,
    LyricCardPalette.porcelain => context.t.shareStudio.card.palette.porcelain,
  };
}
