import 'package:aftertone/src/core/updates/models/release_asset.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/release.freezed.dart';
part 'generated/release.g.dart';

/// A published release in the Aftertone release API.
@freezed
abstract class Release with _$Release {
  const factory({
    required int id,
    required String tag,
    required String name,
    required String body,
    required DateTime publishedAt,
    required bool prerelease,
    required List<ReleaseAsset> assets,
  }) = _Release;

  factory fromJson(Map<String, dynamic> json) => _$ReleaseFromJson(json);
}
