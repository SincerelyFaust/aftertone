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

/// Parses options before any repository or device operations. Named options
/// and legacy positional arguments are alternative ways to supply values.
Future<void> runCli(
  List<String> arguments, {
  required ArgParser parser,
  required String usage,
  required Future<void> Function(List<String>) action,
  List<String> positionalOptions = const [],
}) async {
  final help =
      '$usage\n\nOptions:\n${parser.usage}\n'
      '  --  Treat subsequent arguments as positional values.';

  try {
    final results = parser.parse(arguments);
    if (results.flag('help')) {
      stdout.writeln(help);
      return;
    }
    if (results.rest.length > positionalOptions.length) {
      final count = positionalOptions.length;
      throw ToolException(
        count == 0
            ? 'This command does not accept positional arguments.'
            : 'Expected at most $count positional '
                  '${count == 1 ? 'argument' : 'arguments'}.',
      );
    }

    final hasNamedOptions = positionalOptions.any(results.wasParsed);
    if (hasNamedOptions && results.rest.isNotEmpty) {
      throw const ToolException(
        'Use named options or positional arguments, not both.',
      );
    }

    for (final name in positionalOptions) {
      if (results.wasParsed(name) && results.option(name) == '') {
        throw ToolException('Option --$name requires a non-empty value.');
      }
    }

    final values = hasNamedOptions
        ? [for (final name in positionalOptions) results.option(name) ?? '']
        : results.rest;
    await action(List<String>.unmodifiable(values));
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
