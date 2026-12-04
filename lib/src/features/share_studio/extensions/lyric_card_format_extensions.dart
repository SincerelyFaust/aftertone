import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_format.dart';
import 'package:material_ui/material_ui.dart';

extension LyricCardFormatPresentation on LyricCardFormat {
  String label(BuildContext context) => switch (this) {
    LyricCardFormat.square => context.t.lyrics.square,
    LyricCardFormat.portrait => context.t.lyrics.portrait,
    LyricCardFormat.story => context.t.lyrics.story,
  };

  IconData get icon => switch (this) {
    LyricCardFormat.square => Icons.crop_square_rounded,
    LyricCardFormat.portrait => Icons.crop_portrait_rounded,
    LyricCardFormat.story => Icons.smartphone_rounded,
  };
}
