import 'package:aftertone/src/theme/brand_colors.dart';
import 'package:material_ui/material_ui.dart';

enum LyricCardPalette {
  ink(Color(0xFF151617), BrandColors.lime, Color(0xFFF8F8F3)),
  violet(Color(0xFF30233D), Color(0xFFEACDFF), Color(0xFFFFF3FF)),
  sand(Color(0xFFF0E6D5), Color(0xFF874C38), Color(0xFF392A25)),
  tide(Color(0xFF153D3D), Color(0xFF92E1D2), Color(0xFFF2FFFD)),
  rose(Color(0xFFF7E4E8), Color(0xFFA33456), Color(0xFF47212F)),
  slate(Color(0xFF1E2A3E), Color(0xFFADC9FF), Color(0xFFF3F6FF)),
  moss(Color(0xFF26382A), Color(0xFFC9DF9B), Color(0xFFF4F7EB)),
  amber(Color(0xFFFFE7C4), Color(0xFF964519), Color(0xFF472B1C)),
  obsidian(Color(0xFF000000), Color(0xFFFFFFFF), Color(0xFFFFFFFF)),
  porcelain(Color(0xFFFFFFFF), Color(0xFF000000), Color(0xFF000000));

  new(this.background, this.accent, this.foreground);

  final Color background;
  final Color accent;
  final Color foreground;
}
