import 'package:aftertone/src/core/storage/preferences_store.dart';

/// Stores the skipped release and update-check scheduling timestamps.
class UpdatePreferences {
  const new(this._storage);

  static const key = 'updates_skipped_version';
  static const _lastSuccessKey = 'updates_last_successful_check';
  static const _retryAfterKey = 'updates_retry_after';

  final PreferencesStore _storage;

  Future<String?> getSkippedVersion() => _storage.getString(key);

  Future<void> skip(String version) => _storage.setString(key, version);

  Future<DateTime?> getLastSuccessfulCheck() => _getTime(_lastSuccessKey);

  Future<DateTime?> getRetryAfter() => _getTime(_retryAfterKey);

  Future<void> setLastSuccessfulCheck(DateTime time) =>
      _storage.setString(_lastSuccessKey, time.toUtc().toIso8601String());

  Future<void> setRetryAfter(DateTime time) =>
      _storage.setString(_retryAfterKey, time.toUtc().toIso8601String());

  Future<DateTime?> _getTime(String key) async {
    final value = await _storage.getString(key);
    return value == null ? null : DateTime.tryParse(value);
  }
}
