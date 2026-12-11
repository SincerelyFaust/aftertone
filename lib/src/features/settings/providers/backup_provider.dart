import 'package:aftertone/src/core/providers/core_providers.dart';
import 'package:aftertone/src/features/library/providers/library_repository_provider.dart';
import 'package:aftertone/src/features/search/providers/search_history_repository_provider.dart';
import 'package:aftertone/src/features/settings/services/backup_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final backupServiceProvider = FutureProvider<BackupService>((ref) async {
  final databaseFuture = ref.watch(databaseReadyProvider.future);
  final libraryFuture = ref.watch(libraryRepositoryProvider.future);
  final historyFuture = ref.watch(searchHistoryRepositoryProvider.future);
  return BackupService(
    await databaseFuture,
    await libraryFuture,
    await historyFuture,
  );
});
