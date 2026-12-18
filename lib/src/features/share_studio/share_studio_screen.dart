import 'dart:typed_data';

import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/loading/app_loading.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/core/permissions/permission_feedback.dart';
import 'package:aftertone/src/core/providers/core_providers.dart';
import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_design.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_format.dart';
import 'package:aftertone/src/features/share_studio/models/share_action.dart';
import 'package:aftertone/src/features/share_studio/widgets/lyric_card.dart';
import 'package:aftertone/src/features/share_studio/widgets/share_options_sheet.dart';
import 'package:aftertone/src/features/share_studio/widgets/studio_action_bar.dart';
import 'package:aftertone/src/features/share_studio/widgets/studio_controls.dart';
import 'package:aftertone/src/features/share_studio/widgets/studio_preview.dart';
import 'package:aftertone/src/widgets/app_back_button.dart';
import 'package:aftertone/src/widgets/app_logotype.dart';
import 'package:aftertone/src/widgets/app_scroll_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class ShareStudioScreen extends ConsumerStatefulWidget {
  const new({super.key, required this.selection});
  final SavedLines selection;
  @override
  ConsumerState<ShareStudioScreen> createState() => _ShareStudioScreenState();
}

class _ShareStudioScreenState extends ConsumerState<ShareStudioScreen> {
  final GlobalKey<State<StatefulWidget>> _previewKey = GlobalKey();
  final GlobalKey<State<StatefulWidget>> _shareButtonKey = GlobalKey();
  final GlobalKey<State<StatefulWidget>> _moreButtonKey = GlobalKey();
  final _scrollController = ScrollController();
  LyricCardDesign _design = const LyricCardDesign();
  double _maxFontSize = LyricCard.maxFontSize;
  ShareAction? _activeAction;

  bool get _sharing => _activeAction != null;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Widget _buildCard({ValueChanged<double>? onMaxFontSizeChanged}) => LyricCard(
    selection: widget.selection,
    palette: _design.palette,
    layout: _design.layout,
    fontSize: _design.fontSize,
    includeAlbum: _design.includeAlbum,
    bold: _design.bold,
    italic: _design.italic,
    underline: _design.underline,
    strikethrough: _design.strikethrough,
    onMaxFontSizeChanged: onMaxFontSizeChanged,
  );

  void _updateMaxFontSize(double value) {
    if (!mounted || _maxFontSize == value) return;
    setState(() => _maxFontSize = value);
  }

  Future<Uint8List> _renderCard() async {
    final brightness = ThemeData.estimateBrightnessForColor(
      _design.palette.background,
    );
    await precacheImage(AppLogotype.imageFor(brightness), context);
    if (!mounted) throw StateError('Share studio is unavailable');
    // Short viewports use a scrolling preview. Make it visible for capture.
    if (_scrollController.hasClients && !StudioPreview.isPinned(_previewKey)) {
      _scrollController.jumpTo(0);
    }
    return await ref
        .read(widgetImageRendererProvider)
        .capturePng(_previewKey, pixelRatio: LyricCardFormat.exportScale);
  }

  Future<void> _expandPreview() async {
    await showDialog<void>(
      context: context,
      useSafeArea: false,
      builder: (context) =>
          StudioFullscreenPreview(format: _design.format, card: _buildCard()),
    );
  }

  Future<void> _openShareSheet() async {
    if (_sharing) return;
    final action = await showModalBottomSheet<ShareAction>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => const ShareOptionsSheet(),
    );
    if (!mounted || action == null) return;
    await _share(action);
  }

  Future<void> _share(ShareAction action) async {
    if (_sharing) return;
    final anchor = action == ShareAction.text
        ? _moreButtonKey
        : _shareButtonKey;
    final box = anchor.currentContext?.findRenderObject() as RenderBox?;
    final origin = box == null || !box.hasSize
        ? null
        : box.localToGlobal(Offset.zero) & box.size;
    setState(() => _activeAction = action);
    try {
      switch (action) {
        case ShareAction.copy:
          await ref
              .read(clipboardServiceProvider)
              .copyText(widget.selection.text);
          if (mounted) {
            context.showSuccessMessage(
              context.t.shareStudio.feedback.copiedLyrics,
            );
          }
        case ShareAction.text:
          final selection = widget.selection;
          final text =
              '${selection.text}\n\n— ${selection.song.trackName}, '
              '${selection.song.artistName}\nAftertone';
          await ref.read(shareServiceProvider).shareText(text, origin: origin);
        case ShareAction.image:
          final imageBytes = await AppLoading.run(_renderCard);
          if (!mounted) return;
          await ref
              .read(shareServiceProvider)
              .shareImage(imageBytes, name: 'aftertone.png', origin: origin);
        case ShareAction.save:
          final gallery = ref.read(galleryServiceProvider);
          final permissions = ref.read(appPermissionServiceProvider);
          final t = context.t.shareStudio;
          final access = await requestPermissionWithFeedback(
            context,
            request: gallery.requestAccess,
            openSettings: permissions.openSettings,
            copy: PermissionFeedbackCopy(
              deniedMessage: t.feedback.imageSaveError,
              blockedTitle: t.actions.saveImage,
              blockedMessage: t.feedback.imageSaveError,
            ),
          );
          if (!mounted || !access) return;
          await AppLoading.run(() async {
            final imageBytes = await _renderCard();
            if (!mounted) return;
            await gallery.saveImage(imageBytes);
          });
          if (mounted) {
            context.showSuccessMessage(
              context.t.shareStudio.feedback.imageSaved,
            );
          }
      }
    } on Object {
      if (mounted) {
        context.showErrorMessage(
          action == ShareAction.save
              ? context.t.shareStudio.feedback.imageSaveError
              : context.t.shareStudio.feedback.shareError,
        );
      }
    } finally {
      if (mounted) setState(() => _activeAction = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.shareStudio;
    return PopScope<Object?>(
      canPop: !_sharing,
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) {
            return AppScrollView(
              appBar: SliverAppBar(
                primary: false,
                pinned: true,
                leading: AppBackButton(
                  fallbackPath: '/library',
                  enabled: !_sharing,
                ),
                titleSpacing: 8,
                title: Text(t.title),
                actions: [
                  IconButton(
                    tooltip: t.preview.expand,
                    onPressed: _sharing ? null : _expandPreview,
                    icon: const Icon(Icons.fullscreen_rounded),
                  ),
                ],
              ),
              controller: _scrollController,
              slivers: [
                StudioPreview(
                  format: _design.format,
                  maxHeight: constraints.maxHeight,
                  previewKey: _previewKey,
                  card: _buildCard(onMaxFontSizeChanged: _updateMaxFontSize),
                ),
                StudioControls(
                  design: _design,
                  maxFontSize: _maxFontSize,
                  hasAlbum: widget.selection.song.albumName.trim().isNotEmpty,
                  disabled: _sharing,
                  onChanged: (design) => setState(() => _design = design),
                ),
              ],
            );
          },
        ),
        bottomNavigationBar: StudioActionBar(
          shareButtonKey: _shareButtonKey,
          moreButtonKey: _moreButtonKey,
          activeAction: _activeAction,
          onShare: () => _share(ShareAction.image),
          onSave: () => _share(ShareAction.save),
          onMore: _openShareSheet,
        ),
      ),
    );
  }
}
