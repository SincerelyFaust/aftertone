import 'package:aftertone/src/core/storage/preferences_store.dart';
import 'package:material_ui/material_ui.dart';

/// A persistent app-wide preference; defaults to the system theme.
class ThemePreferences {
  new _(this._storage, this._mode);

  static const key = 'appearance_theme_mode';

  final PreferencesStore _storage;
  ThemeMode _mode;
  Future<void> _pendingSave = Future<void>.value();

  ThemeMode get mode => _mode;

  /// Load before runApp to avoid flashing the wrong theme on startup.
  static Future<ThemePreferences> load(PreferencesStore storage) async {
    final saved = await storage.getString(key);
    final mode = ThemeMode.values
        .where((mode) => mode.name == saved)
        .firstOrNull;
    return ThemePreferences._(storage, mode ?? ThemeMode.system);
  }

  /// Serialize disk writes so quick consecutive selections persist in order.
  Future<void> save(ThemeMode mode) {
    final nextSave = _pendingSave
        .catchError((Object _) {})
        .then((_) => _storage.setString(key, mode.name));
    _pendingSave = nextSave;
    return nextSave.then((_) {
      _mode = mode;
    });
  }
}
