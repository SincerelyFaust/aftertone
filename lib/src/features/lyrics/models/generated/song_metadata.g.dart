// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../song_metadata.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SongMetadata _$SongMetadataFromJson(Map<String, dynamic> json) =>
    _SongMetadata(
      id: (json['id'] as num).toInt(),
      trackName: json['trackName'] as String? ?? '',
      artistName: json['artistName'] as String? ?? '',
      albumName: json['albumName'] as String? ?? '',
    );

Map<String, dynamic> _$SongMetadataToJson(_SongMetadata instance) =>
    <String, dynamic>{
      'id': instance.id,
      'trackName': instance.trackName,
      'artistName': instance.artistName,
      'albumName': instance.albumName,
    };
