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
Usage:
  fvm dart run tool/screenshots.dart [all|android|ios] [all|light|dark] [en_GB|hr_HR|all]

Capture defaults to both platforms, both themes, and English (UK).
Boot dedicated virtual devices first. Set ANDROID_DEVICE and/or IOS_DEVICE
when more than one device of that platform is running. Physical devices are
not supported. Screenshots are saved to build/screenshots/.''';

class ScreenshotOptions {
  new _(this.platforms, this.themes, this.languages);

  factory parse(List<String> arguments) {
    if (arguments.length > 3) throw const ToolException(screenshotUsage);
    String argument(int index, String fallback) =>
        arguments.length <= index || arguments[index].isEmpty
        ? fallback
        : arguments[index];
    final platforms = switch (argument(0, 'all')) {
      'all' => CapturePlatform.values,
      'android' => [CapturePlatform.android],
      'ios' => [CapturePlatform.ios],
      _ => throw const ToolException(screenshotUsage),
    };
    final themes = switch (argument(1, 'all')) {
      'all' => CaptureTheme.values,
      'light' => [CaptureTheme.light],
      'dark' => [CaptureTheme.dark],
      _ => throw const ToolException(screenshotUsage),
    };
    final languages = switch (argument(2, 'en_GB')) {
      'all' => CaptureLanguage.values,
      'en_GB' => [CaptureLanguage.english],
      'hr_HR' => [CaptureLanguage.croatian],
      _ => throw const ToolException(screenshotUsage),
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
