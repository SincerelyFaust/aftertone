// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../library_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SavedLines _$SavedLinesFromJson(Map<String, dynamic> json) => _SavedLines(
  song: SongMetadata.fromJson(json['song'] as Map<String, dynamic>),
  text: json['text'] as String,
);

Map<String, dynamic> _$SavedLinesToJson(_SavedLines instance) =>
    <String, dynamic>{'song': instance.song.toJson(), 'text': instance.text};

_LibraryData _$LibraryDataFromJson(Map<String, dynamic> json) => _LibraryData(
  favourites:
      (json['favourites'] as List<dynamic>?)
          ?.map((e) => SongMetadata.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SongMetadata>[],
  recent:
      (json['recent'] as List<dynamic>?)
          ?.map((e) => SongMetadata.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SongMetadata>[],
  lines:
      (json['lines'] as List<dynamic>?)
          ?.map((e) => SavedLines.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SavedLines>[],
);

Map<String, dynamic> _$LibraryDataToJson(_LibraryData instance) =>
    <String, dynamic>{
      'favourites': instance.favourites.map((e) => e.toJson()).toList(),
      'recent': instance.recent.map((e) => e.toJson()).toList(),
      'lines': instance.lines.map((e) => e.toJson()).toList(),
    };
