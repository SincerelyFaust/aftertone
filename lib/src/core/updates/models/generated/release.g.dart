// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../release.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Release _$ReleaseFromJson(Map<String, dynamic> json) => _Release(
  id: (json['id'] as num).toInt(),
  tag: json['tag'] as String,
  name: json['name'] as String,
  body: json['body'] as String,
  publishedAt: DateTime.parse(json['publishedAt'] as String),
  prerelease: json['prerelease'] as bool,
  assets: (json['assets'] as List<dynamic>)
      .map((e) => ReleaseAsset.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ReleaseToJson(_Release instance) => <String, dynamic>{
  'id': instance.id,
  'tag': instance.tag,
  'name': instance.name,
  'body': instance.body,
  'publishedAt': instance.publishedAt.toIso8601String(),
  'prerelease': instance.prerelease,
  'assets': instance.assets.map((e) => e.toJson()).toList(),
};
