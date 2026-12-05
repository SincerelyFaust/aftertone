import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:aftertone/src/widgets/app_logotype.dart';
import 'package:material_ui/material_ui.dart';

/// Card layout is independent of the screen width and export scale.
class LyricCard extends StatelessWidget {
  const new({
    super.key,
    required this.selection,
    required this.background,
    required this.accent,
    required this.foreground,
    required this.fontSize,
  });

  final SavedLines selection;
  final Color background;
  final Color accent;
  final Color foreground;
  final double fontSize;

  @override
  Widget build(BuildContext context) => MediaQuery.withNoTextScaling(
    child: ColoredBox(
      color: background,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.format_quote_rounded, color: accent, size: 32),
            const SizedBox(height: 10),
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: 312,
                    child: Text(
                      selection.text,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: foreground,
                        fontSize: fontSize,
                        fontWeight: FontWeight.w700,
                        height: 1.25,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              selection.song.trackName,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: foreground, fontWeight: FontWeight.w700),
            ),
            Text(
              selection.song.artistName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: foreground.withValues(alpha: .75),
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 10),
            AppLogotype(
              height: 14,
              backgroundBrightness: ThemeData.estimateBrightnessForColor(
                background,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
