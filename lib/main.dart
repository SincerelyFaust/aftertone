import 'package:aftertone/src/app.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/core/providers/core_providers.dart';
import 'package:aftertone/src/core/providers/package_info_provider.dart';
import 'package:aftertone/src/core/storage/preferences_store.dart';
import 'package:aftertone/src/features/settings/providers/settings_preferences_providers.dart';
import 'package:aftertone/src/features/settings/repositories/language_preferences.dart';
import 'package:aftertone/src/features/settings/repositories/theme_preferences.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString('assets/fonts/Inter/OFL.txt');
    yield LicenseEntryWithLineBreaks(['Inter'], license);
  });
  final packageInfo = await PackageInfo.fromPlatform();
  final preferencesStore = PreferencesStore();
  final themePreferences = await ThemePreferences.load(preferencesStore);
  final languagePreferences = await LanguagePreferences.load(preferencesStore);
  for (final locale in AppLocale.values) {
    LocaleSettings.setPluralResolverSync(
      locale: locale,
      cardinalResolver: (count, {zero, one, two, few, many, other}) =>
          Intl.plural(
            count,
            locale: locale.underscoreTag,
            zero: zero,
            one: one,
            two: two,
            few: few,
            many: many,
            other: other!,
          ),
    );
  }
  LocaleSettings.setLocaleSync(languagePreferences.locale);
  runApp(
    ProviderScope(
      overrides: [
        packageInfoProvider.overrideWithValue(packageInfo),
        preferencesStoreProvider.overrideWithValue(preferencesStore),
        themePreferencesProvider.overrideWithValue(themePreferences),
        languagePreferencesProvider.overrideWithValue(languagePreferences),
      ],
      child: TranslationProvider(child: const AftertoneApp()),
    ),
  );
}
