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
    final messenger = ScaffoldMessenger.of(this);
    messenger.showSnackBar(
      SnackBar(
        duration: Duration(seconds: type == _MessageType.error ? 6 : 3),
        showCloseIcon: false,
        // The close button's padded touch target provides the trailing inset.
        padding: const EdgeInsetsDirectional.fromSTEB(14, 2, 0, 2),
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
                IconButton(
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  onPressed: () => messenger.hideCurrentSnackBar(
                    reason: SnackBarClosedReason.dismiss,
                  ),
                  style: ButtonStyle(
                    foregroundColor: WidgetStateProperty.resolveWith((states) {
                      if (states.contains(WidgetState.hovered) ||
                          states.contains(WidgetState.focused)) {
                        return scheme.onSurface;
                      }
                      return scheme.onSurfaceVariant;
                    }),
                    overlayColor: WidgetStateProperty.resolveWith((states) {
                      if (states.contains(WidgetState.pressed) ||
                          states.contains(WidgetState.focused)) {
                        return scheme.onSurface.withValues(alpha: 0.12);
                      }
                      if (states.contains(WidgetState.hovered)) {
                        return scheme.onSurface.withValues(alpha: 0.08);
                      }
                      return null;
                    }),
                    minimumSize: const WidgetStatePropertyAll(Size(32, 32)),
                    fixedSize: const WidgetStatePropertyAll(Size(32, 32)),
                    padding: const WidgetStatePropertyAll(EdgeInsets.zero),
                    shape: const WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(6)),
                      ),
                    ),
                    visualDensity: VisualDensity.standard,
                    tapTargetSize: MaterialTapTargetSize.padded,
                  ),
                  iconSize: 16,
                  icon: const Icon(Icons.close_rounded),
                ),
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
