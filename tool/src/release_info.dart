import 'dart:io';

import 'files.dart';
import 'git.dart';
import 'process.dart';

const appId = 'com.sincerelyfaust.aftertone';
const releaseAssets = ['Aftertone.apk', 'Aftertone.ipa', 'SHA256SUMS.txt'];

class ReleaseInfo {
  const new({
    required this.version,
    required this.buildNumber,
    required this.commit,
  });

  factory parse(String pubspec, String commit) {
    final line = RegExp(
      r'^version:[ \t]*(\S+)',
      multiLine: true,
    ).firstMatch(pubspec);
    final version = RegExp(r'^([0-9]+\.[0-9]+\.[0-9]+)\+([1-9][0-9]*)$')
        .firstMatch(line?.group(1) ?? '');
    if (version == null) {
      throw const ToolException(
        'Expected a stable version such as 1.0.0+1 in pubspec.yaml.',
      );
    }
    return ReleaseInfo(
      version: version.group(1)!,
      buildNumber: version.group(2)!,
      commit: commit,
    );
  }

  final String version;
  final String buildNumber;
  final String commit;

  String get tag => 'v$version';
  String get buildInfo =>
      'version=$version\nbuild=$buildNumber\ncommit=$commit\n';

  static Future<ReleaseInfo> read(ToolProcess process) async =>
      ReleaseInfo.parse(
        fileIn(process.root, 'pubspec.yaml').readAsStringSync(),
        await Git(process).head(),
      );
}

Directory releaseDirectory(Directory root) =>
    directoryIn(root, 'build/release');

File? releaseNotes(Directory root, String? path) {
  if (path == null) return null;
  final file = path.startsWith('/') ? File(path) : fileIn(root, path);
  requireNonEmptyFile(file, 'Release notes file is missing or empty: $path');
  return file;
}
