import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/download_counts.freezed.dart';
part 'generated/download_counts.g.dart';

/// Download totals exposed by the Aftertone release API.
@freezed
abstract class DownloadCounts with _$DownloadCounts {
  const factory({
    required int android,
    required int ios,
    required DateTime updatedAt,
  }) = _DownloadCounts;

  factory fromJson(Map<String, dynamic> json) => _$DownloadCountsFromJson(json);
}
