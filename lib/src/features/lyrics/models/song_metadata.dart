import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/song_metadata.freezed.dart';
part 'generated/song_metadata.g.dart';

/// Lightweight track information persisted in the local library.
@freezed
abstract class SongMetadata with _$SongMetadata {
  const factory({
    required int id,
    @Default('') String trackName,
    @Default('') String artistName,
    @Default('') String albumName,
  }) = _SongMetadata;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$SongMetadataFromJson(json);
}
