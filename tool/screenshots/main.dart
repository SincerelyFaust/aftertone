import 'package:aftertone/src/app.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/core/providers/core_providers.dart';
import 'package:aftertone/src/core/providers/package_info_provider.dart';
import 'package:aftertone/src/core/storage/app_database.dart';
import 'package:aftertone/src/core/updates/providers/update_providers.dart';
import 'package:aftertone/src/features/library/repositories/library_repository.dart';
import 'package:aftertone/src/features/lyrics/providers/lyrics_providers.dart';
import 'package:aftertone/src/features/search/repositories/search_history_repository.dart';
import 'package:aftertone/src/features/settings/providers/settings_preferences_providers.dart';
import 'package:aftertone/src/features/settings/repositories/language_preferences.dart';
import 'package:aftertone/src/features/settings/repositories/theme_preferences.dart';
import 'package:aftertone/src/features/settings/services/backup_service.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'fixtures.dart';

/// Separate debug entry point for promotional screenshots, never shipped.
Future<void> main() async {
  if (!kDebugMode) {
    throw StateError('The screenshot entry point requires a debug build.');
  }
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString('assets/fonts/Inter/OFL.txt');
    yield LicenseEntryWithLineBreaks(['Inter'], license);
  });
  const theme = String.fromEnvironment(
    'AFTERTONE_SCREENSHOT_THEME',
    defaultValue: 'dark',
  );
  const language = String.fromEnvironment(
    'AFTERTONE_SCREENSHOT_LANGUAGE',
    defaultValue: 'en_GB',
  );
  final packageInfo = await PackageInfo.fromPlatform();
  final preferencesStore = ScreenshotPreferencesStore({
    ThemePreferences.key: theme,
    LanguagePreferences.key: language,
  });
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

  final data = await ScreenshotData.load();
  final database = AppDatabase.withExecutor(NativeDatabase.memory());
  await seedDemoData(database, data);
  final backupService = BackupService(
    database,
    LocalLibraryRepository(database),
    LocalSearchHistoryRepository(database),
  );
  final backup = await backupService.create(
    appVersion: packageInfo.version,
    theme: themePreferences.mode,
    language: languagePreferences.locale,
  );
  final backupBytes = backupService.encode(
    backup.copyWith(exportedAt: DateTime(2026, 12, 7, 9, 41).toUtc()),
  );
  runApp(
    ProviderScope(
      overrides: [
        packageInfoProvider.overrideWithValue(packageInfo),
        preferencesStoreProvider.overrideWithValue(preferencesStore),
        themePreferencesProvider.overrideWithValue(themePreferences),
        languagePreferencesProvider.overrideWithValue(languagePreferences),
        databaseProvider.overrideWith((ref) {
          ref.onDispose(database.close);
          return database;
        }),
        // Bypass legacy migration; there is no real user data in this DB.
        databaseReadyProvider.overrideWith(
          (ref) => ref.watch(databaseProvider),
        ),
        lyricsServiceProvider.overrideWithValue(
          ScreenshotLyricsService(data),
        ),
        updateServiceProvider.overrideWithValue(
          const ScreenshotUpdateService(),
        ),
        fileServiceProvider.overrideWithValue(
          ScreenshotFileService(backupBytes),
        ),
      ],
      child: TranslationProvider(child: const AftertoneApp()),
    ),
  );
}
