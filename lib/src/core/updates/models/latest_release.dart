import 'package:aftertone/src/core/updates/models/release.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/latest_release.freezed.dart';
part 'generated/latest_release.g.dart';

/// The latest stable release response from the Aftertone release API.
@freezed
abstract class LatestRelease with _$LatestRelease {
  const factory({
    @JsonKey(required: true) required Release? release,
    required DateTime updatedAt,
    required bool stale,
  }) = _LatestRelease;

  factory fromJson(Map<String, dynamic> json) => _$LatestReleaseFromJson(json);
}
