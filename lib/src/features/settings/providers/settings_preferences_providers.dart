import 'package:aftertone/src/features/settings/repositories/language_preferences.dart';
import 'package:aftertone/src/features/settings/repositories/theme_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final themePreferencesProvider = Provider<ThemePreferences>(
  (ref) => throw StateError('ThemePreferences must be loaded before runApp.'),
);

final languagePreferencesProvider = Provider<LanguagePreferences>(
  (ref) =>
      throw StateError('LanguagePreferences must be loaded before runApp.'),
);
