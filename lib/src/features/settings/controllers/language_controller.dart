import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/settings/providers/settings_preferences_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Immediate language switching; the selected locale is stored asynchronously.
class LanguageController extends Notifier<AppLocale> {
  @override
  AppLocale build() => ref.watch(languagePreferencesProvider).locale;

  Future<void> setLocale(AppLocale locale) async {
    if (state == locale) return;
    state = locale;
    LocaleSettings.setLocaleSync(locale);
    try {
      await ref.read(languagePreferencesProvider).save(locale);
    } on Object {
      if (state == locale) {
        state = ref.read(languagePreferencesProvider).locale;
        LocaleSettings.setLocaleSync(state);
      }
      rethrow;
    }
  }
}
