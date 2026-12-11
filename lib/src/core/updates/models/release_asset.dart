import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/release_asset.freezed.dart';
part 'generated/release_asset.g.dart';

/// An uploaded asset in the Aftertone release API.
@freezed
abstract class ReleaseAsset with _$ReleaseAsset {
  const factory({
    required int id,
    required String name,
    required int size,
    required int downloadCount,
    required Uri downloadUrl,
    @JsonKey(required: true) required String? digest,
  }) = _ReleaseAsset;

  factory fromJson(Map<String, dynamic> json) => _$ReleaseAssetFromJson(json);
}
