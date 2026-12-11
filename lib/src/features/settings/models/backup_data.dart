import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:aftertone/src/features/lyrics/models/song_metadata.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/backup_data.freezed.dart';
part 'generated/backup_data.g.dart';

enum BackupSection { favourites, lines, recent, searchHistory, preferences }

enum BackupImportMode { merge, replace }

/// Portable format, independent of the SQLite schema. A missing category is
/// not included in the backup; an empty list is an explicitly empty category.
@freezed
abstract class BackupData with _$BackupData {
  const factory({
    required String format,
    required int schemaVersion,
    required String appVersion,
    required DateTime exportedAt,
    @JsonKey(includeIfNull: false) List<SongMetadata>? favourites,
    @JsonKey(includeIfNull: false) List<SavedLines>? lines,
    @JsonKey(includeIfNull: false) List<SongMetadata>? recent,
    @JsonKey(includeIfNull: false) List<String>? searchHistory,
    @JsonKey(includeIfNull: false) BackupPreferences? preferences,
  }) = _BackupData;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$BackupDataFromJson(json);

  static const formatName = 'aftertone-backup';
  static const currentVersion = 1;

  Set<BackupSection> get sections => {
    if (favourites != null) BackupSection.favourites,
    if (lines != null) BackupSection.lines,
    if (recent != null) BackupSection.recent,
    if (searchHistory != null) BackupSection.searchHistory,
    if (preferences != null) BackupSection.preferences,
  };

  int? count(BackupSection section) => switch (section) {
    BackupSection.favourites => favourites?.length,
    BackupSection.lines => lines?.length,
    BackupSection.recent => recent?.length,
    BackupSection.searchHistory => searchHistory?.length,
    BackupSection.preferences => null,
  };

  BackupData select(Set<BackupSection> selected) => copyWith(
    favourites: selected.contains(BackupSection.favourites) ? favourites : null,
    lines: selected.contains(BackupSection.lines) ? lines : null,
    recent: selected.contains(BackupSection.recent) ? recent : null,
    searchHistory: selected.contains(BackupSection.searchHistory)
        ? searchHistory
        : null,
    preferences: selected.contains(BackupSection.preferences)
        ? preferences
        : null,
  );
}

@freezed
abstract class BackupPreferences with _$BackupPreferences {
  const factory({required String theme, required String language}) =
      _BackupPreferences;

  factory fromJson(Map<String, dynamic> json) =>
      _$BackupPreferencesFromJson(json);
}
