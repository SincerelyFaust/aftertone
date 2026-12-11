import 'package:aftertone/src/core/storage/preferences_store.dart';

/// Stores only the explicitly skipped release, not the result of a check.
class UpdatePreferences {
  const new(this._storage);

  static const key = 'updates_skipped_version';

  final PreferencesStore _storage;

  Future<String?> getSkippedVersion() => _storage.getString(key);

  Future<void> skip(String version) => _storage.setString(key, version);
}
