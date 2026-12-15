import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/core/permissions/models/app_permission_access.dart';
import 'package:material_ui/material_ui.dart';

/// Feature-specific copy keeps the permission helper independent of gallery UI.
class PermissionFeedbackCopy {
  const new({
    required this.deniedMessage,
    required this.blockedTitle,
    required this.blockedMessage,
  });

  final String deniedMessage;
  final String blockedTitle;
  final String blockedMessage;
}

/// Shared permission feedback. Opening Settings does not imply a new grant;
/// the user must retry the action after returning to Aftertone.
Future<bool> requestPermissionWithFeedback(
  BuildContext context, {
  required Future<AppPermissionAccess> Function() request,
  required Future<bool> Function() openSettings,
  required PermissionFeedbackCopy copy,
}) async {
  final access = await request();
  if (!context.mounted) return false;
  final t = context.t;

  switch (access) {
    case AppPermissionAccess.granted:
      return true;
    case AppPermissionAccess.denied:
      context.showErrorMessage(copy.deniedMessage);
      return false;
    case AppPermissionAccess.blocked:
      final goToSettings = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(copy.blockedTitle),
          content: Text(copy.blockedMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(t.common.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(t.settings.title),
            ),
          ],
        ),
      );
      if (goToSettings == true && context.mounted) {
        final opened = await openSettings();
        if (!opened && context.mounted) {
          context.showErrorMessage(t.common.error);
        }
      }
      return false;
  }
}
