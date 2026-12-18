import 'package:aftertone/src/widgets/app_toast_host.dart';
import 'package:material_ui/material_ui.dart';

/// UI conveniences; callers provide their own user-visible strings.
extension AftertoneContextExtensions on BuildContext {
  void unfocusKeyboard() => FocusScope.of(this).unfocus();

  void showMessage(String message) =>
      AppToastHost.show(this, message, ToastType.info);

  void showSuccessMessage(String message) =>
      AppToastHost.show(this, message, ToastType.success);

  void showErrorMessage(String message) =>
      AppToastHost.show(this, message, ToastType.error);

  /// Uses the app's current locale, rather than a fixed language.
  String get currentLocaleName => Localizations.localeOf(this).toString();
}
