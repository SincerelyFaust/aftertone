import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/settings/models/backup_data.dart';
import 'package:aftertone/src/theme/app_shapes.dart';
import 'package:aftertone/src/widgets/app_activity_indicator.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class BackupFileCard extends StatelessWidget {
  const new({
    super.key,
    required this.backup,
    required this.fileName,
    required this.onChangeFile,
    required this.loading,
  });

  final BackupData backup;
  final String fileName;
  final VoidCallback? onChangeFile;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.backup;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final exportedAt = DateFormat.yMMMd(context.currentLocaleName)
        .add_jm()
        .format(backup.exportedAt.toLocal());
    return Card(
      color: scheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: AppShapes.field,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Icon(
                      Icons.description_outlined,
                      size: 24,
                      color: scheme.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Tooltip(
                        message: fileName,
                        child: Text(
                          fileName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(t.jsonBackup, style: theme.textTheme.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 12),
            _MetadataRow(label: t.exportedAtLabel, value: exportedAt),
            const SizedBox(height: 8),
            _MetadataRow(label: t.appVersionLabel, value: backup.appVersion),
            const SizedBox(height: 12),
            const Divider(),
            Center(
              child: TextButton.icon(
                onPressed: loading ? null : onChangeFile,
                icon: loading
                    ? const AppActivityIndicator(size: 18)
                    : const Icon(Icons.folder_open_rounded, size: 18),
                label: Text(loading ? context.t.common.loading : t.changeFile),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetadataRow extends StatelessWidget {
  const new({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 3,
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: theme.textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}
