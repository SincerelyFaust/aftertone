import 'dart:convert';
import 'dart:typed_data';

import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/core/storage/app_database.dart';
import 'package:aftertone/src/features/library/repositories/library_repository.dart';
import 'package:aftertone/src/features/search/repositories/search_history_repository.dart';
import 'package:aftertone/src/features/settings/models/backup_data.dart';
import 'package:material_ui/material_ui.dart';

/// Backup encoding and restoration. Only personal data is portable; cache
/// entries, migration markers and skipped update versions are device-local.
class BackupService {
  const new(this._database, this._library, this._history);

  final AppDatabase _database;
  final LibraryRepository _library;
  final SearchHistoryRepository _history;

  static const int maxBytes = 16 * 1024 * 1024;

  Future<BackupData> create({
    required String appVersion,
    required ThemeMode theme,
    required AppLocale language,
  }) => _database.transaction(() async {
    final library = await _library.getAll();
    final history = await _history.getAll();
    return BackupData(
      format: BackupData.formatName,
      schemaVersion: BackupData.currentVersion,
      appVersion: appVersion,
      exportedAt: DateTime.now().toUtc(),
      favourites: library.favourites,
      lines: library.lines,
      recent: library.recent,
      searchHistory: history,
      preferences: BackupPreferences(
        theme: theme.name,
        language: language.underscoreTag,
      ),
    );
  });

  Uint8List encode(BackupData backup) {
    _validate(backup);
    final bytes = Uint8List.fromList(
      utf8.encode(const JsonEncoder.withIndent('  ').convert(backup.toJson())),
    );
    if (bytes.length > maxBytes) {
      throw const FormatException('Backup is too large');
    }
    return bytes;
  }

  BackupData decode(Uint8List bytes) {
    if (bytes.isEmpty || bytes.length > maxBytes) {
      throw const FormatException('Invalid backup size');
    }
    try {
      final json = jsonDecode(utf8.decode(bytes));
      if (json is! Map<String, dynamic> ||
          json['format'] != BackupData.formatName ||
          json['schemaVersion'] is! int ||
          json['schemaVersion'] != BackupData.currentVersion) {
        throw const FormatException('Unsupported backup format');
      }
      // SongMetadata's generated decoder accepts numeric IDs via toInt().
      // Reject fractional or malformed IDs before they can identify a
      // different song during a destructive restore.
      _validateSongIds(json);
      final backup = BackupData.fromJson(json);
      _validate(backup);
      return backup;
    } on Object {
      throw const FormatException('Invalid or unsupported Aftertone backup');
    }
  }

  void _validateSongIds(Map<String, dynamic> json) {
    void checkSong(Object? song) {
      if (song is! Map<String, dynamic> || song['id'] is! int) {
        throw const FormatException('Invalid song ID');
      }
    }

    for (final key in ['favourites', 'recent']) {
      final songs = json[key];
      if (songs is List<Object?>) {
        songs.forEach(checkSong);
      }
    }
    final lines = json['lines'];
    if (lines is List<Object?>) {
      for (final line in lines) {
        if (line is! Map<String, dynamic>) {
          throw const FormatException('Invalid saved lyric excerpt');
        }
        checkSong(line['song']);
      }
    }
  }

  void _validate(BackupData backup) {
    if (backup.format != BackupData.formatName ||
        backup.schemaVersion != BackupData.currentVersion ||
        backup.appVersion.trim().isEmpty ||
        backup.sections.isEmpty) {
      throw const FormatException('Invalid backup metadata');
    }
    final songs = [
      ...?backup.favourites,
      ...?backup.recent,
      ...?backup.lines?.map((line) => line.song),
    ];
    if (songs.any((song) => song.id <= 0) ||
        (backup.lines?.any((line) => line.text.trim().isEmpty) ?? false) ||
        (backup.searchHistory?.any((query) => query.trim().isEmpty) ?? false)) {
      throw const FormatException('Invalid backup entries');
    }
    final preferences = backup.preferences;
    if (preferences != null &&
        (!ThemeMode.values.any((mode) => mode.name == preferences.theme) ||
            !AppLocale.values.any(
              (locale) => locale.underscoreTag == preferences.language,
            ))) {
      throw const FormatException('Invalid backup preferences');
    }
  }

  /// All selected SQLite categories commit together. Preferences live in
  /// SharedPreferences and are applied separately by
  /// their existing controllers.
  Future<void> restoreData(BackupData backup, BackupImportMode mode) {
    _validate(backup);
    final replace = mode == BackupImportMode.replace;
    return _database.transaction(() async {
      if (backup.favourites != null ||
          backup.lines != null ||
          backup.recent != null) {
        await _library.restore(
          favourites: backup.favourites,
          lines: backup.lines,
          recent: backup.recent,
          replace: replace,
        );
      }
      final history = backup.searchHistory;
      if (history != null) {
        await _history.restore(history, replace: replace);
      }
    });
  }
}
