import 'dart:io';

import 'files.dart';
import 'git.dart';
import 'process.dart';
import 'release_info.dart';

Future<void> checkReleaseAvailable(
  ToolProcess process,
  ReleaseInfo info,
) async {
  final result = await process.capture('gh', [
    'api',
    '--hostname',
    'github.com',
    '--paginate',
    'repos/$repository/releases?per_page=100',
    '--jq',
    '.[] | select(.tag_name == "${info.tag}") | .id',
  ], allowFailure: true);
  validateReleaseAvailability(result, info);
}

void validateReleaseAvailability(CommandResult result, ReleaseInfo info) {
  // Listing releases includes visible drafts and fails on API errors.
  // `gh release view` can report "release not found" for failed REST lookups.
  if (result.exitCode != 0) {
    throw ToolException(
      'Cannot verify release availability for ${info.tag}: '
      '${result.stderr.trim()}',
    );
  }
  if (result.stdout.trim().isNotEmpty) {
    throw ToolException(
      'Release ${info.tag} already exists. Do not overwrite it; '
      'bump the version for a new release.',
    );
  }
}

Future<void> publishRelease(
  ToolProcess process,
  ReleaseInfo info,
  File? notes,
) async {
  final directory = releaseDirectory(process.root);
  await process.run('gh', [
    'release',
    'create',
    info.tag,
    for (final asset in releaseAssets) fileIn(directory, asset).path,
    '--repo',
    'github.com/$repository',
    '--verify-tag',
    '--title',
    'Aftertone ${info.tag}',
    '--latest',
    if (notes != null) ...['--notes-file', notes.path] else '--generate-notes',
  ], interactive: true);
}
