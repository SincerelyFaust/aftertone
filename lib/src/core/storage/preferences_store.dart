import 'package:shared_preferences/shared_preferences.dart';

/// Low-level key-value storage. Features own their keys and default values.
class PreferencesStore {
  new({SharedPreferencesAsync? preferences})
    : _preferences = preferences ?? SharedPreferencesAsync();

  final SharedPreferencesAsync _preferences;

  Future<bool?> getBool(String key) => _preferences.getBool(key);

  Future<String?> getString(String key) => _preferences.getString(key);

  Future<List<String>?> getStringList(String key) =>
      _preferences.getStringList(key);

  Future<void> remove(String key) => _preferences.remove(key);

  Future<void> setBool(String key, bool value) =>
      _preferences.setBool(key, value);

  Future<void> setString(String key, String value) =>
      _preferences.setString(key, value);

  Future<void> setStringList(String key, List<String> value) =>
      _preferences.setStringList(key, value);
}
