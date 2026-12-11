import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/loading/app_loading.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/core/providers/core_providers.dart';
import 'package:aftertone/src/features/settings/models/backup_data.dart';
import 'package:aftertone/src/features/settings/providers/backup_provider.dart';
import 'package:aftertone/src/features/settings/providers/language_provider.dart';
import 'package:aftertone/src/features/settings/providers/theme_mode_provider.dart';
import 'package:aftertone/src/features/settings/services/backup_service.dart';
import 'package:aftertone/src/features/settings/widgets/backup_action_bar.dart';
import 'package:aftertone/src/features/settings/widgets/backup_intro.dart';
import 'package:aftertone/src/features/settings/widgets/backup_section_list.dart';
import 'package:aftertone/src/features/settings/widgets/replace_backup_sheet.dart';
import 'package:aftertone/src/features/settings/widgets/settings_detail_scaffold.dart';
import 'package:aftertone/src/widgets/app_section_heading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class ImportScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<ImportScreen> createState() => _ImportScreenState();
}

class _ImportScreenState extends ConsumerState<ImportScreen> {
  BackupData? _backup;
  String? _fileName;
  Set<BackupSection> _selected = {};
  BackupImportMode _mode = BackupImportMode.merge;
  bool _busy = false;

  bool get _hasStoredData =>
      _selected.any((section) => section != BackupSection.preferences);

  Future<void> _pick() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final files = ref.read(fileServiceProvider);
      final file = await files.pickJson(maxBytes: BackupService.maxBytes);
      if (file == null || !mounted) return;
      final serviceFuture = ref.read(backupServiceProvider.future);
      final backup = await AppLoading.run(() async {
        final service = await serviceFuture;
        return service.decode(file.bytes);
      });
      if (!mounted) return;
      setState(() {
        _backup = backup;
        _fileName = file.name;
        _selected = backup.sections;
        _mode = BackupImportMode.merge;
      });
    } on FormatException {
      // Do not leave a previous preview ready for import after a bad file.
      if (mounted) {
        _reset();
        context.showMessage(context.t.settings.backup.invalidFile);
      }
    } on Object {
      if (mounted) {
        _reset();
        context.showMessage(context.t.settings.backup.readError);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _reset() => setState(() {
    _backup = null;
    _fileName = null;
    _selected = {};
    _mode = BackupImportMode.merge;
  });

  Future<void> _restore() async {
    final backup = _backup;
    if (_busy || backup == null || _selected.isEmpty) return;
    final selected = backup.select(_selected);
    final mode = _mode;
    setState(() => _busy = true);
    var dataRestored = false;
    try {
      if (_hasStoredData && mode == BackupImportMode.replace) {
        final confirmed = await showModalBottomSheet<bool>(
          context: context,
          useSafeArea: true,
          isScrollControlled: true,
          builder: (context) => const ReplaceBackupSheet(),
        );
        if (confirmed != true || !mounted) return;
      }
      final serviceFuture = ref.read(backupServiceProvider.future);
      final theme = ref.read(themeModeProvider.notifier);
      final language = ref.read(languageProvider.notifier);
      await AppLoading.run(() async {
        final service = await serviceFuture;
        await service.restoreData(selected, mode);
        dataRestored = true;
        final preferences = selected.preferences;
        if (preferences != null) {
          await theme.setMode(ThemeMode.values.byName(preferences.theme));
          await language.setLocale(
            AppLocale.values.firstWhere(
              (locale) => locale.underscoreTag == preferences.language,
            ),
          );
        }
      });
      if (!mounted) return;
      _reset();
      context.showMessage(context.t.settings.backup.imported);
    } on Object {
      if (mounted) {
        context.showMessage(
          dataRestored
              ? context.t.settings.backup.preferencesError
              : context.t.settings.backup.importError,
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.backup;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final backup = _backup;
    return PopScope<Object?>(
      canPop: !_busy,
      child: SettingsDetailScaffold(
        title: t.importTitle,
        bottomNavigationBar: BackupActionBar(
          icon: backup == null
              ? Icons.folder_open_rounded
              : Icons.restore_rounded,
          label: backup == null ? t.chooseFile : t.importAction,
          onPressed: _busy || (backup != null && _selected.isEmpty)
              ? null
              : backup == null
              ? _pick
              : _restore,
        ),
        children: [
          if (backup == null) ...[
            BackupIntro(
              icon: Icons.download_rounded,
              title: t.restoreBackup,
              description: t.importIntro,
            ),
            const SizedBox(height: 12),
            Text(t.importNote, style: theme.textTheme.bodyMedium),
          ] else ...[
            Card(
              color: scheme.surfaceContainerLow,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.description_outlined, color: scheme.primary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _fileName ?? t.backupFile,
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            t.exportedOn(
                              date: DateFormat.yMMMd(context.currentLocaleName)
                                  .add_jm()
                                  .format(backup.exportedAt.toLocal()),
                            ),
                            style: theme.textTheme.bodySmall,
                          ),
                          Text(
                            'Aftertone ${backup.appVersion}',
                            style: theme.textTheme.bodySmall,
                          ),
                          const SizedBox(height: 8),
                          TextButton.icon(
                            onPressed: _busy ? null : _pick,
                            icon: const Icon(
                              Icons.folder_open_rounded,
                              size: 18,
                            ),
                            label: Text(t.changeFile),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            AppSectionHeading(t.chooseImport),
            const SizedBox(height: 12),
            BackupSectionList(
              available: backup.sections,
              selected: _selected,
              enabled: !_busy,
              onChanged: (selected) => setState(() => _selected = selected),
              count: backup.count,
            ),
            const SizedBox(height: 12),
            Text(t.unselectedSafe, style: theme.textTheme.bodySmall),
            if (_hasStoredData) ...[
              const SizedBox(height: 24),
              AppSectionHeading(t.modeTitle),
              const SizedBox(height: 12),
              SegmentedButton<BackupImportMode>(
                segments: [
                  ButtonSegment(
                    value: BackupImportMode.merge,
                    label: Text(t.merge),
                  ),
                  ButtonSegment(
                    value: BackupImportMode.replace,
                    label: Text(t.replace),
                  ),
                ],
                selected: {_mode},
                onSelectionChanged: _busy
                    ? null
                    : (selection) => setState(() => _mode = selection.first),
              ),
              const SizedBox(height: 12),
              Text(
                _mode == BackupImportMode.merge
                    ? t.mergeDescription
                    : t.replaceDescription,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: _mode == BackupImportMode.replace
                      ? scheme.error
                      : scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              Text(t.historyLimit, style: theme.textTheme.bodySmall),
            ],
            if (_selected.contains(BackupSection.preferences)) ...[
              const SizedBox(height: 12),
              Text(t.preferencesNote, style: theme.textTheme.bodySmall),
            ],
          ],
        ],
      ),
    );
  }
}
