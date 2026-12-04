import 'package:aftertone/src/features/lyrics/models/song_metadata.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/song_summary.freezed.dart';
part 'generated/song_summary.g.dart';

/// Lightweight LRCLIB search result without lyrics content.
@freezed
abstract class SongSummary with _$SongSummary {
  const factory({
    required int id,
    @Default('') String trackName,
    @Default('') String artistName,
    @Default('') String albumName,
    @Default(0.0) double duration,
    @Default(false) bool instrumental,
    @Default(false) bool hasWordSync,
    @Default(false) bool hasPlainLyrics,
    @Default(false) bool hasSyncedLyrics,
    @Default(false) bool hasLyricsfile,
  }) = _SongSummary;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$SongSummaryFromJson(json);

  SongMetadata get metadata => SongMetadata(
    id: id,
    trackName: trackName,
    artistName: artistName,
    albumName: albumName,
  );
}
