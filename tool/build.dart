import 'dart:io';

import 'src/android.dart';
import 'src/cli.dart';
import 'src/files.dart';
import 'src/git.dart';
import 'src/ios.dart';
import 'src/process.dart';
import 'src/release_info.dart';
import 'src/validation.dart';

const _usage = '''
Usage: fvm dart run tool/build.dart [options]

Build signed Android and unsigned iOS release assets locally.
Requires macOS, signing configuration and a clean Git working tree.
Runs code generation, translation checks and static analysis.
Writes APK, IPA, checksums and build metadata to build/release/.
Does not publish or push anything. Flutter clean removes build/screenshots/.

Environment:
  APKSIGNER  Optional path to the Android SDK apksigner executable.

Example:
  fvm dart run tool/build.dart''';

Future<void> main(List<String> arguments) => runCli(
  arguments,
  usage: _usage,
  parser: cliParser(),
  action: (_) => runTool(buildRelease),
);

/// Shared with deploy.dart so both phases use the same validated revision.
Future<void> buildRelease(ToolProcess process, {ReleaseInfo? expected}) async {
  requireMacOS('Building both platforms requires macOS and Xcode.');
  process.requireCommands([
    'git',
    'fvm',
    'xcodebuild',
    'ditto',
    'unzip',
    'shasum',
  ]);
  final git = Git(process);
  await git.requireCleanTree();
  final info = expected ?? await ReleaseInfo.read(process);
  await git.requireCheckout(info.commit);
  await validateAndroidSigning(process);
  final apksigner = findApksigner(process);

  stdout.writeln(
    'Building Aftertone ${info.version} (${info.buildNumber}) '
    'from ${info.commit}',
  );
  for (final arguments in [
    ['install'],
    ['flutter', 'clean'],
    ['flutter', 'pub', 'get'],
    ['dart', 'run', 'build_runner', 'build', '--delete-conflicting-outputs'],
    ['dart', 'run', 'slang'],
    ['dart', 'run', 'slang', 'analyze'],
    ['flutter', 'analyze'],
  ]) {
    await process.run('fvm', arguments, interactive: true);
  }
  await git.requireCheckout(info.commit);
  await process.run('fvm', [
    'flutter',
    'build',
    'apk',
    '--release',
  ], interactive: true);
  await process.run('fvm', [
    'flutter',
    'build',
    'ios',
    '--release',
    '--no-codesign',
  ], interactive: true);
  await git.requireCheckout(info.commit);

  final apk = fileIn(
    process.root,
    'build/app/outputs/flutter-apk/app-release.apk',
  );
  final app = directoryIn(process.root, 'build/ios/iphoneos/Runner.app');
  requireNonEmptyFile(apk, 'APK not found.');
  if (!app.existsSync()) {
    throw const ToolException('iOS application bundle not found.');
  }
  await verifyApk(process, apksigner, apk);
  await verifyIosBundle(process, app, info);

  final build = directoryIn(process.root, 'build')..createSync(recursive: true);
  final stage = build.createTempSync('.release.');
  try {
    apk.copySync(fileIn(stage, 'Aftertone.apk').path);
    await packageIpa(process, app, stage);
    await process.toFile(
      'shasum',
      ['-a', '256', 'Aftertone.apk', 'Aftertone.ipa'],
      fileIn(stage, 'SHA256SUMS.txt'),
      directory: stage,
    );
    await verifyChecksums(process, stage);
    fileIn(stage, 'build-info.txt').writeAsStringSync(info.buildInfo);
    await git.requireCheckout(info.commit);
    process.checkInterrupted();
    final output = releaseDirectory(process.root);
    replaceDirectory(stage, output);
    stdout.writeln('Release assets: ${output.path}');
  } finally {
    deleteDirectory(stage);
  }
}
