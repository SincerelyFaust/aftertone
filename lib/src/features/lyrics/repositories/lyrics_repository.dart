import 'package:aftertone/src/features/lyrics/models/song.dart';
import 'package:aftertone/src/features/lyrics/models/song_summary.dart';
import 'package:aftertone/src/features/lyrics/services/lyrics_service.dart';
import 'package:dio/dio.dart';

/// Coordinates the remote service and the session's least-recently-used cache.
class LyricsRepository {
  new(this._service);

  final LyricsService _service;
  static const _cacheLimit = 100;
  final Map<int, Song> _cache = {};

  void _remember(Song song) {
    _cache.remove(song.id);
    _cache[song.id] = song;
    if (_cache.length > _cacheLimit) _cache.remove(_cache.keys.first);
  }

  Song? _cached(int id) {
    final song = _cache.remove(id);
    if (song != null) _cache[id] = song;
    return song;
  }

  Future<List<SongSummary>> search(String query, {CancelToken? cancelToken}) =>
      _service.search(query, cancelToken: cancelToken);

  Future<Song?> get(int id, {CancelToken? cancelToken}) async {
    final cached = _cached(id);
    if (cached != null) return cached;

    final song = await _service.get(id, cancelToken: cancelToken);
    if (song != null && cancelToken?.isCancelled != true) _remember(song);
    return song;
  }
}
