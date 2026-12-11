import 'package:aftertone/src/core/network/api_client.dart';
import 'package:aftertone/src/core/providers/core_providers.dart';
import 'package:aftertone/src/core/providers/package_info_provider.dart';
import 'package:aftertone/src/features/lyrics/models/song.dart';
import 'package:aftertone/src/features/lyrics/repositories/lyrics_cache_repository.dart';
import 'package:aftertone/src/features/lyrics/repositories/lyrics_repository.dart';
import 'package:aftertone/src/features/lyrics/services/lyrics_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

final lyricsApiClientProvider = Provider<ApiClient>((ref) {
  final packageInfo = ref.watch(packageInfoProvider);
  final client = ApiClient(
    baseUrl: LyricsService.baseUrl,
    headers: {
      'Accept': 'application/json',
      'User-Agent':
          'Aftertone/${packageInfo.version} (https://aftertone.marinhedes.com)',
    },
    omittedBodyFields: LyricsService.omittedBodyFields,
  );
  ref.onDispose(client.close);
  return client;
});

final lyricsServiceProvider = Provider<LyricsService>(
  (ref) => LyricsService(ref.watch(lyricsApiClientProvider)),
);

final lyricsCacheRepositoryProvider = FutureProvider<LyricsCacheRepository>((
  ref,
) async {
  final database = await ref.watch(databaseReadyProvider.future);
  return LocalLyricsCacheRepository(database);
});

final StreamProvider<CacheUsage> cacheUsageProvider =
    StreamProvider.autoDispose<CacheUsage>((ref) async* {
      final repository = await ref.watch(lyricsCacheRepositoryProvider.future);
      yield* repository.watchUsage();
    });

final lyricsRepositoryProvider = FutureProvider<LyricsRepository>((ref) async {
  final service = ref.watch(lyricsServiceProvider);
  final cache = await ref.watch(lyricsCacheRepositoryProvider.future);
  return LyricsRepository(service, cache);
});

final FutureProviderFamily<Song?, int> songProvider = FutureProvider.autoDispose
    .family<Song?, int>((ref, id) async {
      final repositoryFuture = ref.watch(lyricsRepositoryProvider.future);
      final token = CancelToken();
      ref.onDispose(token.cancel);

      final repository = await repositoryFuture;
      return await repository.get(id, cancelToken: token);
    }, retry: (_, _) => null);
