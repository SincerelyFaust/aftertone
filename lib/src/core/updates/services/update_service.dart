import 'package:aftertone/src/core/network/api_client.dart';
import 'package:aftertone/src/core/updates/models/app_release.dart';
import 'package:aftertone/src/core/updates/models/release_history.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pub_semver/pub_semver.dart';

/// Reads the official Aftertone release history without installing or
/// downloading anything.
class UpdateService {
  const new(this._client);

  static const baseUrl = 'https://aftertone.marinhedes.com';
  static const repository = 'sincerelyfaust/aftertone';

  final ApiClient _client;

  static String? assetNameFor(TargetPlatform platform) => switch (platform) {
    TargetPlatform.android => 'Aftertone.apk',
    TargetPlatform.iOS => 'Aftertone.ipa',
    TargetPlatform.fuchsia ||
    TargetPlatform.linux ||
    TargetPlatform.macOS ||
    TargetPlatform.windows => null,
  };

  static bool get isSupported =>
      !kIsWeb && assetNameFor(defaultTargetPlatform) != null;

  Future<AppRelease?> check({
    required String installedVersion,
    required TargetPlatform platform,
    CancelToken? cancelToken,
  }) async {
    final assetName = assetNameFor(platform);
    if (assetName == null) return null;
    final installed = Version.parse(installedVersion.split('+').first);
    final history = await _client
        .getDecoded<Map<String, dynamic>, ReleaseHistory>(
          '/api/releases',
          cancelToken: cancelToken,
          decoder: ReleaseHistory.fromJson,
        );
    return _findUpdate(history, installed, assetName);
  }

  AppRelease? _findUpdate(
    ReleaseHistory history,
    Version installed,
    String assetName,
  ) {
    // Stale data must not report that the installed version is up to date.
    if (history.stale) {
      throw const FormatException('Unavailable Aftertone release history');
    }
    final latestId = history.latestReleaseId;
    if (latestId == null) return null;
    if (latestId < 0) {
      throw const FormatException('Invalid Aftertone release ID');
    }

    final release = history.releases
        .where((release) => release.id == latestId)
        .firstOrNull;
    if (release == null) {
      throw const FormatException('Missing latest Aftertone release');
    }
    if (release.prerelease) {
      throw const FormatException('Invalid latest Aftertone release');
    }
    final tag = release.tag;
    if (!RegExp(r'^v\d+\.\d+\.\d+$').hasMatch(tag)) {
      throw const FormatException('Invalid Aftertone release tag');
    }
    final version = Version.parse(tag.substring(1));
    if (version <= installed) return null;

    if (!release.assets.any(
      (asset) =>
          asset.name == assetName &&
          _isOfficialAsset(asset.downloadUrl, tag, assetName),
    )) {
      throw const FormatException('Missing Aftertone release asset');
    }
    return AppRelease(
      version: version,
      notes: release.body.trim(),
      releaseUri: Uri.parse('$baseUrl/download#release-$latestId'),
      downloadUri: Uri.parse('$baseUrl/download/releases/$tag/$assetName'),
    );
  }

  // The website exposes only uploaded assets. Check their original source
  // before constructing a version-specific redirect on our own domain.
  bool _isOfficialAsset(Uri uri, String tag, String assetName) {
    if (uri.scheme != 'https' ||
        uri.host != 'github.com' ||
        uri.port != 443 ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment) {
      return false;
    }
    final segments = uri.pathSegments;
    return segments.length == 6 &&
        '${segments[0]}/${segments[1]}'.toLowerCase() == repository &&
        segments[2] == 'releases' &&
        segments[3] == 'download' &&
        segments[4] == tag &&
        segments[5] == assetName;
  }
}
