// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../release_asset.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReleaseAsset _$ReleaseAssetFromJson(Map<String, dynamic> json) {
  $checkKeys(json, requiredKeys: const ['digest']);
  return _ReleaseAsset(
    id: (json['id'] as num).toInt(),
    name: json['name'] as String,
    size: (json['size'] as num).toInt(),
    downloadCount: (json['downloadCount'] as num).toInt(),
    downloadUrl: Uri.parse(json['downloadUrl'] as String),
    digest: json['digest'] as String?,
  );
}

Map<String, dynamic> _$ReleaseAssetToJson(_ReleaseAsset instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'size': instance.size,
      'downloadCount': instance.downloadCount,
      'downloadUrl': instance.downloadUrl.toString(),
      'digest': instance.digest,
    };
