import 'package:aftertone/src/core/storage/app_database.dart';
import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:aftertone/src/features/lyrics/extensions/song_storage_extensions.dart';
import 'package:aftertone/src/features/lyrics/models/song_metadata.dart';
import 'package:drift/drift.dart';

abstract interface class LibraryRepository {
  Stream<LibraryData> watchAll();
  Future<LibraryData> getAll();
  Future<void> view(SongMetadata song);
  Future<void> toggleFavourite(SongMetadata song);
  Future<void> removeRecent(int id);
  Future<void> removeFavourite(int id);
  Future<void> saveLines(SavedLines lines);
  Future<void> removeLines(SavedLines lines);
}

class LocalLibraryRepository implements LibraryRepository {
  new(this.db);

  final AppDatabase db;
  static const maxRecent = 20;

  // One reactive query observes all four tables and emits a consistent library
  // snapshot after a transaction, including changes made outside this feature.
  JoinedSelectStatement<HasResultSet, dynamic> _query() =>
      db.select(db.songs).join([
        leftOuterJoin(
          db.favouriteSongs,
          db.favouriteSongs.songId.equalsExp(db.songs.id),
        ),
        leftOuterJoin(
          db.recentSongs,
          db.recentSongs.songId.equalsExp(db.songs.id),
        ),
        leftOuterJoin(
          db.savedLyricExcerpts,
          db.savedLyricExcerpts.songId.equalsExp(db.songs.id),
        ),
      ]);

  @override
  Stream<LibraryData> watchAll() => _query().watch().map(_mapRows);

  @override
  Future<LibraryData> getAll() async => _mapRows(await _query().get());

  LibraryData _mapRows(List<TypedResult> rows) {
    final favourites = <int, (int, SongMetadata)>{};
    final recent = <int, (int, SongMetadata)>{};
    final lines = <int, (int, SavedLines)>{};
    for (final row in rows) {
      final song = row.readTable(db.songs).metadata;
      final favourite = row.readTableOrNull(db.favouriteSongs);
      final viewed = row.readTableOrNull(db.recentSongs);
      final excerpt = row.readTableOrNull(db.savedLyricExcerpts);
      if (favourite != null) {
        favourites[song.id] = (favourite.position, song);
      }
      if (viewed != null) {
        recent[song.id] = (viewed.position, song);
      }
      if (excerpt != null) {
        lines[excerpt.id] = (
          excerpt.position,
          SavedLines(song: song, text: excerpt.lyrics),
        );
      }
    }
    return LibraryData(
      favourites: _orderedValues(favourites),
      recent: _orderedValues(recent),
      lines: _orderedValues(lines),
    );
  }

  List<T> _orderedValues<T>(Map<int, (int, T)> entries) {
    final sorted = entries.values.toList()
      ..sort((a, b) => b.$1.compareTo(a.$1));
    return sorted.map((entry) => entry.$2).toList();
  }

  SimpleSelectStatement<$FavouriteSongsTable, FavouriteSong> _favourites() =>
      db.select(db.favouriteSongs)
        ..orderBy([(row) => OrderingTerm.desc(row.position)]);

  SimpleSelectStatement<$RecentSongsTable, RecentSong> _recent() =>
      db.select(db.recentSongs)
        ..orderBy([(row) => OrderingTerm.desc(row.position)]);

  SimpleSelectStatement<$SavedLyricExcerptsTable, SavedLyricExcerpt> _lines() =>
      db.select(db.savedLyricExcerpts)
        ..orderBy([(row) => OrderingTerm.desc(row.position)]);

  Future<void> _rememberSong(SongMetadata song) async {
    final existing = await (db.select(
      db.songs,
    )..where((row) => row.id.equals(song.id))).getSingleOrNull();
    final metadata = existing == null
        ? song
        : song.copyWith(
            trackName: song.trackName.isEmpty
                ? existing.trackName
                : song.trackName,
            artistName: song.artistName.isEmpty
                ? existing.artistName
                : song.artistName,
            albumName: song.albumName.isEmpty
                ? existing.albumName
                : song.albumName,
          );
    await db.into(db.songs).insertOnConflictUpdate(metadata.stored);
  }

  Future<void> _removeUnusedSongs() async {
    final favourites = db.selectOnly(db.favouriteSongs)
      ..addColumns([db.favouriteSongs.songId]);
    final recent = db.selectOnly(db.recentSongs)
      ..addColumns([db.recentSongs.songId]);
    final lines = db.selectOnly(db.savedLyricExcerpts)
      ..addColumns([db.savedLyricExcerpts.songId]);
    await (db.delete(db.songs)..where(
          (song) =>
              song.id.isNotInQuery(favourites) &
              song.id.isNotInQuery(recent) &
              song.id.isNotInQuery(lines),
        ))
        .go();
  }

  @override
  Future<void> view(SongMetadata song) => db.transaction(() async {
    await _rememberSong(song);
    final first = await (_recent()..limit(1)).getSingleOrNull();
    await db
        .into(db.recentSongs)
        .insertOnConflictUpdate(
          RecentSong(songId: song.id, position: (first?.position ?? 0) + 1),
        );
    final overflow = (await _recent().get()).skip(maxRecent);
    final ids = overflow.map((row) => row.songId).toList();
    if (ids.isNotEmpty) {
      await (db.delete(
        db.recentSongs,
      )..where((row) => row.songId.isIn(ids))).go();
      await _removeUnusedSongs();
    }
  });

  @override
  Future<void> toggleFavourite(SongMetadata song) => db.transaction(() async {
    final existing = await (db.select(
      db.favouriteSongs,
    )..where((row) => row.songId.equals(song.id))).getSingleOrNull();
    if (existing != null) {
      await (db.delete(
        db.favouriteSongs,
      )..where((row) => row.songId.equals(song.id))).go();
      await _removeUnusedSongs();
      return;
    }
    await _rememberSong(song);
    final first = await (_favourites()..limit(1)).getSingleOrNull();
    await db
        .into(db.favouriteSongs)
        .insert(
          FavouriteSong(songId: song.id, position: (first?.position ?? 0) + 1),
        );
  });

  @override
  Future<void> removeRecent(int id) => db.transaction(() async {
    await (db.delete(
      db.recentSongs,
    )..where((row) => row.songId.equals(id))).go();
    await _removeUnusedSongs();
  });

  @override
  Future<void> removeFavourite(int id) => db.transaction(() async {
    await (db.delete(
      db.favouriteSongs,
    )..where((row) => row.songId.equals(id))).go();
    await _removeUnusedSongs();
  });

  @override
  Future<void> saveLines(SavedLines lines) => db.transaction(() async {
    await _rememberSong(lines.song);
    final first = await (_lines()..limit(1)).getSingleOrNull();
    final position = (first?.position ?? 0) + 1;
    final updated =
        await (db.update(db.savedLyricExcerpts)..where(
              (row) =>
                  row.songId.equals(lines.song.id) &
                  row.lyrics.equals(lines.text),
            ))
            .write(SavedLyricExcerptsCompanion(position: Value(position)));
    if (updated == 0) {
      await db
          .into(db.savedLyricExcerpts)
          .insert(
            SavedLyricExcerptsCompanion.insert(
              songId: lines.song.id,
              lyrics: lines.text,
              position: position,
            ),
          );
    }
  });

  @override
  Future<void> removeLines(SavedLines lines) => db.transaction(() async {
    await (db.delete(db.savedLyricExcerpts)..where(
          (row) =>
              row.songId.equals(lines.song.id) & row.lyrics.equals(lines.text),
        ))
        .go();
    await _removeUnusedSongs();
  });
}
