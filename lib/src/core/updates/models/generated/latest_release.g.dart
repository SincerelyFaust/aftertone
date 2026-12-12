// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../latest_release.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LatestRelease _$LatestReleaseFromJson(Map<String, dynamic> json) {
  $checkKeys(json, requiredKeys: const ['release']);
  return _LatestRelease(
    release: json['release'] == null
        ? null
        : Release.fromJson(json['release'] as Map<String, dynamic>),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
    stale: json['stale'] as bool,
  );
}

Map<String, dynamic> _$LatestReleaseToJson(_LatestRelease instance) =>
    <String, dynamic>{
      'release': instance.release?.toJson(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'stale': instance.stale,
    };
