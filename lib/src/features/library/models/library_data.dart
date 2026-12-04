import 'package:aftertone/src/features/lyrics/models/song_metadata.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/library_data.freezed.dart';
part 'generated/library_data.g.dart';

@freezed
abstract class SavedLines with _$SavedLines {
  const factory({required SongMetadata song, required String text}) =
      _SavedLines;

  factory fromJson(Map<String, dynamic> json) => _$SavedLinesFromJson(json);
}

@freezed
abstract class LibraryData with _$LibraryData {
  const factory({
    @Default(<SongMetadata>[]) List<SongMetadata> favourites,
    @Default(<SongMetadata>[]) List<SongMetadata> recent,
    @Default(<SavedLines>[]) List<SavedLines> lines,
  }) = _LibraryData;

  factory fromJson(Map<String, dynamic> json) => _$LibraryDataFromJson(json);
}
