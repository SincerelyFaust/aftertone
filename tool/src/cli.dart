import 'dart:io';

import 'package:args/args.dart';

import 'process.dart';

ArgParser cliParser() => ArgParser()
  ..addFlag(
    'help',
    abbr: 'h',
    negatable: false,
    help: 'Show usage information and exit.',
  );

ArgParser releaseNotesParser() => cliParser()
  ..addOption(
    'notes',
    abbr: 'n',
    valueHelp: 'path',
    help:
        'Path to Markdown release notes.\n'
        'If omitted, GitHub generates release notes automatically.',
  );

/// Parses named options before any repository or device operations.
Future<void> runCli(
  List<String> arguments, {
  required ArgParser parser,
  required String usage,
  required Future<void> Function(ArgResults) action,
}) async {
  final help = '$usage\n\nOptions:\n${parser.usage}';

  try {
    final results = parser.parse(arguments);
    if (results.flag('help')) {
      stdout.writeln(help);
      return;
    }
    if (results.rest.isNotEmpty) {
      throw const ToolException(
        'This command does not accept positional arguments.',
      );
    }
    for (final name in parser.options.keys) {
      if (results.wasParsed(name) && results[name] == '') {
        throw ToolException('Option --$name requires a non-empty value.');
      }
    }
    await action(results);
  } on ArgParserException catch (error) {
    _printUsageError(error.message, help, 1);
  } on ToolException catch (error) {
    _printUsageError(error.message, help, error.code);
  }
}

void _printUsageError(String message, String help, int code) {
  stderr
    ..writeln('Error: $message')
    ..writeln()
    ..writeln(help);
  exitCode = code;
}
