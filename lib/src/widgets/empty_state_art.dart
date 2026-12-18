import 'package:aftertone/src/theme/brand_colors.dart';
import 'package:material_ui/material_ui.dart';

/// A record peeking out of its sleeve, sized for a section or a full screen.
class EmptyStateArt extends StatelessWidget {
  const new({super.key, required this.icon, this.width = 144});

  final IconData icon;
  final double width;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ExcludeSemantics(
      child: SizedBox(
        width: width,
        child: FittedBox(
          child: SizedBox(
            width: 144,
            height: 104,
            child: Stack(
              children: [
                const Positioned(right: 6, top: 9, child: _Vinyl()),
                Positioned(
                  left: 14,
                  top: 17,
                  child: Transform.rotate(
                    angle: -.14,
                    child: _Sleeve(icon: icon),
                  ),
                ),
                Positioned(
                  left: 2,
                  top: 3,
                  child: Icon(
                    Icons.star_rounded,
                    size: 15,
                    color: scheme.primary,
                  ),
                ),
                Positioned(
                  right: 14,
                  bottom: 6,
                  child: Icon(
                    Icons.auto_awesome_rounded,
                    size: 18,
                    color: scheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Vinyl extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Container(
    width: 80,
    height: 80,
    decoration: BoxDecoration(
      color: BrandColors.ink,
      shape: BoxShape.circle,
      border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
    ),
    child: Stack(
      alignment: Alignment.center,
      children: [
        for (final diameter in const [68.0, 58.0, 48.0, 38.0])
          Container(
            width: diameter,
            height: diameter,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white24),
            ),
          ),
        const CircleAvatar(
          radius: 14,
          backgroundColor: BrandColors.lime,
          child: CircleAvatar(radius: 3, backgroundColor: BrandColors.ink),
        ),
      ],
    ),
  );
}

class _Sleeve extends StatelessWidget {
  const new({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
    width: 76,
    height: 76,
    decoration: BoxDecoration(
      color: BrandColors.lime,
      borderRadius: BorderRadius.circular(9),
      border: Border.all(color: BrandColors.ink.withValues(alpha: .18)),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 36, color: BrandColors.ink),
        const SizedBox(height: 5),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (final height in const [4.0, 8.0, 12.0, 6.0, 10.0, 7.0, 4.0])
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 1.5),
                width: 3,
                height: height,
                decoration: BoxDecoration(
                  color: BrandColors.ink,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
          ],
        ),
      ],
    ),
  );
}
