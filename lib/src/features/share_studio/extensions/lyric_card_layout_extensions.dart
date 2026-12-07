import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_layout.dart';
import 'package:material_ui/material_ui.dart';

extension LyricCardLayoutPresentation on LyricCardLayout {
  String label(BuildContext context) => switch (this) {
    LyricCardLayout.classic => context.t.shareStudio.card.layout.classic,
    LyricCardLayout.still => context.t.shareStudio.card.layout.still,
    LyricCardLayout.offset => context.t.shareStudio.card.layout.offset,
    LyricCardLayout.highlight => context.t.shareStudio.card.layout.highlight,
    LyricCardLayout.poster => context.t.shareStudio.card.layout.poster,
    LyricCardLayout.split => context.t.shareStudio.card.layout.split,
    LyricCardLayout.margin => context.t.shareStudio.card.layout.margin,
    LyricCardLayout.statement => context.t.shareStudio.card.layout.statement,
  };

  FontWeight get defaultFontWeight => switch (this) {
    LyricCardLayout.classic => FontWeight.w700,
    LyricCardLayout.still => FontWeight.w500,
    LyricCardLayout.offset => FontWeight.w500,
    LyricCardLayout.highlight => FontWeight.w700,
    LyricCardLayout.poster => FontWeight.w800,
    LyricCardLayout.split => FontWeight.w700,
    LyricCardLayout.margin => FontWeight.w600,
    LyricCardLayout.statement => FontWeight.w800,
  };

  FontStyle get defaultFontStyle => FontStyle.normal;

  IconData get icon => switch (this) {
    LyricCardLayout.classic => Icons.format_quote_rounded,
    LyricCardLayout.still => Icons.format_align_center_rounded,
    LyricCardLayout.offset => Icons.format_align_right_rounded,
    LyricCardLayout.highlight => Icons.highlight_rounded,
    LyricCardLayout.poster => Icons.text_fields_rounded,
    LyricCardLayout.split => Icons.view_agenda_rounded,
    LyricCardLayout.margin => Icons.format_indent_increase_rounded,
    LyricCardLayout.statement => Icons.format_bold_rounded,
  };
}
