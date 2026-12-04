import 'package:aftertone/src/core/storage/preferences_store.dart';

class SearchHistoryRepository {
  const new(this._storage);

  static const _key = 'aftertone_search_history_v1';
  static const maxEntries = 20;

  final PreferencesStore _storage;

  Future<List<String>> load() async {
    final saved = await _storage.getStringList(_key) ?? [];
    final seen = <String>{};
    return saved
        .map((query) => query.trim())
        .where((query) => query.isNotEmpty && seen.add(query.toLowerCase()))
        .take(maxEntries)
        .toList();
  }

  Future<void> save(List<String> queries) =>
      _storage.setStringList(_key, queries);
}
