import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:aftertone/src/features/library/providers/library_repository_provider.dart';
import 'package:aftertone/src/features/library/repositories/library_repository.dart';
import 'package:aftertone/src/features/lyrics/models/song.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LibraryController extends StreamNotifier<LibraryData> {
  @override
  Stream<LibraryData> build() async* {
    final repository = await ref.watch(libraryRepositoryProvider.future);
    yield* repository.watchAll();
  }

  Future<void> _update(Future<void> Function(LibraryRepository) update) async {
    final repository = await ref.read(libraryRepositoryProvider.future);
    await update(repository);
  }

  Future<void> view(Song song) =>
      _update((repository) => repository.view(song.metadata));

  Future<void> toggleFavourite(Song song) =>
      _update((repository) => repository.toggleFavourite(song.metadata));

  Future<void> removeRecent(int id) =>
      _update((repository) => repository.removeRecent(id));

  Future<void> removeFavourite(int id) =>
      _update((repository) => repository.removeFavourite(id));

  Future<void> saveLines(SavedLines lines) =>
      _update((repository) => repository.saveLines(lines));

  Future<void> removeLines(SavedLines lines) =>
      _update((repository) => repository.removeLines(lines));
}
