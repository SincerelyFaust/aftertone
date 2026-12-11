import 'dart:convert';

import 'package:aftertone/src/core/storage/app_database.dart';
import 'package:aftertone/src/features/lyrics/models/song.dart';
import 'package:aftertone/src/features/lyrics/models/song_summary.dart';
import 'package:drift/drift.dart';

typedef CachedValue<T> = ({T value, DateTime fetchedAt});

abstract interface class LyricsCacheRepository {
  Future<CachedValue<Song>?> getSong(int id);
  Future<void> putSong(Song song);
  Future<void> removeSong(int id);
  Future<CachedValue<List<SongSummary>>?> getSearch(String query);
  Future<void> putSearch(String query, List<SongSummary> results);
  Future<void> clear();
}

class LocalLyricsCacheRepository implements LyricsCacheRepository {
  new(this.db);

  final AppDatabase db;
  static const maxUnfavouritedSongs = 100;
  static const maxSearches = 50;

  @override
  Future<CachedValue<Song>?> getSong(int id) => db.transaction(() async {
    final row = await (db.select(
      db.cachedSongs,
    )..where((row) => row.id.equals(id))).getSingleOrNull();
    if (row == null) return null;
    await (db.update(db.cachedSongs)..where((row) => row.id.equals(id))).write(
      CachedSongsCompanion(
        accessedAt: Value(DateTime.now().microsecondsSinceEpoch),
      ),
    );
    return (
      value: Song(
        id: row.id,
        trackName: row.trackName,
        artistName: row.artistName,
        albumName: row.albumName,
        duration: row.duration,
        instrumental: row.instrumental,
        plainLyrics: row.plainLyrics,
        syncedLyrics: row.syncedLyrics,
      ),
      fetchedAt: row.fetchedAt,
    );
  });

  @override
  Future<void> putSong(Song song) => db.transaction(() async {
    final now = DateTime.now();
    await db
        .into(db.cachedSongs)
        .insertOnConflictUpdate(
          CachedSong(
            id: song.id,
            trackName: song.trackName,
            artistName: song.artistName,
            albumName: song.albumName,
            duration: song.duration,
            instrumental: song.instrumental,
            plainLyrics: song.plainLyrics,
            syncedLyrics: song.syncedLyrics,
            fetchedAt: now,
            accessedAt: now.microsecondsSinceEpoch,
          ),
        );

    // Keep favourite songs available offline; only other songs count towards
    // the automatic eviction limit. The cache has no foreign keys to them.
    final favourites = db.selectOnly(db.favouriteSongs)
      ..addColumns([db.favouriteSongs.songId]);
    final candidates = db.selectOnly(db.cachedSongs)
      ..addColumns([db.cachedSongs.id])
      ..where(db.cachedSongs.id.isNotInQuery(favourites))
      ..orderBy([
        OrderingTerm.desc(db.cachedSongs.accessedAt),
        OrderingTerm.desc(db.cachedSongs.id),
      ]);
    final overflow = (await candidates.get())
        .skip(maxUnfavouritedSongs)
        .map((row) => row.read(db.cachedSongs.id)!)
        .toList();
    if (overflow.isNotEmpty) {
      await (db.delete(
        db.cachedSongs,
      )..where((row) => row.id.isIn(overflow))).go();
    }
  });

  @override
  Future<void> removeSong(int id) async {
    await (db.delete(db.cachedSongs)..where((row) => row.id.equals(id))).go();
  }

  @override
  Future<CachedValue<List<SongSummary>>?> getSearch(String query) =>
      db.transaction(() async {
        final row = await (db.select(
          db.cachedSearches,
        )..where((row) => row.normalizedQuery.equals(query))).getSingleOrNull();
        if (row == null) return null;

        // Preserve the API's result order and all fields using the existing
        // generated serializers, without duplicating remote response models.
        final results = (jsonDecode(row.results) as List<dynamic>)
            .map((item) => SongSummary.fromJson(item as Map<String, dynamic>))
            .toList();
        await (db.update(
          db.cachedSearches,
        )..where((row) => row.normalizedQuery.equals(query))).write(
          CachedSearchesCompanion(
            accessedAt: Value(DateTime.now().microsecondsSinceEpoch),
          ),
        );
        return (value: results, fetchedAt: row.fetchedAt);
      });

  @override
  Future<void> putSearch(String query, List<SongSummary> results) =>
      db.transaction(() async {
        final now = DateTime.now();
        await db
            .into(db.cachedSearches)
            .insertOnConflictUpdate(
              CachedSearch(
                normalizedQuery: query,
                results: jsonEncode(
                  results.map((song) => song.toJson()).toList(),
                ),
                fetchedAt: now,
                accessedAt: now.microsecondsSinceEpoch,
              ),
            );
        final candidates = db.selectOnly(db.cachedSearches)
          ..addColumns([db.cachedSearches.normalizedQuery])
          ..orderBy([
            OrderingTerm.desc(db.cachedSearches.accessedAt),
            OrderingTerm.asc(db.cachedSearches.normalizedQuery),
          ]);
        final overflow = (await candidates.get())
            .skip(maxSearches)
            .map((row) => row.read(db.cachedSearches.normalizedQuery)!)
            .toList();
        if (overflow.isNotEmpty) {
          await (db.delete(
            db.cachedSearches,
          )..where((row) => row.normalizedQuery.isIn(overflow))).go();
        }
      });

  @override
  Future<void> clear() => db.transaction(() async {
    await db.delete(db.cachedSongs).go();
    await db.delete(db.cachedSearches).go();
  });
}
