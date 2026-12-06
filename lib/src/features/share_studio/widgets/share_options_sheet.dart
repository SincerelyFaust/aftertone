import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/share_studio/models/share_action.dart';
import 'package:material_ui/material_ui.dart';

/// Secondary, text-only actions. Image actions use the current preview.
class ShareOptionsSheet extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t.lyrics;
    return SafeArea(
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
              ListTile(
                leading: const Icon(Icons.copy_rounded),
                title: Text(t.copyLyrics),
                onTap: () =>
                    Navigator.pop<ShareAction>(context, ShareAction.copy),
              ),
              ListTile(
                leading: const Icon(Icons.text_fields_rounded),
                title: Text(t.shareText),
                onTap: () =>
                    Navigator.pop<ShareAction>(context, ShareAction.text),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
