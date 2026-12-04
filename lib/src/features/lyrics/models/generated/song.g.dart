// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../song.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Song _$SongFromJson(Map<String, dynamic> json) => _Song(
  id: (json['id'] as num).toInt(),
  trackName: json['trackName'] as String? ?? '',
  artistName: json['artistName'] as String? ?? '',
  albumName: json['albumName'] as String? ?? '',
  duration: (json['duration'] as num?)?.toDouble() ?? 0.0,
  instrumental: json['instrumental'] as bool? ?? false,
  plainLyrics: json['plainLyrics'] as String?,
  syncedLyrics: json['syncedLyrics'] as String?,
);

Map<String, dynamic> _$SongToJson(_Song instance) => <String, dynamic>{
  'id': instance.id,
  'trackName': instance.trackName,
  'artistName': instance.artistName,
  'albumName': instance.albumName,
  'duration': instance.duration,
  'instrumental': instance.instrumental,
  'plainLyrics': instance.plainLyrics,
  'syncedLyrics': instance.syncedLyrics,
};
