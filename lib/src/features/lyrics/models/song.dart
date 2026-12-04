import 'package:aftertone/src/features/lyrics/models/song_metadata.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/song.freezed.dart';
part 'generated/song.g.dart';

/// LRCLIB's track representation, used for the lyrics reader.
@freezed
abstract class Song with _$Song {
  const factory({
    required int id,
    @Default('') String trackName,
    @Default('') String artistName,
    @Default('') String albumName,
    @Default(0.0) double duration,
    @Default(false) bool instrumental,
    String? plainLyrics,
    String? syncedLyrics,
  }) = _Song;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$SongFromJson(json);

  SongMetadata get metadata => SongMetadata(
    id: id,
    trackName: trackName,
    artistName: artistName,
    albumName: albumName,
  );

  String get lyrics {
    final plain = plainLyrics?.trim();
    if (plain != null && plain.isNotEmpty) return plain;
    return (syncedLyrics ?? '')
        .split('\n')
        .where((line) => RegExp(r'^\[\d+:\d+').hasMatch(line))
        .map(
          (line) =>
              line.replaceAll(RegExp(r'\[\d+:\d+(?:\.\d+)?\]'), '').trim(),
        )
        .join('\n')
        .trim();
  }
}
