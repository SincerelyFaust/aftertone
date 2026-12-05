import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/share_studio/extensions/lyric_card_format_extensions.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_format.dart';
import 'package:aftertone/src/features/share_studio/models/share_selection.dart';
import 'package:aftertone/src/widgets/app_scroll_edge_fade.dart';
import 'package:material_ui/material_ui.dart';

class ShareOptionsSheet extends StatelessWidget {
  const new({super.key, required this.format});

  final LyricCardFormat format;

  @override
  Widget build(BuildContext context) {
    final t = context.t.lyrics;
    return SafeArea(
      child: AppScrollEdgeFade(
        fadeBottom: true,
        child: SingleChildScrollView(
          physics: const ScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    t.shareOptions,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                const SizedBox(height: 8),
                for (final option in LyricCardFormat.values)
                  ListTile(
                    leading: Icon(option.icon),
                    title: Text('${t.shareImage} · ${option.label(context)}'),
                    subtitle: Text(
                      '${option.exportWidth} × ${option.exportHeight}',
                    ),
                    trailing: format == option ? const Icon(Icons.check) : null,
                    onTap: () => Navigator.pop<ShareSelection>(context, (
                      ShareAction.image,
                      option,
                    )),
                  ),
                ListTile(
                  leading: const Icon(Icons.download_outlined),
                  title: Text(t.saveImage),
                  onTap: () => Navigator.pop<ShareSelection>(context, (
                    ShareAction.save,
                    null,
                  )),
                ),
                ListTile(
                  leading: const Icon(Icons.copy_rounded),
                  title: Text(t.copyLyrics),
                  onTap: () => Navigator.pop<ShareSelection>(context, (
                    ShareAction.copy,
                    null,
                  )),
                ),
                ListTile(
                  leading: const Icon(Icons.text_fields_rounded),
                  title: Text(t.shareText),
                  onTap: () => Navigator.pop<ShareSelection>(context, (
                    ShareAction.text,
                    null,
                  )),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
