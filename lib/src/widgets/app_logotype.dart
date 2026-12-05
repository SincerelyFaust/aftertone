import 'package:material_ui/material_ui.dart';

/// Uses the original wordmark outlines, including the fixed lime dot.
/// A separate light-surface asset provides contrast without tinting the logo.
class AppLogotype extends StatelessWidget {
  const new({super.key, required this.height, this.backgroundBrightness});

  final double height;
  final Brightness? backgroundBrightness;

  static AssetImage imageFor(Brightness brightness) =>
      brightness == Brightness.dark
          ? const AssetImage('assets/branding/aftertone-logotype-dark.png')
          : const AssetImage('assets/branding/aftertone-logotype-light.png');

  @override
  Widget build(BuildContext context) {
    final brightness = backgroundBrightness ?? Theme.of(context).brightness;
    return Image(
      image: imageFor(brightness),
      width: height * (874 / 148),
      height: height,
      fit: BoxFit.contain,
      alignment: Alignment.centerLeft,
      semanticLabel: 'Aftertone',
    );
  }
}
