// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../release_history.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReleaseHistory _$ReleaseHistoryFromJson(Map<String, dynamic> json) {
  $checkKeys(json, requiredKeys: const ['latestReleaseId']);
  return _ReleaseHistory(
    releases: (json['releases'] as List<dynamic>)
        .map((e) => Release.fromJson(e as Map<String, dynamic>))
        .toList(),
    latestReleaseId: (json['latestReleaseId'] as num?)?.toInt(),
    counts: DownloadCounts.fromJson(json['counts'] as Map<String, dynamic>),
    stale: json['stale'] as bool,
  );
}

Map<String, dynamic> _$ReleaseHistoryToJson(_ReleaseHistory instance) =>
    <String, dynamic>{
      'releases': instance.releases.map((e) => e.toJson()).toList(),
      'latestReleaseId': instance.latestReleaseId,
      'counts': instance.counts.toJson(),
      'stale': instance.stale,
    };
