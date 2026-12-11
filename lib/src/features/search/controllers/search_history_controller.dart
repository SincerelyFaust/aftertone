import 'package:aftertone/src/features/search/providers/search_history_repository_provider.dart';
import 'package:aftertone/src/features/search/repositories/search_history_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SearchHistoryController extends StreamNotifier<List<String>> {
  @override
  Stream<List<String>> build() async* {
    final repository = await ref.watch(searchHistoryRepositoryProvider.future);
    yield* repository.watchAll();
  }

  Future<void> _update(
    Future<void> Function(SearchHistoryRepository) update,
  ) async {
    final repository = await ref.read(searchHistoryRepositoryProvider.future);
    await update(repository);
  }

  Future<void> record(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return Future<void>.value();
    return _update((repository) => repository.record(trimmed));
  }

  Future<void> remove(String query) =>
      _update((repository) => repository.remove(query));

  Future<void> clear() => _update((repository) => repository.clear());
}
