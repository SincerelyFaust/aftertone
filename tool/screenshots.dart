import 'dart:io';

import 'src/android.dart';
import 'src/cli.dart';
import 'src/files.dart';
import 'src/ios.dart';
import 'src/process.dart';
import 'src/screenshot_files.dart';
import 'src/screenshot_options.dart';

const _target = 'tool/screenshots/main.dart';
const _separator =
    '============================================================';

Future<void> main(List<String> arguments) => runCli(
  arguments,
  usage: screenshotUsage,
  parser: cliParser()
    ..addOption(
      'platform',
      abbr: 'p',
      allowed: ['all', 'android', 'ios'],
      defaultsTo: 'all',
      help: 'Target platform.',
    )
    ..addOption(
      'theme',
      abbr: 't',
      allowed: ['all', 'light', 'dark'],
      defaultsTo: 'all',
      help: 'Application theme.',
    )
    ..addOption(
      'language',
      abbr: 'l',
      allowed: ['en_GB', 'hr_HR', 'all'],
      defaultsTo: 'en_GB',
      help: 'Application language.',
    ),
  action: (arguments) async {
    final options = ScreenshotOptions.parse(
      platform: arguments.option('platform')!,
      theme: arguments.option('theme')!,
      language: arguments.option('language')!,
    );
    await runTool(
      (process) => captureScreenshots(process, options),
      environment: screenshotEnvironment(Platform.environment),
    );
  },
);

Future<void> captureScreenshots(
  ToolProcess process,
  ScreenshotOptions options,
) async {
  process.requireCommands(['fvm', 'maestro']);
  final flow = fileIn(process.root, 'tool/screenshots/capture.yaml');
  if (!fileIn(process.root, _target).existsSync() || !flow.existsSync()) {
    throw const ToolException('Screenshot tooling is missing.');
  }
  // Select all devices up front, before installing anything. Only dedicated
  // booted simulators and emulators are eligible, never physical devices.
  final devices = <CapturePlatform, String>{};
  for (final platform in options.platforms) {
    switch (platform) {
      case CapturePlatform.android:
        process.requireCommands(['adb']);
        final result = await process.capture('adb', ['devices']);
        devices[platform] = selectAndroidDevice(
          result.stdout,
          process.environment['ANDROID_DEVICE'],
        );
      case CapturePlatform.ios:
        requireMacOS('iOS capture requires macOS and Xcode.');
        process.requireCommands(['xcrun']);
        final result = await process.capture('xcrun', [
          'simctl',
          'list',
          'devices',
          'booted',
        ]);
        devices[platform] = selectIosDevice(
          result.stdout,
          process.environment['IOS_DEVICE'],
        );
    }
  }
  stdout
    ..writeln('Capture installs a debug-only demo app with the normal app ID.')
    ..writeln(
      'Use dedicated screenshot emulators/simulators, '
      'not a personal development device.',
    )
    ..writeln(
      'The script does not clear or uninstall apps. '
      'Existing signed installs may prevent installation.',
    );

  // Keep raw capture files outside build/ because Flutter can erase it.
  final work = Directory.systemTemp.createTempSync('aftertone-screenshots.');
  final output = directoryIn(process.root, 'build/screenshots');
  try {
    stdout.writeln('\nPreparing Flutter SDK...');
    await process.run('fvm', ['install']);
    stdout.writeln('\nResolving Flutter dependencies...');
    await process.run('fvm', ['flutter', 'pub', 'get']);
    for (final platform in options.platforms) {
      for (final theme in options.themes) {
        for (final language in options.languages) {
          await _capture(
            process,
            work,
            output,
            flow,
            platform,
            theme,
            language,
            devices[platform]!,
          );
        }
      }
    }
    stdout
      ..writeln('\n$_separator')
      ..writeln('Capture complete.')
      ..writeln('Screenshots saved under ${output.path}')
      ..writeln(_separator);
  } finally {
    deleteDirectory(work);
  }
}

Future<void> _capture(
  ToolProcess process,
  Directory work,
  Directory outputRoot,
  File flow,
  CapturePlatform platform,
  CaptureTheme theme,
  CaptureLanguage language,
  String device,
) async {
  final defines = [
    '--dart-define=AFTERTONE_SCREENSHOT_THEME=${theme.name}',
    '--dart-define=AFTERTONE_SCREENSHOT_LANGUAGE=${language.code}',
  ];
  stdout
    ..writeln('\n$_separator')
    ..writeln('Capturing ${platform.name} / ${theme.name} / ${language.code}')
    ..writeln(_separator);
  switch (platform) {
    case CapturePlatform.android:
      stdout.writeln('\nBuilding Android application...');
      await process.run('fvm', [
        'flutter',
        'build',
        'apk',
        '--debug',
        '--target',
        _target,
        ...defines,
      ]);
      stdout.writeln('\nInstalling application on $device...');
      await process.run('adb', [
        '-s',
        device,
        'install',
        '-r',
        fileIn(
          process.root,
          'build/app/outputs/flutter-apk/app-debug.apk',
        ).path,
      ]);
    case CapturePlatform.ios:
      stdout.writeln('\nBuilding iOS application...');
      await process.run('fvm', [
        'flutter',
        'build',
        'ios',
        '--simulator',
        '--debug',
        '--target',
        _target,
        ...defines,
      ]);
      stdout.writeln('\nInstalling application on $device...');
      await process.run('xcrun', [
        'simctl',
        'install',
        device,
        directoryIn(process.root, 'build/ios/iphonesimulator/Runner.app').path,
      ]);
  }

  final raw = directoryIn(
    work,
    '${platform.name}-${theme.name}-${language.code}-raw',
  )..createSync();
  final output = directoryIn(
    outputRoot,
    '${platform.name}/${theme.name}/${language.code}',
  )..createSync(recursive: true);
  final marker = fileIn(output, '.capture-complete');
  if (marker.existsSync()) marker.deleteSync();
  final android = platform == CapturePlatform.android
      ? AndroidStatusBar(process, device)
      : null;
  final ios = platform == CapturePlatform.ios
      ? IosStatusBar(process, device)
      : null;
  try {
    try {
      stdout.writeln('\nPreparing status bar...');
      if (android != null) await android.prepare();
      if (ios != null) await ios.prepare();
      stdout.writeln('\nRunning screenshot capture flow...\n');
      await process.run('maestro', [
        '--no-ansi',
        '--device=$device',
        'test',
        '--test-output-dir=${raw.path}',
        '--debug-output=${raw.path}',
        flow.path,
      ]);
    } finally {
      stdout.writeln('\nRestoring status bar...');
      if (android != null) await android.restore();
      if (ios != null) await ios.restore();
    }
    process.checkInterrupted();
    // Stage on the same filesystem as output to allow a directory swap. Copy
    // earlier diagnostics and any additional local files before replacing it.
    final stage = output.parent.createTempSync('.capture.');
    try {
      copyDirectory(output, stage);
      stdout.writeln('\nValidating captured screenshots...');
      validateScreenshots(raw, stage, output);
      fileIn(stage, '.capture-complete').createSync();
      process.checkInterrupted();
      stdout.writeln('\nSaving screenshots...');
      replaceDirectory(stage, output);
      stdout.writeln(
        '\nSaved ${screenshotNames.length} screenshots to ${output.path}',
      );
    } finally {
      deleteDirectory(stage);
    }
  } on Object catch (error) {
    // Keep diagnostics on failed, interrupted or invalid captures, not just
    // Maestro failures. Earlier screenshots remain available without a marker.
    preserveDiagnostics(raw, output);
    throw ToolException(
      'Capture failed. See ${output.path}/diagnostics.\n$error',
      code: process.interruptionCode ?? 1,
    );
  }
}
