import 'package:material_ui/material_ui.dart';

/// App-wide type scale. Prefer Theme.of(context).textTheme at call sites.
abstract final class AppTextStyles {
  static TextTheme fromScheme(ColorScheme scheme) {
    final foreground = scheme.onSurface;
    final supporting = scheme.onSurfaceVariant;
    return TextTheme(
      displaySmall: TextStyle(
        color: foreground,
        fontSize: 32,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.9,
      ),
      headlineMedium: TextStyle(
        color: foreground,
        fontSize: 28,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.7,
      ),
      headlineSmall: TextStyle(
        color: foreground,
        fontSize: 24,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
      ),
      titleLarge: TextStyle(
        color: foreground,
        fontSize: 19,
        fontWeight: FontWeight.w800,
      ),
      titleMedium: TextStyle(
        color: foreground,
        fontSize: 16,
        fontWeight: FontWeight.w700,
      ),
      titleSmall: TextStyle(
        color: foreground,
        fontSize: 14,
        fontWeight: FontWeight.w800,
      ),
      bodyLarge: TextStyle(color: foreground, fontSize: 16, height: 1.45),
      bodyMedium: TextStyle(color: foreground, fontSize: 14, height: 1.4),
      bodySmall: TextStyle(color: supporting, fontSize: 12, height: 1.4),
      labelLarge: TextStyle(
        color: foreground,
        fontSize: 14,
        fontWeight: FontWeight.w700,
      ),
      labelMedium: TextStyle(
        color: supporting,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      labelSmall: TextStyle(
        color: supporting,
        fontSize: 11,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
