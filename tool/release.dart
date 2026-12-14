import 'dart:io';

import 'src/files.dart';
import 'src/git.dart';
import 'src/github.dart';
import 'src/process.dart';
import 'src/release_info.dart';
import 'src/validation.dart';

Future<void> main(List<String> arguments) => runTool((process) async {
  final notes = releaseNotes(process.root, arguments, 'release');
  await releaseBuild(process, notes);
});

Future<void> releaseBuild(
  ToolProcess process,
  File? notes, {
  ReleaseInfo? expected,
}) async {
  if (notes != null) {
    requireNonEmptyFile(
      notes,
      'Release notes file is missing or empty: ${notes.path}',
    );
  }
  final git = Git(process);
  await git.requireReleaseCheckout();
  process.requireCommands(['shasum']);
  final info = expected ?? await ReleaseInfo.read(process);
  await git.requireCheckout(info.commit);
  await checkReleaseAvailable(process, info);
  await validateReleaseAssets(process, info);
  await git.requireCheckout(info.commit);
  await git.ensureReleaseTag(info.tag, info.commit);

  // Never force-push. A retry can reuse a tag pointing to the same commit.
  await git.run(['push', 'origin', '${info.commit}:refs/heads/main']);
  await git.run(['push', 'origin', 'refs/tags/${info.tag}']);
  await git.requireCheckout(info.commit);
  await checkReleaseAvailable(process, info);
  await publishRelease(process, info, notes);
}
