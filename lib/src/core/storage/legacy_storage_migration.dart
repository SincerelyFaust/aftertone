import 'dart:convert';

import 'package:aftertone/src/core/storage/app_database.dart';
import 'package:aftertone/src/core/storage/preferences_store.dart';
import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:aftertone/src/features/lyrics/extensions/song_storage_extensions.dart';
import 'package:aftertone/src/features/lyrics/models/song_metadata.dart';
import 'package:aftertone/src/features/search/repositories/search_history_repository.dart';

/// Moves the released app's library and history into SQLite exactly once.
class LegacyStorageMigration {
  const new(this._database, this._preferences);

  final AppDatabase _database;
  final PreferencesStore _preferences;

  static const _migrationKey = 'shared_preferences_v1';
  static const _libraryKey = 'aftertone_library_v2';
  static const _historyKey = 'aftertone_search_history_v1';

  Future<void> run() async {
    await _database.transaction(() async {
      final completed = await (_database.select(
        _database.storageMigrations,
      )..where((row) => row.key.equals(_migrationKey))).getSingleOrNull();
      if (completed != null) return;

      final raw = await _preferences.getString(_libraryKey);
      final library = raw == null
          ? const LibraryData()
          : LibraryData.fromJson(jsonDecode(raw) as Map<String, dynamic>);
      final queries = await _preferences.getStringList(_historyKey) ?? [];
      await _importLibrary(library);
      await _importHistory(queries);
      await _database
          .into(_database.storageMigrations)
          .insert(const StorageMigration(key: _migrationKey));
    });

    // Only remove the old keys after the transaction commits. The marker also
    // prevents resurrecting deleted data if cleanup fails or the app is killed.
    for (final key in [_libraryKey, _historyKey]) {
      try {
        await _preferences.remove(key);
      } on Object {
        // Retry cleanup on the next launch; SQLite is already authoritative.
      }
    }
  }

  Future<void> _importLibrary(LibraryData library) async {
    final songs = <int, SongMetadata>{};
    // Recent metadata takes precedence; older copies can fill missing fields.
    for (final song in [
      ...library.recent,
      ...library.favourites,
      ...library.lines.map((line) => line.song),
    ]) {
      final existing = songs[song.id];
      songs[song.id] = existing == null
          ? song
          : existing.copyWith(
              trackName: existing.trackName.isEmpty
                  ? song.trackName
                  : existing.trackName,
              artistName: existing.artistName.isEmpty
                  ? song.artistName
                  : existing.artistName,
              albumName: existing.albumName.isEmpty
                  ? song.albumName
                  : existing.albumName,
            );
    }

    final favourites = <int>{};
    final recent = <int>{};
    final excerpts = <(int, String)>{};
    await _database.batch((batch) {
      batch
        ..insertAll(_database.songs, songs.values.map((song) => song.stored))
        ..insertAll(_database.favouriteSongs, [
          for (final (index, song) in library.favourites.indexed)
            if (favourites.add(song.id))
              FavouriteSong(
                songId: song.id,
                position: library.favourites.length - index,
              ),
        ])
        ..insertAll(_database.recentSongs, [
          for (final (index, song) in library.recent.indexed)
            if (recent.add(song.id))
              RecentSong(
                songId: song.id,
                position: library.recent.length - index,
              ),
        ])
        ..insertAll(_database.savedLyricExcerpts, [
          for (final (index, line) in library.lines.indexed)
            if (excerpts.add((line.song.id, line.text)))
              SavedLyricExcerptsCompanion.insert(
                songId: line.song.id,
                lyrics: line.text,
                position: library.lines.length - index,
              ),
        ]);
    });
  }

  Future<void> _importHistory(List<String> queries) async {
    final seen = <String>{};
    final normalized = queries
        .map((query) => query.trim())
        .where((query) => query.isNotEmpty && seen.add(query.toLowerCase()))
        .take(SearchHistoryRepository.maxEntries)
        .toList();
    await _database.batch((batch) {
      batch.insertAll(_database.searchHistoryEntries, [
        for (final (index, query) in normalized.indexed)
          SearchHistoryEntry(
            normalizedQuery: query.toLowerCase(),
            query: query,
            position: normalized.length - index,
          ),
      ]);
    });
  }
}
