import 'package:aftertone/src/core/updates/models/download_counts.dart';
import 'package:aftertone/src/core/updates/models/release.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/release_history.freezed.dart';
part 'generated/release_history.g.dart';

/// The complete response from the Aftertone release history endpoint.
@freezed
abstract class ReleaseHistory with _$ReleaseHistory {
  const factory({
    required List<Release> releases,
    @JsonKey(required: true) required int? latestReleaseId,
    required DownloadCounts counts,
    required bool stale,
  }) = _ReleaseHistory;

  factory fromJson(Map<String, dynamic> json) => _$ReleaseHistoryFromJson(json);
}
