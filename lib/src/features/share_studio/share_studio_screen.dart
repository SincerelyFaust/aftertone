import 'dart:typed_data';

import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/loading/app_loading.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/core/permissions/permission_feedback.dart';
import 'package:aftertone/src/core/providers/core_providers.dart';
import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:aftertone/src/features/share_studio/extensions/lyric_card_format_extensions.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_format.dart';
import 'package:aftertone/src/features/share_studio/models/share_selection.dart';
import 'package:aftertone/src/features/share_studio/providers/share_studio_providers.dart';
import 'package:aftertone/src/features/share_studio/widgets/lyric_card.dart';
import 'package:aftertone/src/features/share_studio/widgets/share_options_sheet.dart';
import 'package:aftertone/src/widgets/app_activity_indicator.dart';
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
  final _scrollController = ScrollController();
  static const _palettes = [
    (Color(0xFF151617), Color(0xFFC5F36B), Color(0xFFF8F8F3)),
    (Color(0xFF30233D), Color(0xFFEACDFF), Color(0xFFFFF3FF)),
    (Color(0xFFF0E6D5), Color(0xFF874C38), Color(0xFF392A25)),
    (Color(0xFF153D3D), Color(0xFF92E1D2), Color(0xFFF2FFFD)),
  ];
  int _palette = 0;
  LyricCardFormat _format = LyricCardFormat.square;
  double _font = 21;
  bool _sharing = false;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<Uint8List> _renderCard() async {
    final brightness = ThemeData.estimateBrightnessForColor(
      _palettes[_palette].$1,
    );
    await precacheImage(AppLogotype.imageFor(brightness), context);
    if (!mounted) throw StateError('Share studio is unavailable');
    // Scrolling and preview visibility belong to the screen, not the renderer.
    if (_scrollController.hasClients) _scrollController.jumpTo(0);
    return await ref
        .read(widgetImageRendererProvider)
        .capturePng(_previewKey, pixelRatio: LyricCardFormat.exportScale);
  }

  Future<void> _openShareSheet() async {
    if (_sharing) return;
    final action = await showModalBottomSheet<ShareSelection>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => ShareOptionsSheet(format: _format),
    );
    if (!mounted || action == null) return;
    await _share(action.$1, format: action.$2);
  }

  Future<void> _share(ShareAction action, {LyricCardFormat? format}) async {
    if (_sharing) return;
    final box = context.findRenderObject() as RenderBox?;
    final origin = box == null || !box.hasSize
        ? null
        : box.localToGlobal(Offset.zero) & box.size;
    setState(() {
      _sharing = true;
      if (format != null) _format = format;
    });
    final service = ref.read(shareServiceProvider);
    try {
      switch (action) {
        case ShareAction.copy:
          await service.copyLyrics(widget.selection.text);
          if (mounted) context.showMessage(context.t.lyrics.copiedLyrics);
        case ShareAction.text:
          await service.shareSelection(widget.selection, origin: origin);
        case ShareAction.image:
          final imageBytes = await AppLoading.run(_renderCard);
          if (!mounted) return;
          await service.shareImage(imageBytes, origin: origin);
        case ShareAction.save:
          final t = context.t.lyrics;
          final access = await requestPermissionWithFeedback(
            context,
            request: service.requestGalleryAccess,
            openSettings: service.openSettings,
            copy: PermissionFeedbackCopy(
              deniedMessage: t.imageSaveError,
              blockedTitle: t.saveImage,
              blockedMessage: t.imageSaveError,
            ),
          );
          if (!mounted || !access) return;
          await AppLoading.run(() async {
            final galleryBytes = await _renderCard();
            if (!mounted) return;
            await service.saveImage(galleryBytes);
          });
          if (mounted) context.showMessage(context.t.lyrics.imageSaved);
      }
    } on Object {
      if (mounted) {
        context.showMessage(
          action == ShareAction.save
              ? context.t.lyrics.imageSaveError
              : context.t.lyrics.shareError,
        );
      }
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.lyrics;
    final (background, accent, foreground) = _palettes[_palette];
    final selection = widget.selection;
    return Scaffold(
      body: AppScrollView(
        appBar: SliverAppBar(
          primary: false,
          leading: const AppBackButton(fallbackPath: '/library'),
          titleSpacing: 8,
          title: Text(t.studio),
        ),
        controller: _scrollController,
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList.list(
              children: [
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 340),
                    child: AspectRatio(
                      aspectRatio: _format.aspectRatio,
                      child: FittedBox(
                        child: RepaintBoundary(
                          key: _previewKey,
                          child: SizedBox(
                            width: LyricCardFormat.logicalWidth,
                            height: _format.logicalHeight,
                            child: LyricCard(
                              selection: selection,
                              background: background,
                              accent: accent,
                              foreground: foreground,
                              fontSize: _font,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(t.palette, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  children: [
                    for (var index = 0; index < _palettes.length; index++)
                      ChoiceChip(
                        label: SizedBox(
                          width: 25,
                          height: 25,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: _palettes[index].$1,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: _palettes[index].$2,
                                width: 3,
                              ),
                            ),
                          ),
                        ),
                        selected: _palette == index,
                        onSelected: _sharing
                            ? null
                            : (_) => setState(() => _palette = index),
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(t.format, style: Theme.of(context).textTheme.titleMedium),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final format in LyricCardFormat.values)
                      ChoiceChip(
                        label: Text(format.label(context)),
                        selected: _format == format,
                        onSelected: _sharing
                            ? null
                            : (_) => setState(() => _format = format),
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  t.fontSize,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                SizedBox(
                  width: double.infinity,
                  child: Slider(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    value: _font,
                    min: 16,
                    max: 32,
                    onChanged: _sharing
                        ? null
                        : (value) => setState(() => _font = value),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Divider(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: FilledButton.icon(
                onPressed: _sharing ? null : _openShareSheet,
                icon: _sharing
                    ? const AppActivityIndicator(size: 18)
                    : const Icon(Icons.ios_share),
                label: Text(
                  _sharing ? context.t.common.loading : t.shareOptions,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
