import 'dart:io';

import 'src/cli.dart';
import 'src/files.dart';
import 'src/git.dart';
import 'src/process.dart';
import 'src/validation.dart';

const _usage = r'''
Usage:
  fvm dart run tool/release_context.dart [options] [base-tag] [output-directory]

Export the committed changes and source snapshots for release notes.
Requires a clean working tree. Does not build, push or publish.
Existing archives are never overwritten.

Arguments:
  base-tag          Positional alternative to --base-tag.
  output-directory  Positional alternative to --output-directory.

Examples:
  fvm dart run tool/release_context.dart --base-tag v1.1.1
  fvm dart run tool/release_context.dart v1.1.1 "$HOME/Desktop"''';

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
  positionalOptions: const ['base-tag', 'output-directory'],
  action: (positional) async {
    if (positional.isNotEmpty &&
        positional.first.isNotEmpty &&
        !isStableTag(positional.first)) {
      throw const ToolException(
        'Expected a stable release tag such as v1.0.0.',
      );
    }
    await runTool((process) => collectReleaseContext(process, positional));
  },
);

Future<void> collectReleaseContext(
  ToolProcess process,
  List<String> arguments,
) async {
  if (arguments.length > 2) {
    throw const ToolException(
      'Usage: fvm dart run tool/release_context.dart '
      '[base-tag] [output-directory]',
    );
  }
  process.requireCommands(['git', 'zip']);
  final git = Git(process);
  await git.requireCleanTree();
  final target = await git.head();
  var baseTag = arguments.isEmpty ? '' : arguments.first;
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
  final outputArgument = arguments.length == 2 ? arguments[1] : '';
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
