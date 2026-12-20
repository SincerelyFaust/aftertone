import 'dart:async';
import 'dart:math' as math;

import 'package:aftertone/src/core/async/debouncer.dart';
import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/lyrics/lyrics_error_message.dart';
import 'package:aftertone/src/features/lyrics/models/song_summary.dart';
import 'package:aftertone/src/features/lyrics/widgets/lyrics_skeletons.dart';
import 'package:aftertone/src/features/lyrics/widgets/song_tile.dart';
import 'package:aftertone/src/features/search/controllers/search_history_controller.dart';
import 'package:aftertone/src/features/search/providers/search_history_provider.dart';
import 'package:aftertone/src/features/search/providers/song_search_provider.dart';
import 'package:aftertone/src/features/search/widgets/recent_searches.dart';
import 'package:aftertone/src/navigation/main_navigation_shell.dart';
import 'package:aftertone/src/widgets/app_content_reveal.dart';
import 'package:aftertone/src/widgets/app_scroll_view.dart';
import 'package:aftertone/src/widgets/app_search_field.dart';
import 'package:aftertone/src/widgets/app_state_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  final _debouncer = Debouncer(const Duration(milliseconds: 600));
  Timer? _historyTimer;
  String _inputQuery = '';
  String _query = '';

  void _onChanged(String value) {
    final query = value.trim();
    if (query == _inputQuery) return;

    _inputQuery = query;
    _historyTimer?.cancel();
    _debouncer.cancel();

    // Clearing the field restores history immediately.
    if (query.isEmpty) {
      _applyQuery(query);
    } else if (query != _query) {
      unawaited(_debounceQuery(query));
    }
  }

  Future<void> _debounceQuery(String query) async {
    final ready = await _debouncer.wait();
    if (mounted && ready && query == _inputQuery) {
      _applyQuery(query);
    }
  }

  // Keep the previous content mounted until a settled query is ready.
  void _applyQuery(String query) {
    if (query == _query) return;

    setState(() => _query = query);
    if (_scrollController.hasClients) _scrollController.jumpTo(0);
  }

  Future<void> _updateHistory(
    Future<void> Function(SearchHistoryController) update,
  ) async {
    try {
      await update(ref.read(searchHistoryProvider.notifier));
    } on Object {
      if (mounted) context.showErrorMessage(context.t.common.saveError);
    }
  }

  void _recordQuery(String query) {
    _historyTimer?.cancel();
    if (query.isEmpty) return;
    unawaited(_updateHistory((controller) => controller.record(query)));
  }

  void _onSubmitted(String value) {
    _debouncer.cancel();
    _inputQuery = value.trim();
    _applyQuery(_inputQuery);
    _recordQuery(_query);
    context.unfocusKeyboard();
  }

  void _repeatSearch(String query) {
    _controller.value = TextEditingValue(
      text: query,
      selection: TextSelection.collapsed(offset: query.length),
    );
    _onSubmitted(query);
  }

  @override
  void dispose() {
    _debouncer.cancel();
    _historyTimer?.cancel();
    _scrollController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final query = _query;
    final fieldStyle = Theme.of(context).textTheme.bodyLarge!;
    // Account for the field's icon height, vertical padding and text scaling.
    final fieldHeight = math.max(
      52,
      MediaQuery.textScalerOf(context).scale(fieldStyle.fontSize!) *
              (fieldStyle.height ?? 1.0) +
          28,
    );

    if (query.isNotEmpty) {
      ref.listen(songSearchProvider(query), (_, next) {
        // Remember settled queries rather than every intermediate keystroke.
        _historyTimer?.cancel();
        if (next is AsyncData<List<SongSummary>> && _inputQuery == query) {
          _historyTimer = Timer(const Duration(milliseconds: 1200), () {
            if (mounted && _query == query && _inputQuery == query) {
              _recordQuery(query);
            }
          });
        }
      });
    }

    return Scaffold(
      body: AppScrollView(
        controller: _scrollController,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        appBar: SliverAppBar(
          floating: true,
          snap: true,
          title: Text(t.search.title),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(fieldHeight + 8),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: AppSearchField(
                controller: _controller,
                hintText: t.search.hint,
                onChanged: _onChanged,
                onSubmitted: _onSubmitted,
                showSubmitButton: false,
              ),
            ),
          ),
        ),
        slivers: [
          if (query.isEmpty)
            _buildHistory(context)
          else
            _buildResults(context, query),
        ],
      ),
    );
  }

  EdgeInsets _listPadding(BuildContext context) =>
      EdgeInsets.fromLTRB(20, 12, 20, mainNavigationBottomPadding(context));

  Widget _scrollContent(BuildContext context, Widget child) => SliverPadding(
    padding: _listPadding(context),
    sliver: SliverToBoxAdapter(child: child),
  );

  Widget _emptyContent(Widget child) => SliverFillRemaining(
    hasScrollBody: false,
    child: Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom == 0
            ? mainNavigationBottomPadding(context)
            : 0,
      ),
      child: child,
    ),
  );

  Widget _buildHistory(BuildContext context) {
    final t = context.t;
    final state = ref.watch(searchHistoryProvider);
    return AppContentReveal.sliver(
      key: const ValueKey('history'),
      loading: state.isLoading && !state.hasValue && !state.hasError,
      child: state.when(
        skipLoadingOnRefresh: true,
        skipLoadingOnReload: state.hasValue || state.hasError,
        loading: () => _scrollContent(context, const RecentSearchesSkeleton()),
        error: (_, _) => _emptyContent(
          AppErrorView(
            message: t.common.loadError,
            onRetry: () => ref.invalidate(searchHistoryProvider),
            retrying: state.isLoading,
          ),
        ),
        data: (queries) => queries.isEmpty
            ? _emptyContent(
                AppStateView(
                  icon: Icons.search_rounded,
                  title: t.search.prompt,
                ),
              )
            : _scrollContent(
                context,
                RecentSearches(
                  queries: queries,
                  onSearch: _repeatSearch,
                  onRemove: (query) => unawaited(
                    _updateHistory((controller) => controller.remove(query)),
                  ),
                  onClear: () => unawaited(
                    _updateHistory((controller) => controller.clear()),
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildResults(BuildContext context, String query) {
    final t = context.t;
    final state = ref.watch(songSearchProvider(query));
    return AppContentReveal.sliver(
      key: ValueKey(('results', query)),
      loading: state.isLoading && !state.hasValue && !state.hasError,
      child: state.when(
        skipLoadingOnRefresh: true,
        skipLoadingOnReload: state.hasValue || state.hasError,
        loading: () =>
            _scrollContent(context, const SongListSkeleton(count: 7)),
        error: (error, _) => _emptyContent(
          AppErrorView(
            message: lyricsErrorMessage(t, error),
            onRetry: () => ref.invalidate(songSearchProvider(query)),
            retrying: state.isLoading,
          ),
        ),
        data: (songs) => songs.isEmpty
            ? _emptyContent(
                AppStateView(
                  icon: Icons.search_off_rounded,
                  title: t.search.results.empty,
                  description: t.search.results.tryDifferent,
                ),
              )
            : _buildSongList(context, songs, query),
      ),
    );
  }

  Widget _buildSongList(
    BuildContext context,
    List<SongSummary> songs,
    String query,
  ) {
    return SliverPadding(
      padding: _listPadding(context),
      sliver: SliverList.separated(
        itemCount: songs.length,
        separatorBuilder: (_, _) => SongTile.separator,
        itemBuilder: (_, index) => SongTile(
          song: songs[index].metadata,
          onOpen: () => _recordQuery(query),
        ),
      ),
    );
  }
}
