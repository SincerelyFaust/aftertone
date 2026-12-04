import 'package:aftertone/src/core/network/api_client.dart';
import 'package:aftertone/src/features/lyrics/models/song.dart';
import 'package:aftertone/src/features/lyrics/models/song_summary.dart';
import 'package:dio/dio.dart';

/// LRCLIB endpoints and response decoding. No cache or UI state.
class LyricsService {
  const new(this._client);

  static const baseUrl = 'https://lrclib.net/api/';
  static const omittedBodyFields = {
    'plainLyrics',
    'syncedLyrics',
    'lyricsfile',
  };

  final ApiClient _client;

  Future<List<SongSummary>> search(String query, {CancelToken? cancelToken}) =>
      _client.getDecodedList<Map<String, dynamic>, SongSummary>(
        'v2/search',
        queryParameters: {'q': query},
        decoder: SongSummary.fromJson,
        cancelToken: cancelToken,
      );

  Future<Song?> get(int id, {CancelToken? cancelToken}) =>
      _client.getDecodedOrNull<Map<String, dynamic>, Song>(
        'get/$id',
        decoder: Song.fromJson,
        cancelToken: cancelToken,
      );
}
