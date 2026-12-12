import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/settings/models/backup_data.dart';
import 'package:material_ui/material_ui.dart';

class BackupRestoreMethodSelector extends StatelessWidget {
  const new({
    super.key,
    required this.selected,
    required this.onChanged,
    this.enabled = true,
  });

  final BackupImportMode selected;
  final ValueChanged<BackupImportMode> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.backup;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          color: scheme.surfaceContainerLow,
          child: RadioGroup<BackupImportMode>(
            groupValue: selected,
            onChanged: (mode) {
              if (enabled && mode != null) onChanged(mode);
            },
            child: Column(
              children: [
                for (final (index, mode)
                    in BackupImportMode.values.indexed) ...[
                  if (index > 0) const Divider(indent: 52, endIndent: 16),
                  RadioListTile<BackupImportMode>(
                    value: mode,
                    enabled: enabled,
                    selected: selected == mode,
                    selectedTileColor: scheme.primaryContainer,
                    controlAffinity: ListTileControlAffinity.trailing,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    secondary: Icon(
                      switch (mode) {
                        BackupImportMode.merge => Icons.merge_type_rounded,
                        BackupImportMode.replace => Icons.swap_horiz_rounded,
                      },
                      color: selected == mode
                          ? scheme.primary
                          : scheme.onSurfaceVariant,
                    ),
                    title: Text(
                      switch (mode) {
                        BackupImportMode.merge => t.merge,
                        BackupImportMode.replace => t.replace,
                      },
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: selected == mode
                            ? scheme.onPrimaryContainer
                            : scheme.onSurface,
                      ),
                    ),
                    subtitle: Text(
                      switch (mode) {
                        BackupImportMode.merge => t.mergeDescription,
                        BackupImportMode.replace => t.replaceDescription,
                      },
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: selected == mode
                            ? scheme.onPrimaryContainer
                            : scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (selected == BackupImportMode.replace) ...[
          Text(
            t.replaceWarning,
            style: theme.textTheme.bodySmall?.copyWith(color: scheme.error),
          ),
          const SizedBox(height: 8),
        ],
        Text(t.historyLimit, style: theme.textTheme.bodySmall),
      ],
    );
  }
}
