import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:pub_semver/pub_semver.dart';

part 'generated/app_release.freezed.dart';

/// A published release that is newer than the installed app.
@freezed
abstract class AppRelease with _$AppRelease {
  const factory({
    required Version version,
    required String notes,
    required Uri releaseUri,
    required Uri downloadUri,
  }) = _AppRelease;
}
