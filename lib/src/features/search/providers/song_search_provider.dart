import 'package:aftertone/src/core/async/debouncer.dart';
import 'package:aftertone/src/features/lyrics/models/song_summary.dart';
import 'package:aftertone/src/features/lyrics/providers/lyrics_providers.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

final FutureProviderFamily<List<SongSummary>, String> songSearchProvider =
    FutureProvider.autoDispose.family<List<SongSummary>, String>(
      (ref, query) async {
        final normalizedQuery = query.trim();
        if (normalizedQuery.isEmpty) return [];

        final repository = ref.watch(lyricsRepositoryProvider);
        final token = CancelToken();
        final debouncer = Debouncer(const Duration(milliseconds: 450));
        var completed = false;

        // Cancel both a pending debounce and an in-flight request when the
        // search is replaced, disposed or paused by navigation.
        void cancelPending() {
          debouncer.cancel();
          if (!completed && !token.isCancelled) token.cancel();
        }

        ref
          ..onDispose(cancelPending)
          ..onCancel(cancelPending);
        ref.onResume(() {
          if (token.isCancelled) ref.invalidateSelf();
        });

        try {
          final ready = await debouncer.wait();
          if (!ready || token.isCancelled) return [];

          return await repository.search(normalizedQuery, cancelToken: token);
        } finally {
          completed = true;
        }
      },
      // The error view already has an explicit Retry action.
      retry: (_, _) => null,
    );
