import 'dart:io';
import 'dart:typed_data';

import 'files.dart';
import 'process.dart';

const screenshotNames = [
  'home',
  'search',
  'lyrics',
  'library',
  'share-studio',
  'settings',
  'about',
  'recent-searches',
  'cache',
  'backup-restore',
  'backup-file',
];

bool isPng(Uint8List bytes) {
  const signature = [137, 80, 78, 71, 13, 10, 26, 10];
  if (bytes.length < 33) return false;
  for (var index = 0; index < signature.length; index++) {
    if (bytes[index] != signature[index]) return false;
  }
  final data = ByteData.sublistView(bytes);
  return data.getUint32(8) == 13 &&
      data.getUint32(12) == 0x49484452 &&
      data.getUint32(16) > 0 &&
      data.getUint32(20) > 0;
}

bool sameBytes(List<int> first, List<int> second) {
  if (first.length != second.length) return false;
  for (var index = 0; index < first.length; index++) {
    if (first[index] != second[index]) return false;
  }
  return true;
}

void preserveDiagnostics(Directory raw, Directory output) {
  copyDirectory(raw, directoryIn(output, 'diagnostics'));
}

/// Validate every subject before replacing any previous screenshot. The
/// output marker is written only after all images have passed validation.
void validateScreenshots(Directory raw, Directory stage, Directory output) {
  final files = raw
      .listSync(recursive: true, followLinks: false)
      .whereType<File>()
      .toList();
  final validated = <String, Uint8List>{};
  for (final name in screenshotNames) {
    final matches = files
        .where((file) => file.uri.pathSegments.last == '$name.png')
        .toList();
    if (matches.length != 1) {
      throw ToolException('Expected exactly one $name.png in ${raw.path}.');
    }
    final bytes = matches.single.readAsBytesSync();
    if (!isPng(bytes)) throw ToolException('Invalid PNG: $name.png.');
    for (final entry in validated.entries) {
      if (sameBytes(bytes, entry.value)) {
        throw ToolException(
          'Duplicate screenshots: ${entry.key}.png and $name.png. See ${output.path}/diagnostics.',
        );
      }
    }
    validated[name] = bytes;
    matches.single.copySync(fileIn(stage, '$name.png').path);
    stdout.writeln('  Validated $name.png');
  }
}
