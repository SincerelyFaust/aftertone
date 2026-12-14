import 'dart:io';

import 'files.dart';
import 'process.dart';
import 'validation.dart';

String androidSdk(Map<String, String> environment) {
  for (final name in ['ANDROID_HOME', 'ANDROID_SDK_ROOT']) {
    final value = environment[name];
    if (value != null && value.isNotEmpty) return value;
  }
  return '${environment['HOME'] ?? ''}/Library/Android/sdk';
}

Map<String, String> screenshotEnvironment(Map<String, String> environment) => {
  ...environment,
  'PATH':
      '${environment['PATH'] ?? ''}:${androidSdk(environment)}/platform-tools',
};

Future<void> validateAndroidSigning(ToolProcess process) async {
  final properties = fileIn(process.root, 'android/key.properties');
  if (!properties.existsSync()) {
    throw const ToolException('Missing android/key.properties. See BUILD.md.');
  }
  final ignored = await process.capture('git', [
    'check-ignore',
    '-q',
    'android/key.properties',
  ], allowFailure: true);
  if (ignored.exitCode != 0) {
    throw const ToolException(
      'android/key.properties must be ignored and untracked.',
    );
  }
  validateSigningProperties(properties.readAsStringSync());
}

String findApksigner(ToolProcess process) {
  final override = process.environment['APKSIGNER'];
  if (override != null && override.isNotEmpty) {
    final path = override.startsWith('/')
        ? override
        : '${process.root.path}/$override';
    if (isExecutable(path)) return path;
    throw const ToolException('APKSIGNER must point to an executable file.');
  }
  final onPath = process.executableOnPath('apksigner');
  if (onPath != null) return onPath;
  final tools = Directory('${androidSdk(process.environment)}/build-tools');
  if (tools.existsSync()) {
    // Match the old glob's lexicographic selection of the last executable.
    final candidates =
        tools
            .listSync()
            .map((entry) => '${entry.path}/apksigner')
            .where(isExecutable)
            .toList()
          ..sort();
    if (candidates.isNotEmpty) return candidates.last;
  }
  throw const ToolException(
    'Install Android SDK Build-Tools or set APKSIGNER to its executable path.',
  );
}

Future<void> verifyApk(ToolProcess process, String apksigner, File apk) async {
  final certificate = await process.capture(apksigner, [
    'verify',
    '--verbose',
    '--print-certs',
    apk.path,
  ]);
  stdout.writeln(certificate.stdout.trimRight());
  if (certificate.stderr.isNotEmpty) stderr.write(certificate.stderr);
  if (RegExp(
    'CN=Android Debug',
    caseSensitive: false,
  ).hasMatch('${certificate.stdout}\n${certificate.stderr}')) {
    throw const ToolException('Refusing to distribute a debug-signed APK.');
  }
}

String selectAndroidDevice(String output, String? requested) {
  final pattern = RegExp(
    r'^(emulator-[0-9]+)\s+device(?:\s|$)',
    multiLine: true,
  );
  final devices = pattern
      .allMatches(output)
      .map((match) => match.group(1)!)
      .toList();
  final device = requested == null || requested.isEmpty
      ? devices.join('\n')
      : requested;
  if (!RegExp(r'^emulator-[0-9]+$').hasMatch(device)) {
    throw const ToolException(
      'Boot one Android emulator or specify ANDROID_DEVICE=emulator-5554.',
    );
  }
  if (!devices.contains(device)) {
    throw const ToolException('Android emulator is not ready.');
  }
  return device;
}

class AndroidStatusBar {
  new(this.process, this.device);

  final ToolProcess process;
  final String device;
  String? _originalSetting;

  Future<void> _demo(List<String> arguments, {bool cleanup = false}) async {
    await process.capture(
      'adb',
      [
        '-s',
        device,
        'shell',
        'am',
        'broadcast',
        '-a',
        'com.android.systemui.demo',
        ...arguments,
      ],
      allowFailure: true,
      cleanup: cleanup,
    );
  }

  Future<void> prepare() async {
    final result = await process.capture('adb', [
      '-s',
      device,
      'shell',
      'settings',
      'get',
      'global',
      'sysui_demo_allowed',
    ]);
    _originalSetting = result.stdout.trim();
    await process.capture('adb', [
      '-s',
      device,
      'shell',
      'settings',
      'put',
      'global',
      'sysui_demo_allowed',
      '1',
    ], allowFailure: true);
    await _demo(['--es', 'command', 'enter']);
    await _demo(['--es', 'command', 'clock', '--es', 'hhmm', '0941']);
    await _demo([
      '--es',
      'command',
      'battery',
      '--es',
      'level',
      '100',
      '--es',
      'plugged',
      'false',
    ]);
    await _demo([
      '--es',
      'command',
      'network',
      '--es',
      'wifi',
      'show',
      '--es',
      'level',
      '4',
      '--es',
      'mobile',
      'show',
      '--es',
      'datatype',
      'none',
    ]);
    await _demo([
      '--es',
      'command',
      'notifications',
      '--es',
      'visible',
      'false',
    ]);
  }

  Future<void> restore() async {
    final original = _originalSetting;
    if (original == null) return;
    try {
      await _demo(['--es', 'command', 'exit'], cleanup: true);
    } finally {
      final result = await process.capture(
        'adb',
        [
          '-s',
          device,
          'shell',
          'settings',
          if (original.isEmpty || original == 'null') ...[
            'delete',
            'global',
            'sysui_demo_allowed',
          ] else ...[
            'put',
            'global',
            'sysui_demo_allowed',
            original,
          ],
        ],
        allowFailure: true,
        cleanup: true,
      );
      if (result.exitCode != 0) {
        stderr.writeln(
          'Warning: Could not restore Android status bar setting on $device.',
        );
      }
      _originalSetting = null;
    }
  }
}
