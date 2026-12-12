// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../backup_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BackupData _$BackupDataFromJson(Map<String, dynamic> json) => _BackupData(
  format: json['format'] as String,
  schemaVersion: (json['schemaVersion'] as num).toInt(),
  appVersion: json['appVersion'] as String,
  exportedAt: DateTime.parse(json['exportedAt'] as String),
  favourites: (json['favourites'] as List<dynamic>?)
      ?.map((e) => SongMetadata.fromJson(e as Map<String, dynamic>))
      .toList(),
  lines: (json['lines'] as List<dynamic>?)
      ?.map((e) => SavedLines.fromJson(e as Map<String, dynamic>))
      .toList(),
  recent: (json['recent'] as List<dynamic>?)
      ?.map((e) => SongMetadata.fromJson(e as Map<String, dynamic>))
      .toList(),
  searchHistory: (json['searchHistory'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  preferences: json['preferences'] == null
      ? null
      : BackupPreferences.fromJson(json['preferences'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BackupDataToJson(_BackupData instance) =>
    <String, dynamic>{
      'format': instance.format,
      'schemaVersion': instance.schemaVersion,
      'appVersion': instance.appVersion,
      'exportedAt': instance.exportedAt.toIso8601String(),
      'favourites': ?instance.favourites?.map((e) => e.toJson()).toList(),
      'lines': ?instance.lines?.map((e) => e.toJson()).toList(),
      'recent': ?instance.recent?.map((e) => e.toJson()).toList(),
      'searchHistory': ?instance.searchHistory,
      'preferences': ?instance.preferences?.toJson(),
    };

_BackupPreferences _$BackupPreferencesFromJson(Map<String, dynamic> json) =>
    _BackupPreferences(
      theme: json['theme'] as String,
      language: json['language'] as String,
    );

Map<String, dynamic> _$BackupPreferencesToJson(_BackupPreferences instance) =>
    <String, dynamic>{'theme': instance.theme, 'language': instance.language};
