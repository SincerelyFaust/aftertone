import 'package:aftertone/src/features/lyrics/models/song.dart';
import 'package:aftertone/src/features/lyrics/models/song_summary.dart';
import 'package:aftertone/src/features/lyrics/repositories/lyrics_cache_repository.dart';
import 'package:aftertone/src/features/lyrics/services/lyrics_service.dart';
import 'package:dio/dio.dart';

/// Coordinates the remote service and persistent cache. Expired content is
/// refreshed on demand and remains available if the network is unavailable.
class LyricsRepository {
  new(this._service, this._cache);

  final LyricsService _service;
  final LyricsCacheRepository _cache;

  static const _songLifetime = Duration(days: 7);
  static const _searchLifetime = Duration(minutes: 15);
  static const _emptyLifetime = Duration(minutes: 5);

  int _cacheGeneration = 0;

  bool _isFresh(DateTime fetchedAt, Duration lifetime) {
    final age = DateTime.now().difference(fetchedAt);
    return !age.isNegative && age < lifetime;
  }

  void _checkCancellation(CancelToken? token) {
    final error = token?.cancelError;
    if (error != null) throw error;
  }

  bool _canUseStale(DioException error) => switch (error.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.transformTimeout ||
    DioExceptionType.connectionError => true,
    DioExceptionType.badResponse =>
      error.response?.statusCode == 408 ||
          error.response?.statusCode == 429 ||
          (error.response?.statusCode ?? 0) >= 500,
    DioExceptionType.badCertificate ||
    DioExceptionType.cancel ||
    DioExceptionType.unknown => false,
  };

  // A disposable cache must not prevent a successful remote request from
  // being displayed, including when a cached payload cannot be decoded.
  Future<T?> _readCache<T>(Future<T?> Function() read) async {
    try {
      return await read();
    } on Object {
      return null;
    }
  }

  Future<void> _writeCache(Future<void> Function() write) async {
    try {
      await write();
    } on Object {
      // Remote content is still usable when the cache cannot be written.
    }
  }

  Future<List<SongSummary>> search(
    String query, {
    CancelToken? cancelToken,
  }) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return [];
    final key = trimmed.toLowerCase();
    final generation = _cacheGeneration;
    final cached = await _readCache(() => _cache.getSearch(key));
    _checkCancellation(cancelToken);
    if (generation == _cacheGeneration &&
        cached != null &&
        _isFresh(
          cached.fetchedAt,
          cached.value.isEmpty ? _emptyLifetime : _searchLifetime,
        )) {
      return cached.value;
    }

    final List<SongSummary> results;
    try {
      results = await _service.search(trimmed, cancelToken: cancelToken);
    } on DioException catch (error) {
      _checkCancellation(cancelToken);
      if (generation == _cacheGeneration &&
          cached != null &&
          cached.value.isNotEmpty &&
          _canUseStale(error)) {
        return cached.value;
      }
      rethrow;
    }
    _checkCancellation(cancelToken);
    if (generation == _cacheGeneration) {
      await _writeCache(() => _cache.putSearch(key, results));
    }
    _checkCancellation(cancelToken);
    return results;
  }

  Future<Song?> get(int id, {CancelToken? cancelToken}) async {
    final generation = _cacheGeneration;
    final cached = await _readCache(() => _cache.getSong(id));
    _checkCancellation(cancelToken);
    if (generation == _cacheGeneration &&
        cached != null &&
        _isFresh(
          cached.fetchedAt,
          cached.value.instrumental || cached.value.lyrics.isNotEmpty
              ? _songLifetime
              : _emptyLifetime,
        )) {
      return cached.value;
    }

    final Song? song;
    try {
      song = await _service.get(id, cancelToken: cancelToken);
    } on DioException catch (error) {
      _checkCancellation(cancelToken);
      if (generation == _cacheGeneration &&
          cached != null &&
          _canUseStale(error)) {
        return cached.value;
      }
      rethrow;
    }
    _checkCancellation(cancelToken);
    final fetched = song;
    if (generation == _cacheGeneration) {
      if (fetched == null) {
        // A confirmed 404 is not a temporary network failure.
        await _writeCache(() => _cache.removeSong(id));
      } else if (fetched.id == id) {
        await _writeCache(() => _cache.putSong(fetched));
      }
    }
    _checkCancellation(cancelToken);
    return fetched;
  }

  Future<void> clearCache() async {
    // Requests started before clearing must not repopulate the cache later.
    _cacheGeneration++;
    await _cache.clear();
  }
}
