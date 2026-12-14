import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/settings/models/backup_action.dart';
import 'package:aftertone/src/features/settings/widgets/backup_export_view.dart';
import 'package:aftertone/src/features/settings/widgets/backup_restore_view.dart';
import 'package:aftertone/src/features/settings/widgets/settings_detail_scaffold.dart';
import 'package:material_ui/material_ui.dart';

enum _BackupOperation { importData, exportData }

class BackupScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends State<BackupScreen> {
  _BackupOperation _operation = _BackupOperation.exportData;
  final _activeAction = ValueNotifier<BackupAction?>(null);

  @override
  void dispose() {
    _activeAction.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<BackupAction?>(
    valueListenable: _activeAction,
    builder: (context, action, _) => BackupExportView(
      activeAction: _activeAction,
      // Both workflows stay mounted; only the active one supplies the
      // scaffold's content and bottom action bar.
      builder: (exportContent, exportActionBar) => BackupRestoreView(
        activeAction: _activeAction,
        builder: (restoreContent, restoreActionBar) => _buildScaffold(
          context,
          busy: action != null,
          content: _operation == _BackupOperation.importData
              ? restoreContent
              : exportContent,
          actionBar: _operation == _BackupOperation.importData
              ? restoreActionBar
              : exportActionBar,
        ),
      ),
    ),
  );

  Widget _buildScaffold(
    BuildContext context, {
    required bool busy,
    required List<Widget> content,
    required Widget actionBar,
  }) {
    final t = context.t.settings.backup;
    return PopScope<Object?>(
      canPop: !busy,
      child: SettingsDetailScaffold(
        title: t.title,
        backEnabled: !busy,
        bottomNavigationBar: actionBar,
        children: [
          SegmentedButton<_BackupOperation>(
            segments: [
              ButtonSegment(
                value: _BackupOperation.exportData,
                label: Text(t.exportTitle),
              ),
              ButtonSegment(
                value: _BackupOperation.importData,
                label: Text(t.importTitle),
              ),
            ],
            selected: {_operation},
            onSelectionChanged: busy
                ? null
                : (selection) {
                    if (_activeAction.value != null) return;
                    setState(() => _operation = selection.first);
                  },
          ),
          const SizedBox(height: 16),
          ...content,
        ],
      ),
    );
  }
}
