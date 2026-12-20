import 'dart:async';

import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:aftertone/src/features/library/providers/library_provider.dart';
import 'package:aftertone/src/features/lyrics/models/song.dart';
import 'package:aftertone/src/features/lyrics/providers/lyrics_providers.dart';
import 'package:aftertone/src/features/lyrics/widgets/lyrics_error_view.dart';
import 'package:aftertone/src/features/lyrics/widgets/lyrics_skeletons.dart';
import 'package:aftertone/src/widgets/app_activity_indicator.dart';
import 'package:aftertone/src/widgets/app_back_button.dart';
import 'package:aftertone/src/widgets/app_content_reveal.dart';
import 'package:aftertone/src/widgets/app_scroll_view.dart';
import 'package:aftertone/src/widgets/app_state_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class LyricsScreen extends ConsumerWidget {
  const new({super.key, required this.id});
  final int? id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final songId = id;
    if (songId == null) return _empty(context, t.lyrics.missingSong);
    final song = ref.watch(songProvider(songId));
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: AppContentReveal(
        key: ValueKey(songId),
        loading: song.isLoading && !song.hasValue && !song.hasError,
        child: song.when(
          skipLoadingOnRefresh: true,
          skipLoadingOnReload: song.hasValue || song.hasError,
          loading: () => const Scaffold(
            body: AppScrollView(
              appBar: SliverAppBar(
                leading: AppBackButton(fallbackPath: '/search'),
              ),
              slivers: [LyricsReaderSkeleton()],
            ),
          ),
          error: (error, _) => Scaffold(
            appBar: AppBar(
              leading: const AppBackButton(fallbackPath: '/search'),
            ),
            body: Center(
              child: SingleChildScrollView(
                child: SafeArea(
                  top: false,
                  child: LyricsErrorView(
                    error: error,
                    onRetry: () => ref.invalidate(songProvider(songId)),
                    retrying: song.isLoading,
                  ),
                ),
              ),
            ),
          ),
          data: (value) => value == null
              ? _empty(context, t.lyrics.missingSong)
              : _LyricsReader(key: ValueKey(value.id), song: value),
        ),
      ),
    );
  }

  Widget _empty(BuildContext context, String message) => Scaffold(
    appBar: AppBar(leading: const AppBackButton(fallbackPath: '/search')),
    body: Center(
      child: SingleChildScrollView(
        child: SafeArea(
          top: false,
          child: AppStateView(icon: Icons.music_off_rounded, title: message),
        ),
      ),
    ),
  );
}

class _LyricsReader extends ConsumerStatefulWidget {
  const new({super.key, required this.song});
  final Song song;
  @override
  ConsumerState<_LyricsReader> createState() => _LyricsReaderState();
}

class _LyricsReaderState extends ConsumerState<_LyricsReader> {
  final Set<int> _selected = {};
  bool _saving = false;
  bool _togglingFavourite = false;
  late final List<String> _lines = widget.song.lyrics.split('\n');
  String get _selection => (_selected.toList()..sort())
      .map((index) => _lines[index].trim())
      .join('\n');
  SavedLines get _savedLines =>
      SavedLines(song: widget.song.metadata, text: _selection);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_recordView());
    });
  }

  Future<void> _recordView() async {
    try {
      await ref.read(libraryProvider.notifier).view(widget.song);
    } on Object {
      if (mounted) context.showErrorMessage(context.t.common.saveError);
    }
  }

  void _toggle(int index) {
    if (_saving) return;
    if (_selected.contains(index)) {
      setState(() => _selected.remove(index));
      return;
    }
    if (_selected.length >= 8 ||
        _selection.length + _lines[index].length + 1 > 400) {
      context.showMessage(context.t.lyrics.selection.limit);
      return;
    }
    setState(() => _selected.add(index));
  }

  Future<void> _save() async {
    if (_saving || _selected.isEmpty) return;
    final selection = _savedLines;
    setState(() => _saving = true);
    try {
      await ref.read(libraryProvider.notifier).saveLines(selection);
      if (mounted) context.showSuccessMessage(context.t.library.savedMessage);
    } on Object {
      if (mounted) context.showErrorMessage(context.t.common.saveError);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _toggleFavourite() async {
    if (_togglingFavourite) return;
    setState(() => _togglingFavourite = true);
    try {
      await ref.read(libraryProvider.notifier).toggleFavourite(widget.song);
    } on Object {
      if (mounted) context.showErrorMessage(context.t.common.saveError);
    } finally {
      if (mounted) setState(() => _togglingFavourite = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final song = widget.song;
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final favourite =
        ref
            .watch(libraryProvider)
            .asData
            ?.value
            .favourites
            .any((item) => item.id == song.id) ??
        false;
    return Scaffold(
      body: AppScrollView(
        appBar: SliverAppBar(
          leading: const AppBackButton(fallbackPath: '/search'),
          actions: [
            IconButton(
              tooltip: favourite
                  ? t.lyrics.favourite.remove
                  : t.lyrics.favourite.save,
              icon: _togglingFavourite
                  ? const AppActivityIndicator(size: 18)
                  : Icon(
                      favourite
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                    ),
              onPressed: _togglingFavourite ? null : _toggleFavourite,
            ),
          ],
        ),
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              20,
              8,
              20,
              24 +
                  (_selected.isEmpty
                      ? MediaQuery.paddingOf(context).bottom
                      : 0),
            ),
            sliver: SliverList.list(
              children: [
                Text(
                  song.trackName,
                  style: text.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  song.artistName,
                  style: text.titleMedium?.copyWith(color: scheme.primary),
                ),
                if (song.albumName.isNotEmpty)
                  Text(song.albumName, style: text.bodyMedium),
                const SizedBox(height: 30),
                if (song.instrumental || song.lyrics.isEmpty)
                  AppStateView(
                    icon: song.instrumental
                        ? Icons.graphic_eq_rounded
                        : Icons.music_off_rounded,
                    title: song.instrumental
                        ? t.lyrics.instrumental
                        : t.lyrics.unavailable,
                  )
                else ...[
                  Text(
                    t.lyrics.selection.hint,
                    style: text.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 18),
                  for (var index = 0; index < _lines.length; index++)
                    if (_lines[index].trim().isEmpty)
                      const SizedBox(height: 22)
                    else
                      Semantics(
                        selected: _selected.contains(index),
                        button: true,
                        child: Material(
                          color: _selected.contains(index)
                              ? scheme.primaryContainer
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: _saving ? null : () => _toggle(index),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 7,
                                horizontal: 8,
                              ),
                              child: Text(
                                _lines[index],
                                style: text.titleLarge?.copyWith(
                                  height: 1.4,
                                  color: _selected.contains(index)
                                      ? scheme.onPrimaryContainer
                                      : scheme.onSurface,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                ],
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _selected.isEmpty
          ? null
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Divider(),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                    child: Row(
                      children: [
                        IconButton(
                          tooltip: t.lyrics.selection.clear,
                          onPressed: _saving
                              ? null
                              : () => setState(_selected.clear),
                          icon: const Icon(Icons.close),
                        ),
                        IconButton(
                          tooltip: t.lyrics.selection.save,
                          onPressed: _saving ? null : _save,
                          icon: _saving
                              ? const AppActivityIndicator(size: 18)
                              : const Icon(Icons.bookmark_add_outlined),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: _saving
                                ? null
                                : () => context.push(
                                    '/studio',
                                    extra: _savedLines,
                                  ),
                            icon: const Icon(Icons.auto_awesome_outlined),
                            label: Text(
                              '${t.shareStudio.actions.createCard} '
                              '(${_selected.length})',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
