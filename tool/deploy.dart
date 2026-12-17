import 'build.dart';
import 'release.dart';
import 'src/cli.dart';
import 'src/git.dart';
import 'src/github.dart';
import 'src/process.dart';
import 'src/release_info.dart';

const _usage = r'''
Usage: fvm dart run tool/deploy.dart [options]

Build and publish a new GitHub release.
Runs the build and release tools in order. Publishes immediately on success.
Flutter clean removes build/screenshots/.
Requires macOS, signing configuration, a clean main branch and GitHub CLI.

Environment:
  APKSIGNER  Optional path to the Android SDK apksigner executable.

Examples:
  fvm dart run tool/deploy.dart --notes release-notes.md
  fvm dart run tool/deploy.dart --notes "$HOME/Downloads/aftertone-release-notes.md"''';

Future<void> main(List<String> arguments) => runCli(
  arguments,
  usage: _usage,
  parser: releaseNotesParser(),
  action: (options) => runTool((process) async {
    final notes = releaseNotes(process.root, options.option('notes'));
    await Git(process).requireReleaseCheckout();
    final info = await ReleaseInfo.read(process);
    await checkReleaseAvailable(process, info);
    await buildRelease(process, expected: info);
    await releaseBuild(process, notes, expected: info);
  }),
);
