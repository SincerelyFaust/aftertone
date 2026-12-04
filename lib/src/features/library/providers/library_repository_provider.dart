import 'package:aftertone/src/core/providers/core_providers.dart';
import 'package:aftertone/src/features/library/repositories/library_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final libraryRepositoryProvider = Provider<LibraryRepository>(
  (ref) => LibraryRepository(ref.watch(preferencesStoreProvider)),
);
