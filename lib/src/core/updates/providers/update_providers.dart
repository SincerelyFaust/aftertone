import 'package:aftertone/src/core/network/api_client.dart';
import 'package:aftertone/src/core/providers/core_providers.dart';
import 'package:aftertone/src/core/providers/package_info_provider.dart';
import 'package:aftertone/src/core/updates/controllers/update_check_controller.dart';
import 'package:aftertone/src/core/updates/repositories/update_preferences.dart';
import 'package:aftertone/src/core/updates/services/update_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final updateApiClientProvider = Provider<ApiClient>((ref) {
  final package = ref.watch(packageInfoProvider);
  final client = ApiClient(
    baseUrl: UpdateService.baseUrl,
    headers: {
      'Accept': 'application/json',
      'User-Agent': 'Aftertone/${package.version}',
    },
    omittedBodyFields: {'body'},
  );
  ref.onDispose(client.close);
  return client;
});

final updateServiceProvider = Provider<UpdateService>(
  (ref) => UpdateService(ref.watch(updateApiClientProvider)),
);

final updatePreferencesProvider = Provider<UpdatePreferences>(
  (ref) => UpdatePreferences(ref.watch(preferencesStoreProvider)),
);

final updateCheckControllerProvider =
    NotifierProvider<UpdateCheckController, bool>(UpdateCheckController.new);
