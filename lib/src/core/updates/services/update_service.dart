import 'package:aftertone/src/core/network/api_client.dart';
import 'package:aftertone/src/core/updates/models/app_release.dart';
import 'package:aftertone/src/core/updates/models/latest_release.dart';
import 'package:aftertone/src/core/updates/models/release.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pub_semver/pub_semver.dart';

/// A temporarily unavailable or stale response, with the server's retry delay.
class UpdateCheckUnavailable implements Exception {
  const new(this.retryAfter);

  final Duration? retryAfter;
}

/// Reads the latest official Aftertone release without installing or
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
    final Response<Map<String, dynamic>> response;
    try {
      response = await _client.get<Map<String, dynamic>>(
        '/api/releases/latest',
        cancelToken: cancelToken,
      );
    } on DioException catch (error) {
      final status = error.response?.statusCode;
      if (status == 503 || status == 429) {
        throw UpdateCheckUnavailable(_retryAfter(error.response?.headers));
      }
      rethrow;
    }
    final data = response.data;
    if (data == null) {
      throw const FormatException('Missing Aftertone latest release response');
    }
    final latest = LatestRelease.fromJson(data);
    if (latest.stale) {
      throw UpdateCheckUnavailable(_retryAfter(response.headers));
    }
    return _findUpdate(latest.release, installed, assetName);
  }

  // The Aftertone API sends Retry-After as integer delay-seconds.
  static Duration? _retryAfter(Headers? headers) {
    final value = headers?['retry-after']?.firstOrNull;
    final seconds = int.tryParse(value?.trim() ?? '');
    if (seconds == null || seconds < 0) return null;
    return Duration(seconds: seconds);
  }

  AppRelease? _findUpdate(
    Release? release,
    Version installed,
    String assetName,
  ) {
    if (release == null) return null;
    if (release.id < 0) {
      throw const FormatException('Invalid Aftertone release ID');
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
      releaseUri: Uri.parse('$baseUrl/download#release-${release.id}'),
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
