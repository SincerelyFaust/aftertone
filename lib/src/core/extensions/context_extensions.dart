import 'package:material_ui/material_ui.dart';

/// UI conveniences; callers provide their own user-visible strings.
extension AftertoneContextExtensions on BuildContext {
  void unfocusKeyboard() => FocusScope.of(this).unfocus();

  void showMessage(String message) {
    ScaffoldMessenger.of(this).showSnackBar(SnackBar(content: Text(message)));
  }

  /// Uses the app's current locale, rather than a fixed language.
  String get currentLocaleName => Localizations.localeOf(this).toString();
}
