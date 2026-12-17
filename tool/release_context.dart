import 'dart:io';

import 'src/cli.dart';
import 'src/files.dart';
import 'src/git.dart';
import 'src/process.dart';
import 'src/validation.dart';

const _usage = r'''
Usage:
  fvm dart run tool/release_context.dart [options]

Export the committed changes and source snapshots for release notes.
Requires a clean working tree. Does not build, push or publish.
Existing archives are never overwritten.

Examples:
  fvm dart run tool/release_context.dart --base-tag v1.1.1
  fvm dart run tool/release_context.dart -b v1.1.1 -o "$HOME/Desktop"''';

Future<void> main(List<String> arguments) => runCli(
  arguments,
  usage: _usage,
  parser: cliParser()
    ..addOption(
      'base-tag',
      abbr: 'b',
      valueHelp: 'tag',
      help:
          'Previous stable release tag.\n'
          'Defaults to the nearest reachable version tag.',
    )
    ..addOption(
      'output-directory',
      abbr: 'o',
      valueHelp: 'path',
      help: r'Output directory. Defaults to $HOME/Downloads.',
    ),
  action: (options) async {
    final baseTag = options.option('base-tag');
    if (baseTag != null && !isStableTag(baseTag)) {
      throw const ToolException(
        'Expected a stable release tag such as v1.0.0.',
      );
    }
    await runTool(
      (process) => collectReleaseContext(
        process,
        requestedBaseTag: baseTag,
        outputDirectory: options.option('output-directory'),
      ),
    );
  },
);

Future<void> collectReleaseContext(
  ToolProcess process, {
  String? requestedBaseTag,
  String? outputDirectory,
}) async {
  process.requireCommands(['git', 'zip']);
  final git = Git(process);
  await git.requireCleanTree();
  final target = await git.head();
  var baseTag = requestedBaseTag ?? '';
  if (baseTag.isEmpty) {
    final nearest = await process.capture('git', [
      'describe',
      '--tags',
      '--abbrev=0',
      '--match',
      'v[0-9]*',
      target,
    ], allowFailure: true);
    if (nearest.exitCode != 0) {
      throw const ToolException(
        'No reachable version tag found. Specify the previous release tag.',
      );
    }
    baseTag = nearest.stdout.trimRight();
  }
  if (!isStableTag(baseTag)) {
    throw const ToolException('Expected a stable release tag such as v1.0.0.');
  }
  final revision = await process.capture('git', [
    'rev-parse',
    '--verify',
    'refs/tags/$baseTag^{commit}',
  ], allowFailure: true);
  if (revision.exitCode != 0) {
    throw ToolException('Unknown release tag: $baseTag.');
  }
  final base = revision.stdout.trimRight();
  final ancestor = await process.capture('git', [
    'merge-base',
    '--is-ancestor',
    base,
    target,
  ], allowFailure: true);
  if (ancestor.exitCode != 0) {
    throw ToolException('Release tag $baseTag is not an ancestor of HEAD.');
  }
  if (base == target) {
    throw ToolException(
      'HEAD is already at $baseTag. Specify an earlier release tag.',
    );
  }

  final home = process.environment['HOME'];
  final outputArgument = outputDirectory ?? '';
  if (outputArgument.isEmpty && (home == null || home.isEmpty)) {
    throw const ToolException('HOME is not set. Specify an output directory.');
  }
  final outputPath = outputArgument.isEmpty
      ? '$home/Downloads'
      : outputArgument;
  final output =
      (outputPath.startsWith('/')
            ? Directory(outputPath)
            : directoryIn(process.root, outputPath))
        ..createSync(recursive: true);
  final canonical = Directory(output.resolveSymbolicLinksSync());
  final archive = fileIn(
    canonical,
    'aftertone-release-context-$baseTag-${target.substring(0, 12)}.zip',
  );
  if (pathExists(archive.path)) {
    throw ToolException('Archive already exists: ${archive.path}');
  }
  final stage = canonical.createTempSync('.aftertone-context.');
  try {
    stdout.writeln('Collecting Aftertone release context: $baseTag..$target');
    const diffOptions = ['--no-color', '--no-ext-diff', '--no-textconv'];
    await process.toFile('git', [
      'log',
      '$base..$target',
      '--no-merges',
      '--reverse',
      '--no-color',
      '--format=%h %s%n%b',
    ], fileIn(stage, 'aftertone-commits.txt'));
    await process.toFile('git', [
      'diff',
      '--stat',
      ...diffOptions,
      base,
      target,
    ], fileIn(stage, 'aftertone-changes.txt'));
    await process.toFile('git', [
      'diff',
      '--binary',
      ...diffOptions,
      base,
      target,
    ], fileIn(stage, 'aftertone-diff.patch'));
    final baseName = 'aftertone-$baseTag.zip';
    await process.run('git', [
      'archive',
      '--format=zip',
      '--prefix=aftertone-$baseTag/',
      '--output=${fileIn(stage, baseName).path}',
      base,
    ]);
    await process.run('git', [
      'archive',
      '--format=zip',
      '--prefix=aftertone-next/',
      '--output=${fileIn(stage, 'aftertone-next.zip').path}',
      target,
    ]);
    await process.run('zip', [
      '-q',
      'context.zip',
      'aftertone-commits.txt',
      'aftertone-changes.txt',
      'aftertone-diff.patch',
      baseName,
      'aftertone-next.zip',
    ], directory: stage);
    process.checkInterrupted();
    publishNewFile(fileIn(stage, 'context.zip'), archive);
    stdout.writeln('Release context: ${archive.path}');
  } finally {
    deleteDirectory(stage);
  }
}
