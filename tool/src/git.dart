import 'process.dart';

const repository = 'sincerelyfaust/aftertone';

bool isOfficialRemote(String remote) {
  final normalized = remote.toLowerCase();
  return [
    'https://github.com/$repository',
    'git@github.com:$repository',
    'ssh://git@github.com/$repository',
  ].any((url) => normalized == url || normalized == '$url.git');
}

class Git {
  const new(this.process);

  final ToolProcess process;

  Future<String> text(List<String> arguments) async =>
      (await process.capture('git', arguments)).stdout.trimRight();

  Future<void> run(List<String> arguments) =>
      process.run('git', arguments, interactive: true);

  Future<void> requireCleanTree() async {
    if ((await text(['status', '--porcelain'])).isNotEmpty) {
      throw const ToolException(
        'Commit or remove local changes before continuing (git status).',
      );
    }
  }

  Future<String> head() => text(['rev-parse', 'HEAD']);

  Future<void> requireCheckout(String commit) async {
    await requireCleanTree();
    if (await head() != commit) {
      throw const ToolException(
        'HEAD changed during the build. Rebuild from the intended commit.',
      );
    }
  }

  Future<void> requireReleaseCheckout() async {
    process.requireCommands(['git', 'gh']);
    await requireCleanTree();
    final branch = await process.capture('git', [
      'symbolic-ref',
      '--quiet',
      '--short',
      'HEAD',
    ], allowFailure: true);
    if (branch.exitCode != 0 || branch.stdout.trim() != 'main') {
      throw const ToolException('Publish releases from the main branch.');
    }
    // Check fetch and push destinations (Git permits a different push URL).
    for (final arguments in [
      ['remote', 'get-url', '--all', 'origin'],
      ['remote', 'get-url', '--push', '--all', 'origin'],
    ]) {
      final urls = (await text(arguments)).split('\n');
      if (urls.any((url) => !isOfficialRemote(url))) {
        throw const ToolException(
          'origin must point to github.com/$repository.',
        );
      }
    }
    await process.run('gh', [
      'auth',
      'status',
      '--hostname',
      'github.com',
    ], interactive: true);
  }

  Future<bool> localTagExists(String tag) async {
    final result = await process.capture('git', [
      'show-ref',
      '--verify',
      '--quiet',
      'refs/tags/$tag',
    ], allowFailure: true);
    if (result.exitCode == 0) return true;
    if (result.exitCode == 1) return false;
    throw ToolException(
      'Cannot inspect local tag $tag: ${result.stderr.trim()}',
    );
  }

  Future<String> tagCommit(String tag) =>
      text(['rev-parse', '--verify', 'refs/tags/$tag^{commit}']);

  Future<void> ensureReleaseTag(String tag, String commit) async {
    final local = await localTagExists(tag);
    if (local && await tagCommit(tag) != commit) {
      throw ToolException('Local tag $tag points to another commit.');
    }
    final ref = 'refs/tags/$tag';
    final remote = await text([
      'ls-remote',
      '--tags',
      'origin',
      ref,
      '$ref^{}',
    ]);
    if (remote.isNotEmpty) {
      final refs = <String, String>{};
      for (final line in remote.split('\n')) {
        final fields = line.split('\t');
        if (fields.length != 2) {
          throw ToolException('Unexpected remote tag response for $tag.');
        }
        refs[fields[1]] = fields[0];
      }
      if ((refs['$ref^{}'] ?? refs[ref]) != commit) {
        throw ToolException('Remote tag $tag points to another commit.');
      }
      if (!local) await run(['fetch', 'origin', '$ref:$ref']);
      if (await tagCommit(tag) != commit) {
        throw ToolException('Remote tag $tag changed during fetch.');
      }
    } else if (!local) {
      await run(['tag', '-a', tag, commit, '-m', 'Aftertone $tag']);
    }
  }
}
