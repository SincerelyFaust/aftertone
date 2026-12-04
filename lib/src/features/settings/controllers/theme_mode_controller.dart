import 'package:aftertone/src/features/settings/providers/settings_preferences_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Immediate theme switching; the selected value is stored asynchronously.
class ThemeModeController extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ref.watch(themePreferencesProvider).mode;

  Future<void> setMode(ThemeMode mode) async {
    if (state == mode) return;
    state = mode;
    try {
      await ref.read(themePreferencesProvider).save(mode);
    } on Object {
      if (state == mode) {
        state = ref.read(themePreferencesProvider).mode;
      }
      rethrow;
    }
  }
}
