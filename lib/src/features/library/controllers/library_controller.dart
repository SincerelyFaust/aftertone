import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:aftertone/src/features/library/providers/library_repository_provider.dart';
import 'package:aftertone/src/features/lyrics/models/song.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LibraryController extends AsyncNotifier<LibraryData> {
  Future<void> _pendingSave = Future<void>.value();

  @override
  Future<LibraryData> build() => ref.watch(libraryRepositoryProvider).load();

  Future<void> _update(LibraryData Function(LibraryData) update) {
    final next = _pendingSave.catchError((Object _) {}).then((_) async {
      final current = await future;
      final value = update(current);
      await ref.read(libraryRepositoryProvider).save(value);
      state = AsyncData(value);
    });
    _pendingSave = next;
    return next;
  }

  Future<void> view(Song song) => _update(
    (data) => data.copyWith(
      recent: [
        song.metadata,
        ...data.recent.where((item) => item.id != song.id),
      ].take(20).toList(),
    ),
  );

  Future<void> toggleFavourite(Song song) => _update(
    (data) => data.copyWith(
      favourites: data.favourites.any((item) => item.id == song.id)
          ? data.favourites.where((item) => item.id != song.id).toList()
          : [song.metadata, ...data.favourites],
    ),
  );

  Future<void> removeRecent(int id) => _update(
    (data) => data.copyWith(
      recent: data.recent.where((item) => item.id != id).toList(),
    ),
  );

  Future<void> removeFavourite(int id) => _update(
    (data) => data.copyWith(
      favourites: data.favourites.where((item) => item.id != id).toList(),
    ),
  );

  Future<void> saveLines(SavedLines lines) => _update(
    (data) => data.copyWith(
      lines: [
        lines,
        ...data.lines.where(
          (item) => item.song.id != lines.song.id || item.text != lines.text,
        ),
      ],
    ),
  );

  Future<void> removeLines(SavedLines lines) => _update(
    (data) => data.copyWith(
      lines: data.lines
          .where(
            (item) => item.song.id != lines.song.id || item.text != lines.text,
          )
          .toList(),
    ),
  );
}
