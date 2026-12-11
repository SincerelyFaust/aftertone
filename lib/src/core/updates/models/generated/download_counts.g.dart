// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../download_counts.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DownloadCounts _$DownloadCountsFromJson(Map<String, dynamic> json) =>
    _DownloadCounts(
      android: (json['android'] as num).toInt(),
      ios: (json['ios'] as num).toInt(),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$DownloadCountsToJson(_DownloadCounts instance) =>
    <String, dynamic>{
      'android': instance.android,
      'ios': instance.ios,
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
