import 'package:material_ui/material_ui.dart';

enum _MessageType { info, success, error }

/// UI conveniences; callers provide their own user-visible strings.
extension AftertoneContextExtensions on BuildContext {
  void unfocusKeyboard() => FocusScope.of(this).unfocus();

  void showMessage(String message) => _showMessage(message, _MessageType.info);

  void showSuccessMessage(String message) =>
      _showMessage(message, _MessageType.success);

  void showErrorMessage(String message) =>
      _showMessage(message, _MessageType.error);

  void _showMessage(String message, _MessageType type) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        duration: Duration(seconds: type == _MessageType.error ? 6 : 3),
        content: Builder(
          builder: (context) {
            final scheme = Theme.of(context).colorScheme;
            final (icon, color) = switch (type) {
              _MessageType.info => (
                Icons.info_outline_rounded,
                scheme.onSurfaceVariant,
              ),
              _MessageType.success => (
                Icons.check_circle_outline_rounded,
                scheme.primary,
              ),
              _MessageType.error => (Icons.error_outline_rounded, scheme.error),
            };
            return Row(
              children: [
                Icon(icon, size: 20, color: color),
                const SizedBox(width: 8),
                Expanded(child: Text(message)),
              ],
            );
          },
        ),
      ),
    );
  }

  /// Uses the app's current locale, rather than a fixed language.
  String get currentLocaleName => Localizations.localeOf(this).toString();
}
