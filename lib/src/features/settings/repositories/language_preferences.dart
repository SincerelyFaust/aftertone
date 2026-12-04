import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/core/storage/preferences_store.dart';

/// Persistent app language; defaults to English when no valid locale is saved.
class LanguagePreferences {
  new _(this._storage, this._locale);

  static const key = 'app_language';

  final PreferencesStore _storage;
  AppLocale _locale;
  Future<void> _pendingSave = Future<void>.value();

  AppLocale get locale => _locale;

  /// Load before runApp to avoid flashing the wrong language on startup.
  static Future<LanguagePreferences> load(PreferencesStore storage) async {
    final saved = await storage.getString(key);
    final locale = AppLocale.values
        .where((locale) => locale.underscoreTag == saved)
        .firstOrNull;
    return LanguagePreferences._(storage, locale ?? AppLocale.enGb);
  }

  /// Serialize disk writes so quick consecutive selections persist in order.
  Future<void> save(AppLocale locale) {
    final nextSave = _pendingSave
        .catchError((Object _) {})
        .then((_) => _storage.setString(key, locale.underscoreTag));
    _pendingSave = nextSave;
    return nextSave.then((_) {
      _locale = locale;
    });
  }
}
