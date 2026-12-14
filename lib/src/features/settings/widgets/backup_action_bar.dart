import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/widgets/app_activity_indicator.dart';
import 'package:material_ui/material_ui.dart';

/// Matches the outlined bottom action bars used in Cache and Share Studio.
class BackupActionBar extends StatelessWidget {
  const new({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    required this.loading,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final bool loading;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const Divider(),
      SafeArea(
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 580),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: loading ? null : onPressed,
                  icon: loading
                      ? const AppActivityIndicator(size: 18)
                      : Icon(icon),
                  label: Text(loading ? context.t.common.loading : label),
                ),
              ),
            ),
          ),
        ),
      ),
    ],
  );
}
