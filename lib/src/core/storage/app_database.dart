import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'generated/app_database.g.dart';

@DataClassName('StoredSong')
class Songs extends Table {
  IntColumn get id => integer()();
  TextColumn get trackName => text()();
  TextColumn get artistName => text()();
  TextColumn get albumName => text()();

  @override
  Set<Column> get primaryKey => {id};
}

// Positions preserve the existing newest-first ordering without inventing
// creation dates for data saved before the database was introduced.
@DataClassName('FavouriteSong')
class FavouriteSongs extends Table {
  IntColumn get songId => integer().references(Songs, #id)();
  IntColumn get position => integer()();

  @override
  Set<Column> get primaryKey => {songId};
}

@DataClassName('RecentSong')
class RecentSongs extends Table {
  IntColumn get songId => integer().references(Songs, #id)();
  IntColumn get position => integer()();

  @override
  Set<Column> get primaryKey => {songId};
}

@DataClassName('SavedLyricExcerpt')
class SavedLyricExcerpts extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get songId => integer().references(Songs, #id)();
  TextColumn get lyrics => text()();
  IntColumn get position => integer()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {songId, lyrics},
  ];
}

@DataClassName('SearchHistoryEntry')
class SearchHistoryEntries extends Table {
  TextColumn get normalizedQuery => text()();
  TextColumn get query => text()();
  IntColumn get position => integer()();

  @override
  Set<Column> get primaryKey => {normalizedQuery};
}

@DataClassName('StorageMigration')
class StorageMigrations extends Table {
  TextColumn get key => text()();

  @override
  Set<Column> get primaryKey => {key};
}

// Remote content is disposable and deliberately independent of library rows.
@DataClassName('CachedSong')
class CachedSongs extends Table {
  IntColumn get id => integer()();
  TextColumn get trackName => text()();
  TextColumn get artistName => text()();
  TextColumn get albumName => text()();
  RealColumn get duration => real()();
  BoolColumn get instrumental => boolean()();
  TextColumn get plainLyrics => text().nullable()();
  TextColumn get syncedLyrics => text().nullable()();
  DateTimeColumn get fetchedAt => dateTime()();
  IntColumn get accessedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CachedSearch')
class CachedSearches extends Table {
  TextColumn get normalizedQuery => text()();
  TextColumn get results => text()();
  DateTimeColumn get fetchedAt => dateTime()();
  IntColumn get accessedAt => integer()();

  @override
  Set<Column> get primaryKey => {normalizedQuery};
}

@DriftDatabase(
  tables: [
    Songs,
    FavouriteSongs,
    RecentSongs,
    SavedLyricExcerpts,
    SearchHistoryEntries,
    StorageMigrations,
    CachedSongs,
    CachedSearches,
  ],
)
class AppDatabase extends _$AppDatabase {
  new() : super(driftDatabase(name: 'aftertone'));

  /// Allows development tooling to use an isolated database.
  new withExecutor(super.e);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => migrator.createAll(),
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await transaction(() async {
          await migrator.createTable(cachedSongs);
          await migrator.createTable(cachedSearches);
        });
      }
    },
    beforeOpen: (_) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
