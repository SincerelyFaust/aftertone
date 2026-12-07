import 'package:aftertone/src/core/localization/generated/strings.g.dart';

extension AftertoneAppLocaleExtensions on AppLocale {
  /// The locale's name in its own language.
  String get displayName => translations.settings.language.name;

  /// Builds a flag from the region's two-letter country code.
  String get flagEmoji {
    final code = countryCode?.toUpperCase();
    if (code == null || !RegExp(r'^[A-Z]{2}$').hasMatch(code)) {
      return '🌐';
    }

    return String.fromCharCodes(code.codeUnits.map((unit) => unit + 0x1F1A5));
  }
}
