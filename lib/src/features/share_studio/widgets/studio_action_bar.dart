import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/share_studio/models/share_action.dart';
import 'package:aftertone/src/widgets/app_activity_indicator.dart';
import 'package:material_ui/material_ui.dart';

/// Fixed editor actions, with feedback on the action that is actually running.
class StudioActionBar extends StatelessWidget {
  const new({
    super.key,
    required this.shareButtonKey,
    required this.moreButtonKey,
    required this.activeAction,
    required this.onShare,
    required this.onSave,
    required this.onMore,
  });

  final GlobalKey<State<StatefulWidget>> shareButtonKey;
  final GlobalKey<State<StatefulWidget>> moreButtonKey;
  final ShareAction? activeAction;
  final VoidCallback onShare;
  final VoidCallback onSave;
  final VoidCallback onMore;

  bool get _busy => activeAction != null;
  bool get _sharingImage => activeAction == ShareAction.image;
  bool get _savingImage => activeAction == ShareAction.save;
  bool get _sharingText =>
      activeAction == ShareAction.text || activeAction == ShareAction.copy;

  @override
  Widget build(BuildContext context) {
    final t = context.t.shareStudio;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(),
        SafeArea(
          top: false,
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 580),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        key: shareButtonKey,
                        onPressed: _busy ? null : onShare,
                        icon: _sharingImage
                            ? const AppActivityIndicator(size: 18)
                            : const Icon(Icons.ios_share),
                        label: Text(
                          _sharingImage
                              ? context.t.common.loading
                              : t.actions.shareImage,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      tooltip: t.actions.saveImage,
                      onPressed: _busy ? null : onSave,
                      icon: _savingImage
                          ? const AppActivityIndicator(size: 18)
                          : const Icon(Icons.download_outlined),
                    ),
                    const SizedBox(width: 4),
                    IconButton(
                      key: moreButtonKey,
                      tooltip: t.actions.more,
                      onPressed: _busy ? null : onMore,
                      icon: _sharingText
                          ? const AppActivityIndicator(size: 18)
                          : const Icon(Icons.more_horiz_rounded),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
