import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/loading/app_loading.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/core/providers/core_providers.dart';
import 'package:aftertone/src/features/settings/models/backup_action.dart';
import 'package:aftertone/src/features/settings/models/backup_data.dart';
import 'package:aftertone/src/features/settings/providers/backup_provider.dart';
import 'package:aftertone/src/features/settings/providers/language_provider.dart';
import 'package:aftertone/src/features/settings/providers/theme_mode_provider.dart';
import 'package:aftertone/src/features/settings/services/backup_service.dart';
import 'package:aftertone/src/features/settings/widgets/backup_action_bar.dart';
import 'package:aftertone/src/features/settings/widgets/backup_file_card.dart';
import 'package:aftertone/src/features/settings/widgets/backup_intro.dart';
import 'package:aftertone/src/features/settings/widgets/backup_restore_method_selector.dart';
import 'package:aftertone/src/features/settings/widgets/backup_section_list.dart';
import 'package:aftertone/src/features/settings/widgets/replace_backup_sheet.dart';
import 'package:aftertone/src/widgets/app_section_heading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class BackupRestoreView extends ConsumerStatefulWidget {
  const new({super.key, required this.activeAction, required this.builder});

  final ValueNotifier<BackupAction?> activeAction;
  final Widget Function(List<Widget> children, Widget actionBar) builder;

  @override
  ConsumerState<BackupRestoreView> createState() => _BackupRestoreViewState();
}

class _BackupRestoreViewState extends ConsumerState<BackupRestoreView> {
  Set<BackupSection> _selected = {};
  BackupData? _backup;
  String? _fileName;
  BackupImportMode _mode = BackupImportMode.merge;

  bool get _busy => widget.activeAction.value != null;

  bool get _hasStoredData =>
      _selected.any((section) => section != BackupSection.preferences);

  Future<void> _pick() async {
    if (_busy) return;
    widget.activeAction.value = _backup == null
        ? BackupAction.chooseFile
        : BackupAction.changeFile;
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
        context.showErrorMessage(context.t.settings.backup.invalidFile);
      }
    } on Object {
      if (mounted) {
        _reset();
        context.showErrorMessage(context.t.settings.backup.readError);
      }
    } finally {
      if (mounted) widget.activeAction.value = null;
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
    widget.activeAction.value = BackupAction.restoreData;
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
      context.showSuccessMessage(context.t.settings.backup.imported);
    } on Object {
      if (mounted) {
        context.showErrorMessage(
          dataRestored
              ? context.t.settings.backup.preferencesError
              : context.t.settings.backup.importError,
        );
      }
    } finally {
      if (mounted) widget.activeAction.value = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.backup;
    final theme = Theme.of(context);
    final backup = _backup;
    final children = <Widget>[
      if (backup == null) ...[
        BackupIntro(
          icon: Icons.download_rounded,
          title: t.restoreBackup,
          description: t.importIntro,
        ),
        const SizedBox(height: 12),
        Text(t.importNote, style: theme.textTheme.bodyMedium),
      ] else ...[
        AppSectionHeading(t.selectedBackup),
        const SizedBox(height: 12),
        BackupFileCard(
          backup: backup,
          fileName: _fileName ?? t.backupFile,
          loading: widget.activeAction.value == BackupAction.changeFile,
          onChangeFile: _busy ? null : _pick,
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
          BackupRestoreMethodSelector(
            selected: _mode,
            enabled: !_busy,
            onChanged: (mode) => setState(() => _mode = mode),
          ),
        ],
        if (_selected.contains(BackupSection.preferences)) ...[
          const SizedBox(height: 12),
          Text(t.preferencesNote, style: theme.textTheme.bodySmall),
        ],
      ],
    ];
    return widget.builder(
      children,
      BackupActionBar(
        icon: backup == null
            ? Icons.folder_open_rounded
            : Icons.restore_rounded,
        label: backup == null ? t.chooseFile : t.importAction,
        loading:
            widget.activeAction.value ==
            (backup == null
                ? BackupAction.chooseFile
                : BackupAction.restoreData),
        onPressed: _busy || (backup != null && _selected.isEmpty)
            ? null
            : backup == null
            ? _pick
            : _restore,
      ),
    );
  }
}
