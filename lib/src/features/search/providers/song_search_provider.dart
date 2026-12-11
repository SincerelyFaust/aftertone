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

        final repositoryFuture = ref.watch(lyricsRepositoryProvider.future);
        final token = CancelToken();
        var completed = false;

        // Cancel an in-flight request when the search is replaced, disposed
        // or paused by navigation.
        void cancelPending() {
          if (!completed && !token.isCancelled) token.cancel();
        }

        ref
          ..onDispose(cancelPending)
          ..onCancel(cancelPending);
        ref.onResume(() {
          if (token.isCancelled) ref.invalidateSelf();
        });

        try {
          final repository = await repositoryFuture;
          return await repository.search(normalizedQuery, cancelToken: token);
        } finally {
          completed = true;
        }
      },
      // The error view already has an explicit Retry action.
      retry: (_, _) => null,
    );
