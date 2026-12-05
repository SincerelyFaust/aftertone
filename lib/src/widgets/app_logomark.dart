import 'package:material_ui/material_ui.dart';

/// The original Aftertone logomark, without theme-dependent tinting.
class AppLogomark extends StatelessWidget {
  const new({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/branding/aftertone-logomark.png',
    width: size,
    height: size,
    fit: BoxFit.contain,
    excludeFromSemantics: true,
  );
}
