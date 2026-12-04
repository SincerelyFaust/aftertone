import 'package:aftertone/src/theme/brand_colors.dart';
import 'package:material_ui/material_ui.dart';

abstract final class AftertoneColorSchemes {
  static final ColorScheme light =
      ColorScheme.fromSeed(seedColor: const Color(0xFF567B16)).copyWith(
        primary: const Color(0xFF456410),
        onPrimary: Colors.white,
        primaryContainer: const Color(0xFFE4F6C5),
        onPrimaryContainer: const Color(0xFF253709),
        primaryFixed: BrandColors.ink,
        onPrimaryFixed: BrandColors.lime,
        surface: const Color(0xFFF8F9F4),
        onSurface: BrandColors.ink,
        surfaceContainerLowest: Colors.white,
        surfaceContainer: const Color(0xFFEDF0E8),
      );
  static final ColorScheme dark =
      ColorScheme.fromSeed(
        seedColor: BrandColors.lime,
        brightness: Brightness.dark,
      ).copyWith(
        primary: BrandColors.lime,
        onPrimary: BrandColors.ink,
        primaryContainer: const Color(0xFF29351B),
        onPrimaryContainer: const Color(0xFFE1F8B8),
        primaryFixed: BrandColors.ink,
        onPrimaryFixed: BrandColors.lime,
        surface: BrandColors.ink,
        onSurface: const Color(0xFFF3F4EF),
        surfaceContainerLowest: const Color(0xFF191B1A),
        surfaceContainerLow: const Color(0xFF1E211E),
        surfaceContainer: const Color(0xFF252824),
        surfaceContainerHighest: const Color(0xFF33382E),
      );
}
