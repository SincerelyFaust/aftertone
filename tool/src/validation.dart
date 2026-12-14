import 'dart:io';

import 'files.dart';
import 'process.dart';
import 'release_info.dart';

bool isStableTag(String tag) =>
    RegExp(r'^v[0-9]+\.[0-9]+\.[0-9]+$').hasMatch(tag);

const signingProperties = [
  'storePassword',
  'keyPassword',
  'keyAlias',
  'storeFile',
];

void validateSigningProperties(String contents) {
  for (final property in signingProperties) {
    final pattern = RegExp(
      '^\\s*$property[ \\t]*=[ \\t]*[^\\s]',
      multiLine: true,
    );
    if (!pattern.hasMatch(contents)) {
      throw ToolException('Missing $property in android/key.properties.');
    }
  }
}

/// The release manifest must name precisely the two expected assets. This
/// prevents a stale or edited manifest from validating unrelated files.
void validateChecksumManifest(String contents) {
  final lines = contents.trimRight().split('\n');
  final names = <String>{};
  for (final line in lines) {
    final match = RegExp(
      r'^[0-9a-fA-F]{64} [ *](Aftertone\.apk|Aftertone\.ipa)$',
    ).firstMatch(line);
    if (match == null || !names.add(match.group(1)!)) {
      throw const ToolException(
        'Invalid SHA256SUMS.txt. Rebuild before publishing.',
      );
    }
  }
  if (names.length != 2) {
    throw const ToolException(
      'Invalid SHA256SUMS.txt. Rebuild before publishing.',
    );
  }
}

Future<void> verifyChecksums(ToolProcess process, Directory directory) async {
  validateChecksumManifest(
    fileIn(directory, 'SHA256SUMS.txt').readAsStringSync(),
  );
  await process.run('shasum', [
    '-a',
    '256',
    '-c',
    'SHA256SUMS.txt',
  ], directory: directory);
}

Future<void> validateReleaseAssets(
  ToolProcess process,
  ReleaseInfo info,
) async {
  final directory = releaseDirectory(process.root);
  for (final asset in [...releaseAssets, 'build-info.txt']) {
    requireNonEmptyFile(
      fileIn(directory, asset),
      'Missing $asset. Run fvm dart run tool/build.dart first.',
    );
  }
  if (fileIn(directory, 'build-info.txt').readAsStringSync().trimRight() !=
      info.buildInfo.trimRight()) {
    throw const ToolException(
      'Build assets do not match HEAD and pubspec.yaml. '
      'Rebuild before publishing.',
    );
  }
  await verifyChecksums(process, directory);
}
