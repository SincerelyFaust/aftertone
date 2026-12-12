import 'package:aftertone/src/core/storage/app_database.dart';
import 'package:drift/drift.dart';

abstract interface class SearchHistoryRepository {
  static const maxEntries = 20;

  Stream<List<String>> watchAll();
  Future<List<String>> getAll();
  Future<void> record(String query);
  Future<void> remove(String query);
  Future<void> clear();
  Future<void> restore(List<String> queries, {required bool replace});
}

class LocalSearchHistoryRepository implements SearchHistoryRepository {
  new(this.db);

  final AppDatabase db;

  SimpleSelectStatement<$SearchHistoryEntriesTable, SearchHistoryEntry>
  _ordered() =>
      db.select(db.searchHistoryEntries)
        ..orderBy([(row) => OrderingTerm.desc(row.position)]);

  List<String> _queries(List<SearchHistoryEntry> rows) =>
      rows.map((row) => row.query).toList();

  @override
  Stream<List<String>> watchAll() => _ordered().watch().map(_queries);

  @override
  Future<List<String>> getAll() async => _queries(await _ordered().get());

  @override
  Future<void> record(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return Future<void>.value();
    return db.transaction(() async {
      final first = await (_ordered()..limit(1)).getSingleOrNull();
      if (first?.query == trimmed) return;
      await db
          .into(db.searchHistoryEntries)
          .insertOnConflictUpdate(
            SearchHistoryEntry(
              normalizedQuery: trimmed.toLowerCase(),
              query: trimmed,
              position: (first?.position ?? 0) + 1,
            ),
          );
      final overflow = (await _ordered().get()).skip(
        SearchHistoryRepository.maxEntries,
      );
      final keys = overflow.map((row) => row.normalizedQuery).toList();
      if (keys.isNotEmpty) {
        await (db.delete(
          db.searchHistoryEntries,
        )..where((row) => row.normalizedQuery.isIn(keys))).go();
      }
    });
  }

  @override
  Future<void> remove(String query) async {
    await (db.delete(
      db.searchHistoryEntries,
    )..where((row) => row.normalizedQuery.equals(query.toLowerCase()))).go();
  }

  @override
  Future<void> clear() async {
    await db.delete(db.searchHistoryEntries).go();
  }

  @override
  Future<void> restore(List<String> queries, {required bool replace}) =>
      db.transaction(() async {
        final existing = replace ? <String>[] : await getAll();
        final seen = <String>{};
        final restored = [...existing, ...queries]
            .map((query) => query.trim())
            .where((query) => query.isNotEmpty && seen.add(query.toLowerCase()))
            .take(SearchHistoryRepository.maxEntries)
            .toList();
        await db.delete(db.searchHistoryEntries).go();
        await db.batch((batch) {
          batch.insertAll(db.searchHistoryEntries, [
            for (final (index, query) in restored.indexed)
              SearchHistoryEntry(
                normalizedQuery: query.toLowerCase(),
                query: query,
                position: restored.length - index,
              ),
          ]);
        });
      });
}
