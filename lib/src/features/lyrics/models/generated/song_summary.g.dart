// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../song_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SongSummary _$SongSummaryFromJson(Map<String, dynamic> json) => _SongSummary(
  id: (json['id'] as num).toInt(),
  trackName: json['trackName'] as String? ?? '',
  artistName: json['artistName'] as String? ?? '',
  albumName: json['albumName'] as String? ?? '',
  duration: (json['duration'] as num?)?.toDouble() ?? 0.0,
  instrumental: json['instrumental'] as bool? ?? false,
  hasWordSync: json['hasWordSync'] as bool? ?? false,
  hasPlainLyrics: json['hasPlainLyrics'] as bool? ?? false,
  hasSyncedLyrics: json['hasSyncedLyrics'] as bool? ?? false,
  hasLyricsfile: json['hasLyricsfile'] as bool? ?? false,
);

Map<String, dynamic> _$SongSummaryToJson(_SongSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'trackName': instance.trackName,
      'artistName': instance.artistName,
      'albumName': instance.albumName,
      'duration': instance.duration,
      'instrumental': instance.instrumental,
      'hasWordSync': instance.hasWordSync,
      'hasPlainLyrics': instance.hasPlainLyrics,
      'hasSyncedLyrics': instance.hasSyncedLyrics,
      'hasLyricsfile': instance.hasLyricsfile,
    };
