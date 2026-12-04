import 'dart:convert';

import 'package:aftertone/src/core/storage/preferences_store.dart';
import 'package:aftertone/src/features/library/models/library_data.dart';

class LibraryRepository {
  const new(this._storage);

  final PreferencesStore _storage;
  static const _key = 'aftertone_library_v2';

  Future<LibraryData> load() async {
    final raw = await _storage.getString(_key);
    if (raw == null) return const LibraryData();

    return LibraryData.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> save(LibraryData data) =>
      _storage.setString(_key, jsonEncode(data.toJson()));
}
