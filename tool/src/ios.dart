import 'dart:io';

import 'files.dart';
import 'process.dart';
import 'release_info.dart';

void requireMacOS(String message) {
  if (!Platform.isMacOS) throw ToolException(message);
}

Future<void> verifyIosBundle(
  ToolProcess process,
  Directory app,
  ReleaseInfo info,
) async {
  final plist = fileIn(app, 'Info.plist');
  for (final (key, value, description) in [
    ('CFBundleShortVersionString', info.version, 'version'),
    ('CFBundleVersion', info.buildNumber, 'build number'),
    ('CFBundleIdentifier', appId, 'bundle identifier'),
  ]) {
    final result = await process.capture('/usr/libexec/PlistBuddy', [
      '-c',
      'Print $key',
      plist.path,
    ]);
    if (result.stdout.trimRight() != value) {
      throw ToolException('Unexpected iOS $description.');
    }
  }
}

Future<void> packageIpa(
  ToolProcess process,
  Directory app,
  Directory stage,
) async {
  final payload = directoryIn(stage, 'Payload')..createSync();
  await process.run('ditto', [app.path, '${payload.path}/Runner.app']);
  final ipa = fileIn(stage, 'Aftertone.ipa');
  await process.run('ditto', [
    '-c',
    '-k',
    '--norsrc',
    '--keepParent',
    payload.path,
    ipa.path,
  ]);
  deleteDirectory(payload);
  await process.run('unzip', ['-tq', ipa.path]);
}

String selectIosDevice(String output, String? requested) {
  final pattern = RegExp(r'\(([0-9A-Fa-f-]{36})\) \(Booted\)');
  final devices = pattern
      .allMatches(output)
      .map((match) => match.group(1)!)
      .toList();
  final device = requested == null || requested.isEmpty
      ? devices.join('\n')
      : requested;
  if (!RegExp(r'^[0-9A-Fa-f-]{36}$').hasMatch(device)) {
    throw const ToolException(
      'Boot one iOS simulator or specify IOS_DEVICE with its UUID.',
    );
  }
  if (!devices.contains(device)) {
    throw const ToolException('iOS simulator is not booted.');
  }
  return device;
}

class IosStatusBar {
  new(this.process, this.device);

  final ToolProcess process;
  final String device;
  bool _active = false;

  Future<void> prepare() async {
    _active = true;
    await process.run('xcrun', [
      'simctl',
      'status_bar',
      device,
      'override',
      '--time',
      '9:41',
      '--dataNetwork',
      'wifi',
      '--wifiMode',
      'active',
      '--wifiBars',
      '3',
      '--cellularMode',
      'active',
      '--cellularBars',
      '4',
      '--batteryState',
      'discharging',
      '--batteryLevel',
      '100',
    ]);
  }

  Future<void> restore() async {
    if (!_active) return;
    final result = await process.capture(
      'xcrun',
      ['simctl', 'status_bar', device, 'clear'],
      allowFailure: true,
      cleanup: true,
    );
    if (result.exitCode != 0) {
      stderr.writeln(
        'Warning: Could not clear iOS status bar overrides on $device.',
      );
    }
    _active = false;
  }
}
