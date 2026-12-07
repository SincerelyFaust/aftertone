import 'package:aftertone/src/core/network/api_client.dart';
import 'package:aftertone/src/core/providers/package_info_provider.dart';
import 'package:aftertone/src/features/lyrics/models/song.dart';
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

final lyricsRepositoryProvider = Provider<LyricsRepository>(
  (ref) => LyricsRepository(ref.watch(lyricsServiceProvider)),
);

final FutureProviderFamily<Song?, int> songProvider = FutureProvider.autoDispose
    .family<Song?, int>((ref, id) async {
      final repository = ref.watch(lyricsRepositoryProvider);
      final token = CancelToken();
      ref.onDispose(token.cancel);

      return await repository.get(id, cancelToken: token);
    }, retry: (_, _) => null);
