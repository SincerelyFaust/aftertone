import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_layout.dart';
import 'package:material_ui/material_ui.dart';

extension LyricCardLayoutPresentation on LyricCardLayout {
  String label(BuildContext context) => switch (this) {
    LyricCardLayout.classic => context.t.lyrics.layoutClassic,
    LyricCardLayout.editorial => context.t.lyrics.layoutEditorial,
    LyricCardLayout.minimal => context.t.lyrics.layoutMinimal,
    LyricCardLayout.framed => context.t.lyrics.layoutFramed,
    LyricCardLayout.linerNotes => context.t.lyrics.layoutLinerNotes,
  };

  FontWeight get defaultFontWeight => switch (this) {
    LyricCardLayout.classic => FontWeight.w700,
    LyricCardLayout.editorial => FontWeight.w600,
    LyricCardLayout.minimal => FontWeight.w500,
    LyricCardLayout.framed => FontWeight.w600,
    LyricCardLayout.linerNotes => FontWeight.w500,
  };

  FontStyle get defaultFontStyle =>
      this == LyricCardLayout.editorial ? FontStyle.italic : FontStyle.normal;

  IconData get icon => switch (this) {
    LyricCardLayout.classic => Icons.format_quote_rounded,
    LyricCardLayout.editorial => Icons.view_headline_rounded,
    LyricCardLayout.minimal => Icons.format_align_center_rounded,
    LyricCardLayout.framed => Icons.crop_free_rounded,
    LyricCardLayout.linerNotes => Icons.format_align_right_rounded,
  };
}
