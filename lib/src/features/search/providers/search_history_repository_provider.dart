import 'package:aftertone/src/core/providers/core_providers.dart';
import 'package:aftertone/src/features/search/repositories/search_history_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchHistoryRepositoryProvider = FutureProvider<SearchHistoryRepository>(
  (ref) async {
    final database = await ref.watch(databaseReadyProvider.future);
    return LocalSearchHistoryRepository(database);
  },
);
