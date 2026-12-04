import 'package:aftertone/src/features/search/providers/search_history_repository_provider.dart';
import 'package:aftertone/src/features/search/repositories/search_history_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SearchHistoryController extends AsyncNotifier<List<String>> {
  Future<void> _pendingSave = Future<void>.value();

  @override
  Future<List<String>> build() =>
      ref.watch(searchHistoryRepositoryProvider).load();

  Future<void> _update(List<String> Function(List<String>) update) {
    final next = _pendingSave.catchError((Object _) {}).then((_) async {
      final current = await future;
      final value = update(current);
      if (identical(current, value)) return;
      await ref.read(searchHistoryRepositoryProvider).save(value);
      state = AsyncData(value);
    });
    _pendingSave = next;
    return next;
  }

  Future<void> record(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return Future<void>.value();
    final normalized = trimmed.toLowerCase();

    return _update(
      (queries) => queries.isNotEmpty && queries.first == trimmed
          ? queries
          : [
              trimmed,
              ...queries.where((item) => item.toLowerCase() != normalized),
            ].take(SearchHistoryRepository.maxEntries).toList(),
    );
  }

  Future<void> remove(String query) => _update(
    (queries) => queries
        .where((item) => item.toLowerCase() != query.toLowerCase())
        .toList(),
  );

  Future<void> clear() => _update((_) => []);
}
