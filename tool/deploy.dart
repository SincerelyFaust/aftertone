import 'build.dart';
import 'release.dart';
import 'src/git.dart';
import 'src/github.dart';
import 'src/process.dart';
import 'src/release_info.dart';

Future<void> main(List<String> arguments) => runTool((process) async {
  final notes = releaseNotes(process.root, arguments, 'deploy');
  await Git(process).requireReleaseCheckout();
  final info = await ReleaseInfo.read(process);
  await checkReleaseAvailable(process, info);
  await buildRelease(process, expected: info);
  await releaseBuild(process, notes, expected: info);
});
