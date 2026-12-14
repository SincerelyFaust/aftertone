import 'dart:io';

import 'process.dart';

File fileIn(Directory directory, String name) =>
    File('${directory.path}/$name');

Directory directoryIn(Directory directory, String name) =>
    Directory('${directory.path}/$name');

bool nonEmptyFile(File file) => file.existsSync() && file.lengthSync() > 0;

bool pathExists(String path) =>
    FileSystemEntity.typeSync(path, followLinks: false) !=
    FileSystemEntityType.notFound;

void deleteDirectory(Directory directory) {
  if (directory.existsSync()) directory.deleteSync(recursive: true);
}

void copyDirectory(Directory source, Directory destination) {
  destination.createSync(recursive: true);
  for (final entry in source.listSync(followLinks: false)) {
    final name = entry.uri.pathSegments.where((part) => part.isNotEmpty).last;
    final target = '${destination.path}/$name';
    switch (entry) {
      case final File file:
        file.copySync(target);
      case final Directory directory:
        copyDirectory(directory, Directory(target));
      case final Link link:
        final copy = Link(target);
        if (pathExists(target)) copy.deleteSync();
        copy.createSync(link.targetSync());
    }
  }
}

/// Both directories must be on the same filesystem. Retain the old output if
/// the final rename fails. Never recursively delete an unrelated directory.
void replaceDirectory(Directory stage, Directory destination) {
  final backup = destination.parent.createTempSync('.previous-');
  final previous = directoryIn(backup, 'output');
  var committed = false;
  try {
    if (destination.existsSync()) destination.renameSync(previous.path);
    try {
      stage.renameSync(destination.path);
      committed = true;
    } on FileSystemException {
      if (previous.existsSync()) previous.renameSync(destination.path);
      rethrow;
    }
  } finally {
    // If even rollback failed, retain the previous output for recovery.
    if (committed || !previous.existsSync()) {
      deleteDirectory(backup);
    } else {
      stderr.writeln('Previous output retained at ${previous.path}');
    }
  }
}

/// Reserve the destination exclusively rather than letting rename overwrite an
/// existing archive. Move only a completed archive and remove a failed
/// reservation.
void publishNewFile(File source, File destination) {
  destination.createSync(exclusive: true);
  try {
    source.renameSync(destination.path);
  } on FileSystemException {
    destination.deleteSync();
    rethrow;
  }
}

void requireNonEmptyFile(File file, String message) {
  if (!nonEmptyFile(file)) throw ToolException(message);
}
