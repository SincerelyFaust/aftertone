import 'package:aftertone/src/core/providers/core_providers.dart';
import 'package:aftertone/src/core/updates/repositories/update_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final updatePreferencesProvider = Provider<UpdatePreferences>(
  (ref) => UpdatePreferences(ref.watch(preferencesStoreProvider)),
);
