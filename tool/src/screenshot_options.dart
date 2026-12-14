import 'process.dart';

enum CapturePlatform { android, ios }

enum CaptureTheme { light, dark }

enum CaptureLanguage {
  english('en_GB'),
  croatian('hr_HR');

  new(this.code);

  final String code;
}

const screenshotUsage = '''
Usage: fvm dart run tool/screenshots.dart [options] [platform] [theme] [language]

Capture promotional screenshots on booted emulators or simulators.
Requires FVM, Maestro and an internet connection for the song fixtures.
Physical devices are not supported. Output is saved to build/screenshots/.

Arguments:
  platform  Positional alternative to --platform.
  theme     Positional alternative to --theme.
  language  Positional alternative to --language.

Environment:
  ANDROID_DEVICE  Booted Android emulator serial.
  IOS_DEVICE      Booted iOS simulator UUID.
  Specify the device when multiple devices of that platform are booted.

Examples:
  fvm dart run tool/screenshots.dart --platform ios --theme dark
  fvm dart run tool/screenshots.dart ios dark en_GB''';

class ScreenshotOptions {
  new _(this.platforms, this.themes, this.languages);

  factory parse(List<String> arguments) {
    if (arguments.length > 3) {
      throw const ToolException('Expected at most 3 positional arguments.');
    }
    String argument(int index, String fallback) =>
        arguments.length <= index || arguments[index].isEmpty
        ? fallback
        : arguments[index];
    final platforms = switch (argument(0, 'all')) {
      'all' => CapturePlatform.values,
      'android' => [CapturePlatform.android],
      'ios' => [CapturePlatform.ios],
      _ => throw const ToolException(
        'Invalid platform. Expected all, android or ios.',
      ),
    };
    final themes = switch (argument(1, 'all')) {
      'all' => CaptureTheme.values,
      'light' => [CaptureTheme.light],
      'dark' => [CaptureTheme.dark],
      _ => throw const ToolException(
        'Invalid theme. Expected all, light or dark.',
      ),
    };
    final languages = switch (argument(2, 'en_GB')) {
      'all' => CaptureLanguage.values,
      'en_GB' => [CaptureLanguage.english],
      'hr_HR' => [CaptureLanguage.croatian],
      _ => throw const ToolException(
        'Invalid language. Expected en_GB, hr_HR or all.',
      ),
    };
    return ScreenshotOptions._(
      List.unmodifiable(platforms),
      List.unmodifiable(themes),
      List.unmodifiable(languages),
    );
  }

  final List<CapturePlatform> platforms;
  final List<CaptureTheme> themes;
  final List<CaptureLanguage> languages;
}
