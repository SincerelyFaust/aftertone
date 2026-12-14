import 'dart:async';
import 'dart:convert';
import 'dart:io';

class ToolException implements Exception {
  const new(this.message, {this.code = 1});

  final String message;
  final int code;

  @override
  String toString() => message;
}

class CommandResult {
  const new(this.exitCode, this.stdout, this.stderr);

  final int exitCode;
  final String stdout;
  final String stderr;
}

/// Runs one command at a time, without a shell. Captured text is only used for
/// small queries; long-running commands and binary output are streamed.
class ToolProcess {
  new(this.root, {Map<String, String>? environment})
    : environment = Map.unmodifiable(environment ?? Platform.environment);

  final Directory root;
  final Map<String, String> environment;
  Process? _active;
  bool _cleaningUp = false;
  Future<void>? _termination;
  ProcessSignal? _signal;
  final _subscriptions = <StreamSubscription<ProcessSignal>>[];

  int? get interruptionCode => switch (_signal) {
    ProcessSignal.sigint => 130,
    ProcessSignal.sigterm => 143,
    _ => null,
  };

  void checkInterrupted() {
    final code = interruptionCode;
    if (code != null) {
      throw ToolException('Interrupted.', code: code);
    }
  }

  void watchSignals() {
    for (final signal in [ProcessSignal.sigint, ProcessSignal.sigterm]) {
      _subscriptions.add(signal.watch().listen(_interrupt));
    }
  }

  void _interrupt(ProcessSignal signal) {
    if (_signal != null) return;
    _signal = signal;
    stderr.writeln(
      '\nInterrupted; stopping the active command and cleaning up.',
    );
    final process = _active;
    if (process != null && !_cleaningUp) {
      _termination = _stopTree(process, signal);
    }
  }

  // A signal sent only to this Dart process is not automatically forwarded to
  // Gradle, Xcode or Maestro. Snapshot descendants before signalling the child.
  // Escalate after a grace period; cleanup runs only after the command exits.
  Future<void> _stopTree(Process process, ProcessSignal signal) async {
    final descendants = <int>[];
    try {
      final result = await Process.run('ps', ['-axo', 'pid=,ppid=']);
      if (result.exitCode == 0) {
        final children = <int, List<int>>{};
        for (final line in (result.stdout as String).split('\n')) {
          final fields = line.trim().split(RegExp(r'\s+'));
          if (fields.length != 2) continue;
          final pid = int.tryParse(fields[0]);
          final parent = int.tryParse(fields[1]);
          if (pid != null && parent != null) {
            (children[parent] ??= []).add(pid);
          }
        }
        void collect(int parent) {
          for (final child in children[parent] ?? <int>[]) {
            collect(child);
            descendants.add(child);
          }
        }

        collect(process.pid);
      }
    } on ProcessException {
      // Still stop the direct child if process enumeration is unavailable.
    }
    for (final pid in descendants) {
      Process.killPid(pid, signal);
    }
    process.kill(signal);
    // Wait for the direct child, then terminate any remaining descendants.
    try {
      await process.exitCode.timeout(const Duration(seconds: 3));
    } on TimeoutException {
      process.kill(ProcessSignal.sigkill);
      await process.exitCode;
    }
    for (final pid in descendants) {
      Process.killPid(pid, ProcessSignal.sigkill);
    }
  }

  Future<void> close() async {
    final termination = _termination;
    if (termination != null) await termination;
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }
  }

  String? executableOnPath(String name) {
    for (final directory in (environment['PATH'] ?? '').split(':')) {
      final base = directory.startsWith('/')
          ? directory
          : '${root.path}/$directory';
      final path = '$base/$name';
      if (isExecutable(path)) return path;
    }
    return null;
  }

  void requireCommands(Iterable<String> commands) {
    for (final command in commands) {
      if (executableOnPath(command) == null) {
        throw ToolException('Missing command: $command');
      }
    }
  }

  Future<Process> _start(
    String command,
    List<String> arguments, {
    Directory? directory,
    bool inheritStdio = false,
    bool cleanup = false,
  }) async {
    if (!cleanup) checkInterrupted();
    if (_active != null) throw StateError('A command is already running.');
    _cleaningUp = cleanup;
    final process = await Process.start(
      command.contains('/') ? command : executableOnPath(command) ?? command,
      arguments,
      workingDirectory: (directory ?? root).path,
      environment: environment,
      includeParentEnvironment: false,
      mode: inheritStdio
          ? ProcessStartMode.inheritStdio
          : ProcessStartMode.normal,
    );
    _active = process;
    // A signal may arrive while Process.start is awaiting the child PID.
    if (!cleanup && _signal != null) {
      _termination = _stopTree(process, _signal!);
    }
    return process;
  }

  Future<void> _finish({required bool cleanup}) async {
    final termination = _termination;
    if (!cleanup && termination != null) await termination;
    _active = null;
    _cleaningUp = false;
    if (!cleanup) checkInterrupted();
  }

  void _check(String command, int code, String message) {
    if (code != 0) {
      throw ToolException(
        '$command failed (exit $code)${message.isEmpty ? '.' : ': $message'}',
        code: code > 0 ? code : 128 - code,
      );
    }
  }

  Future<void> run(
    String command,
    List<String> arguments, {
    Directory? directory,
    bool interactive = false,
  }) async {
    final process = await _start(
      command,
      arguments,
      directory: directory,
      inheritStdio: interactive,
    );
    try {
      if (!interactive) {
        unawaited(process.stdin.close());
        await Future.wait<void>([
          _forward(process.stdout, stdout),
          _forward(process.stderr, stderr),
        ]);
      }
      _check(command, await process.exitCode, '');
    } on IOException {
      await _stopTree(process, ProcessSignal.sigterm);
      rethrow;
    } finally {
      await _finish(cleanup: false);
    }
  }

  Future<CommandResult> capture(
    String command,
    List<String> arguments, {
    Directory? directory,
    bool allowFailure = false,
    bool cleanup = false,
  }) async {
    final process = await _start(
      command,
      arguments,
      directory: directory,
      cleanup: cleanup,
    );
    try {
      unawaited(process.stdin.close());
      const output = Utf8Decoder(allowMalformed: true);
      final streams = await Future.wait<String>([
        output.bind(process.stdout).join(),
        output.bind(process.stderr).join(),
      ]);
      final code = await process.exitCode;
      if (!allowFailure) _check(command, code, streams[1].trim());
      return CommandResult(code, streams[0], streams[1]);
    } on IOException {
      await _stopTree(process, ProcessSignal.sigterm);
      rethrow;
    } finally {
      await _finish(cleanup: cleanup);
    }
  }

  Future<void> toFile(
    String command,
    List<String> arguments,
    File file, {
    Directory? directory,
  }) async {
    final process = await _start(command, arguments, directory: directory);
    final sink = file.openWrite();
    try {
      unawaited(process.stdin.close());
      await Future.wait<void>([
        sink.addStream(process.stdout),
        _forward(process.stderr, stderr),
      ]);
      _check(command, await process.exitCode, '');
    } on IOException {
      await _stopTree(process, ProcessSignal.sigterm);
      rethrow;
    } finally {
      try {
        await sink.close();
      } finally {
        await _finish(cleanup: false);
      }
    }
  }

  static Future<void> _forward(Stream<List<int>> stream, IOSink sink) async {
    await for (final bytes in stream) {
      sink.add(bytes);
      await sink.flush();
    }
  }
}

bool isExecutable(String path) {
  final stat = FileStat.statSync(path);
  return stat.type == FileSystemEntityType.file && (stat.mode & 0x49) != 0;
}

/// Entry points locate the checkout relative to their own file, not the shell's
/// current working directory, matching the original scripts.
Future<void> runTool(
  Future<void> Function(ToolProcess) action, {
  Map<String, String>? environment,
}) async {
  final root = Directory(
    Directory.fromUri(Platform.script.resolve('../'))
        .resolveSymbolicLinksSync(),
  );
  final runner = ToolProcess(root, environment: environment)..watchSignals();
  try {
    await action(runner);
    runner.checkInterrupted();
  } on ToolException catch (error) {
    stderr.writeln('Error: ${error.message}');
    exitCode = error.code;
  } on ProcessException catch (error) {
    stderr.writeln('Error: ${error.message} (${error.executable})');
    exitCode = 1;
  } on FileSystemException catch (error) {
    stderr.writeln('Error: $error');
    exitCode = 1;
  } finally {
    await runner.close();
    exitCode = runner.interruptionCode ?? exitCode;
  }
}
