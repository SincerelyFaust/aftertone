import 'dart:typed_data';

import 'package:aftertone/src/core/files/services/file_service.dart';
import 'package:aftertone/src/core/storage/app_database.dart';
import 'package:aftertone/src/core/storage/preferences_store.dart';
import 'package:aftertone/src/core/updates/models/app_release.dart';
import 'package:aftertone/src/core/updates/services/update_service.dart';
import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:aftertone/src/features/library/repositories/library_repository.dart';
import 'package:aftertone/src/features/lyrics/models/song.dart';
import 'package:aftertone/src/features/lyrics/models/song_summary.dart';
import 'package:aftertone/src/features/lyrics/repositories/lyrics_cache_repository.dart';
import 'package:aftertone/src/features/lyrics/services/lyrics_service.dart';
import 'package:aftertone/src/features/search/repositories/search_history_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show TargetPlatform, debugPrint;

// Metadata for the six requested songs. The fallback IDs are local to the
// isolated screenshot database; real LRCLIB IDs are used whenever available.
const _tracks = [
  Song(
    id: 2000000001,
    trackName: 'Moment of Truth',
    artistName: 'Gang Starr',
    albumName: 'Moment of Truth',
    duration: 247,
  ),
  Song(
    id: 2000000002,
    trackName: 'The Message',
    artistName: 'Nas',
    albumName: 'It Was Written',
    duration: 234,
  ),
  Song(
    id: 2000000003,
    trackName: 'Knowledge God',
    artistName: 'Raekwon',
    albumName: 'Only Built 4 Cuban Linx...',
    duration: 267,
  ),
  Song(
    id: 2000000004,
    trackName: 'infinity (888)',
    artistName: r'XXXTENTACION ft. Joey Bada$$',
    albumName: '?',
    duration: 176,
  ),
  Song(
    id: 2000000005,
    trackName: 'Palm Trees',
    artistName: 'Flatbush Zombies',
    albumName: 'BetterOffDEAD',
    duration: 261,
  ),
  Song(
    id: 2000000006,
    trackName: 'Loyalty Means Everything',
    artistName: '704Chop',
    albumName: 'Loyalty Means Everything',
  ),
];

const demoSearches = ['Gang Starr', 'Palm Trees', 'Loyalty Means Everything'];

// Short selectors only, not embedded lyrics. Keep these in sync with
// capture.yaml. LRCLIB supplies the actual lyrics at screenshot startup.
final _firstLine = RegExp(r'^\s*No matter what\b', caseSensitive: false);
final _secondLine = RegExp(r'^\s*We must face\b', caseSensitive: false);

String _normalize(String value) =>
    value.toLowerCase().replaceAll(RegExp('[^a-z0-9]'), '');

List<String> _lyricLines(Song song) => song.lyrics
    .split('\n')
    .map((line) => line.trim())
    .where((line) => line.isNotEmpty && !line.startsWith('['))
    .toList();

String? _featuredExcerpt(Song song) {
  final lines = _lyricLines(song);
  final first = lines.where(_firstLine.hasMatch).firstOrNull;
  final second = lines.where(_secondLine.hasMatch).firstOrNull;
  if (first == null || second == null) return null;
  final text = '$first\n$second';
  return text.length <= 400 ? text : null;
}

String? _excerpt(Song song) {
  final lines = _lyricLines(song).take(2).toList();
  if (lines.isEmpty) return null;
  final text = lines.join('\n');
  return text.length <= 400 ? text : null;
}

SongSummary _summary(Song song) => SongSummary(
  id: song.id,
  trackName: song.trackName,
  artistName: song.artistName,
  albumName: song.albumName,
  duration: song.duration,
  instrumental: song.instrumental,
  hasPlainLyrics: song.plainLyrics?.trim().isNotEmpty ?? false,
  hasSyncedLyrics: song.syncedLyrics?.trim().isNotEmpty ?? false,
);

/// Fetch real metadata and lyrics once per debug launch, then serve them from
/// memory. Fetched lyrics stay out of source files and production storage.
class ScreenshotData {
  new(this.songs, this.searchSongs);

  final List<Song> songs;
  final List<Song> searchSongs;

  static Future<ScreenshotData> load() async {
    final client = Dio(
      BaseOptions(
        baseUrl: LyricsService.baseUrl,
        connectTimeout: const Duration(seconds: 12),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Accept': 'application/json',
          'User-Agent':
              'Aftertone screenshot tooling (https://aftertone.marinhedes.com)',
        },
      ),
    );
    try {
      final songs = await Future.wait([
        for (final (index, track) in _tracks.indexed)
          _loadTrack(client, track, featured: index == 0),
      ]);
      final featured = songs.first;
      if (_featuredExcerpt(featured) == null) {
        throw StateError(
          'Moment of Truth lyrics matching the capture flow are unavailable. '
          'Check your connection to LRCLIB or update the screenshot selectors.',
        );
      }
      // Keep the featured song first, then include real artist search results
      // rather than pretending that unrelated artists match Gang Starr.
      final seen = {_normalize(featured.trackName)};
      final artistResults = await _loadArtistSearch(client);
      final extras = artistResults
          .where(
            (song) =>
                song.id != featured.id &&
                _normalize(song.artistName).contains('gangstarr') &&
                seen.add(_normalize(song.trackName)),
          )
          .take(5);
      return ScreenshotData(songs, [...songs, ...extras]);
    } finally {
      client.close();
    }
  }

  static Future<List<Song>> _search(
    Dio client,
    Map<String, String> parameters,
  ) async {
    final response = await client.get<List<dynamic>>(
      'search',
      queryParameters: parameters,
    );
    return [
      for (final entry in response.data ?? const [])
        if (entry is Map<String, dynamic>) Song.fromJson(entry),
    ];
  }

  static Future<Song> _loadTrack(
    Dio client,
    Song track, {
    required bool featured,
  }) async {
    final artist = track.id == _tracks[3].id
        ? 'XXXTENTACION'
        : track.artistName;
    final titles = [
      track.trackName,
      if (track.id == _tracks[5].id) 'Loyalty Mean Everything',
    ];
    Song? metadataOnly;
    try {
      for (final title in titles) {
        final candidates = await _search(client, {
          'track_name': title,
          'artist_name': artist,
        });
        final normalizedTitle = _normalize(title);
        final matches =
            candidates.where((song) {
                final name = _normalize(song.trackName);
                final sameTitle =
                    name == normalizedTitle ||
                    (track.id == _tracks[3].id &&
                        name.startsWith(normalizedTitle));
                return sameTitle &&
                    _normalize(song.artistName).contains(_normalize(artist)) &&
                    !song.instrumental &&
                    (!featured || _featuredExcerpt(song) != null);
              }).toList()
              ..sort((a, b) => _score(b, track).compareTo(_score(a, track)));
        if (matches.isNotEmpty) {
          final match = matches.first;
          final resolved = match.copyWith(
            trackName: track.trackName,
            artistName: track.artistName,
            albumName: track.albumName,
            duration: match.duration > 0 ? match.duration : track.duration,
          );
          if (resolved.lyrics.isNotEmpty) return resolved;
          metadataOnly ??= resolved;
        }
      }
    } on DioException catch (error) {
      debugPrint(
        'Screenshot lookup failed for ${track.trackName}: ${error.type}',
      );
    }
    debugPrint(
      'No matching lyrics for ${track.trackName}; using metadata only.',
    );
    return metadataOnly ?? track;
  }

  static int _score(Song song, Song track) =>
      (song.lyrics.isNotEmpty ? 100 : 0) +
      (_normalize(song.albumName) == _normalize(track.albumName) ? 10 : 0) +
      ((song.duration - track.duration).abs() <= 3 ? 1 : 0);

  static Future<List<Song>> _loadArtistSearch(Dio client) async {
    try {
      return await _search(client, {'artist_name': 'Gang Starr'});
    } on DioException catch (error) {
      debugPrint('Screenshot artist search failed: ${error.type}');
      return [];
    }
  }

  List<SongSummary> results(String query) {
    final value = query.trim().toLowerCase();
    return [
      for (final song in searchSongs)
        if (value.isNotEmpty &&
            '${song.trackName} ${song.artistName} ${song.albumName}'
                .toLowerCase()
                .contains(value))
          _summary(song),
    ];
  }
}

Future<void> seedDemoData(AppDatabase database, ScreenshotData data) async {
  final songs = data.songs;
  final library = LocalLibraryRepository(database);
  final history = LocalSearchHistoryRepository(database);
  final cache = LocalLyricsCacheRepository(database);
  final secondary = [songs[4], songs[1], songs[2], songs[3], songs[5]];
  final secondSong = secondary
      .where((song) => _excerpt(song) != null)
      .firstOrNull;
  await library.restore(
    replace: true,
    favourites: [songs[0].metadata, songs[3].metadata],
    recent: [for (final song in songs.take(3)) song.metadata],
    lines: [
      SavedLines(song: songs[0].metadata, text: _featuredExcerpt(songs[0])!),
      if (secondSong != null)
        SavedLines(song: secondSong.metadata, text: _excerpt(secondSong)!),
    ],
  );
  await history.restore(demoSearches, replace: true);
  for (final song in songs) {
    await cache.putSong(song);
  }
  for (final query in demoSearches) {
    await cache.putSearch(query.toLowerCase(), data.results(query));
  }
}

/// After startup, all fixture requests are served from memory.
class ScreenshotLyricsService implements LyricsService {
  const new(this._data);

  final ScreenshotData _data;

  @override
  Future<List<SongSummary>> search(
    String query, {
    CancelToken? cancelToken,
  }) async => _data.results(query);

  @override
  Future<Song?> get(int id, {CancelToken? cancelToken}) async =>
      _data.searchSongs.where((song) => song.id == id).firstOrNull;
}

/// Prevent a live release notification from interrupting the capture.
class ScreenshotUpdateService implements UpdateService {
  const new();

  @override
  Future<AppRelease?> check({
    required String installedVersion,
    required TargetPlatform platform,
    CancelToken? cancelToken,
  }) async => null;
}

/// Keep preferences out of the device's real SharedPreferences store.
class ScreenshotPreferencesStore implements PreferencesStore {
  new(this._values);

  final Map<String, Object> _values;

  @override
  Future<bool?> getBool(String key) async => _values[key] as bool?;

  @override
  Future<String?> getString(String key) async => _values[key] as String?;

  @override
  Future<List<String>?> getStringList(String key) async =>
      _values[key] as List<String>?;

  @override
  Future<void> remove(String key) async {
    _values.remove(key);
  }

  @override
  Future<void> setBool(String key, bool value) async {
    _values[key] = value;
  }

  @override
  Future<void> setString(String key, String value) async {
    _values[key] = value;
  }

  @override
  Future<void> setStringList(String key, List<String> value) async {
    _values[key] = List.of(value);
  }
}

/// Supply a real, encoded example backup without opening a native picker.
class ScreenshotFileService implements FileService {
  const new(this._bytes);

  final Uint8List _bytes;

  @override
  Future<({String name, Uint8List bytes})?> pickJson({
    required int maxBytes,
  }) async {
    if (_bytes.length > maxBytes) {
      throw const FormatException('File is too large');
    }
    return (
      name: 'aftertone-backup-example.json',
      bytes: Uint8List.fromList(_bytes),
    );
  }

  @override
  Future<bool> saveJson(Uint8List bytes, {required String name}) async => false;
}
