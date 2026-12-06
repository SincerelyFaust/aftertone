import 'dart:typed_data';

import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/loading/app_loading.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/core/permissions/permission_feedback.dart';
import 'package:aftertone/src/core/providers/core_providers.dart';
import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:aftertone/src/features/share_studio/extensions/lyric_card_format_extensions.dart';
import 'package:aftertone/src/features/share_studio/extensions/lyric_card_layout_extensions.dart';
import 'package:aftertone/src/features/share_studio/extensions/lyric_card_palette_extensions.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_format.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_layout.dart';
import 'package:aftertone/src/features/share_studio/models/lyric_card_palette.dart';
import 'package:aftertone/src/features/share_studio/models/share_action.dart';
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
  final GlobalKey<State<StatefulWidget>> _shareKey = GlobalKey();
  final GlobalKey<State<StatefulWidget>> _moreKey = GlobalKey();
  final _scrollController = ScrollController();
  LyricCardPalette _palette = LyricCardPalette.ink;
  LyricCardLayout _layout = LyricCardLayout.classic;
  LyricCardFormat _format = LyricCardFormat.square;
  double _font = 21;
  bool _includeAlbum = false;
  bool? _bold;
  bool? _italic;
  bool _underline = false;
  bool _strikethrough = false;
  bool _sharing = false;

  bool get _isBold => _bold ?? (_layout.defaultFontWeight == FontWeight.bold);
  bool get _isItalic =>
      _italic ?? (_layout.defaultFontStyle == FontStyle.italic);

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Widget _card() => LyricCard(
    selection: widget.selection,
    palette: _palette,
    layout: _layout,
    fontSize: _font,
    includeAlbum: _includeAlbum,
    bold: _bold,
    italic: _italic,
    underline: _underline,
    strikethrough: _strikethrough,
  );

  Future<Uint8List> _renderCard() async {
    final brightness = ThemeData.estimateBrightnessForColor(
      _palette.background,
    );
    await precacheImage(AppLogotype.imageFor(brightness), context);
    if (!mounted) throw StateError('Share studio is unavailable');
    // Short viewports use a scrolling preview. Make it visible for capture.
    if (_scrollController.hasClients &&
        _scrollController.position.viewportDimension < 480) {
      _scrollController.jumpTo(0);
    }
    return await ref
        .read(widgetImageRendererProvider)
        .capturePng(_previewKey, pixelRatio: LyricCardFormat.exportScale);
  }

  Future<void> _expandPreview() async {
    await showDialog<void>(
      context: context,
      builder: (context) => Dialog.fullscreen(
        child: Scaffold(
          appBar: AppBar(
            title: Text(context.t.lyrics.preview),
            leading: IconButton(
              tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close_rounded),
            ),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: FittedBox(
                  child: SizedBox(
                    width: LyricCardFormat.logicalWidth,
                    height: _format.logicalHeight,
                    child: _card(),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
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
    final anchor = action == ShareAction.text ? _moreKey : _shareKey;
    final box = anchor.currentContext?.findRenderObject() as RenderBox?;
    final origin = box == null || !box.hasSize
        ? null
        : box.localToGlobal(Offset.zero) & box.size;
    setState(() => _sharing = true);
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
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final preview = _buildPreview(context, constraints.maxHeight);
          return AppScrollView(
            appBar: SliverAppBar(
              primary: false,
              pinned: true,
              leading: const AppBackButton(fallbackPath: '/library'),
              titleSpacing: 8,
              title: Text(t.studio),
              actions: [
                IconButton(
                  tooltip: t.expandPreview,
                  onPressed: _sharing ? null : _expandPreview,
                  icon: const Icon(Icons.fullscreen_rounded),
                ),
              ],
            ),
            controller: _scrollController,
            slivers: [
              // Keep the card visible when there is room to edit below it.
              if (constraints.maxHeight >= 480)
                PinnedHeaderSliver(child: preview)
              else
                SliverToBoxAdapter(child: preview),
              _buildControls(context),
            ],
          );
        },
      ),
      bottomNavigationBar: Column(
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
                          key: _shareKey,
                          onPressed: _sharing
                              ? null
                              : () => _share(ShareAction.image),
                          icon: _sharing
                              ? const AppActivityIndicator(size: 18)
                              : const Icon(Icons.ios_share),
                          label: Text(
                            _sharing ? context.t.common.loading : t.shareImage,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        tooltip: t.saveImage,
                        onPressed: _sharing
                            ? null
                            : () => _share(ShareAction.save),
                        icon: const Icon(Icons.download_outlined),
                      ),
                      const SizedBox(width: 4),
                      IconButton(
                        key: _moreKey,
                        tooltip: t.shareOptions,
                        onPressed: _sharing ? null : _openShareSheet,
                        icon: const Icon(Icons.more_horiz_rounded),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreview(BuildContext context, double maxHeight) {
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 340,
              maxHeight: (maxHeight * .42).clamp(120.0, 340.0),
            ),
            child: AspectRatio(
              aspectRatio: _format.aspectRatio,
              child: FittedBox(
                child: RepaintBoundary(
                  key: _previewKey,
                  child: SizedBox(
                    width: LyricCardFormat.logicalWidth,
                    height: _format.logicalHeight,
                    child: _card(),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildControls(BuildContext context) {
    final t = context.t.lyrics;
    final text = Theme.of(context).textTheme;
    final hasAlbum = widget.selection.song.albumName.trim().isNotEmpty;
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      sliver: SliverToBoxAdapter(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.palette, style: text.titleMedium),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  children: [
                    for (final palette in LyricCardPalette.values)
                      Tooltip(
                        message: palette.label(context),
                        child: ChoiceChip(
                          showCheckmark: false,
                          avatar: _palette == palette
                              ? const Icon(Icons.check_rounded, size: 18)
                              : DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: palette.background,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: palette.accent,
                                      width: 3,
                                    ),
                                  ),
                                  child: const SizedBox.square(dimension: 22),
                                ),
                          label: Text(palette.label(context)),
                          selected: _palette == palette,
                          onSelected: _sharing
                              ? null
                              : (_) => setState(() => _palette = palette),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(t.format, style: text.titleMedium),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final format in LyricCardFormat.values)
                      ChoiceChip(
                        showCheckmark: false,
                        avatar: Icon(
                          _format == format ? Icons.check_rounded : format.icon,
                          size: 18,
                        ),
                        label: Text(format.label(context)),
                        selected: _format == format,
                        onSelected: _sharing
                            ? null
                            : (_) => setState(() => _format = format),
                      ),
                  ],
                ),
                Text(
                  '${_format.exportWidth} × ${_format.exportHeight}',
                  style: text.bodySmall,
                ),
                const SizedBox(height: 18),
                Text(t.layout, style: text.titleMedium),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final layout in LyricCardLayout.values)
                      ChoiceChip(
                        showCheckmark: false,
                        avatar: Icon(
                          _layout == layout ? Icons.check_rounded : layout.icon,
                          size: 18,
                        ),
                        label: Text(layout.label(context)),
                        selected: _layout == layout,
                        onSelected: _sharing
                            ? null
                            : (_) => setState(() => _layout = layout),
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(t.fontSize, style: text.titleMedium),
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
                const SizedBox(height: 18),
                Text(t.textStyle, style: text.titleMedium),
                Wrap(
                  spacing: 8,
                  children: [
                    FilterChip(
                      showCheckmark: false,
                      avatar: Icon(
                        _isBold ? Icons.check_rounded : Icons.format_bold,
                        size: 18,
                      ),
                      label: Text(t.bold),
                      selected: _isBold,
                      onSelected: _sharing
                          ? null
                          : (value) => setState(() => _bold = value),
                    ),
                    FilterChip(
                      showCheckmark: false,
                      avatar: Icon(
                        _isItalic ? Icons.check_rounded : Icons.format_italic,
                        size: 18,
                      ),
                      label: Text(t.italic),
                      selected: _isItalic,
                      onSelected: _sharing
                          ? null
                          : (value) => setState(() => _italic = value),
                    ),
                    FilterChip(
                      showCheckmark: false,
                      avatar: Icon(
                        _underline
                            ? Icons.check_rounded
                            : Icons.format_underlined,
                        size: 18,
                      ),
                      label: Text(t.underline),
                      selected: _underline,
                      onSelected: _sharing
                          ? null
                          : (value) => setState(() => _underline = value),
                    ),
                    FilterChip(
                      showCheckmark: false,
                      avatar: Icon(
                        _strikethrough
                            ? Icons.check_rounded
                            : Icons.format_strikethrough,
                        size: 18,
                      ),
                      label: Text(t.strikethrough),
                      selected: _strikethrough,
                      onSelected: _sharing
                          ? null
                          : (value) => setState(() => _strikethrough = value),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                MergeSemantics(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(t.includeAlbum, style: text.bodyLarge),
                      ),
                      const SizedBox(width: 8),
                      Switch(
                        value: _includeAlbum,
                        onChanged: _sharing || !hasAlbum
                            ? null
                            : (value) => setState(() => _includeAlbum = value),
                      ),
                    ],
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
