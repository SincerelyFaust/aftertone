import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/loading/app_loading.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/core/providers/core_providers.dart';
import 'package:aftertone/src/core/providers/package_info_provider.dart';
import 'package:aftertone/src/features/library/providers/library_provider.dart';
import 'package:aftertone/src/features/search/providers/search_history_provider.dart';
import 'package:aftertone/src/features/settings/models/backup_action.dart';
import 'package:aftertone/src/features/settings/models/backup_data.dart';
import 'package:aftertone/src/features/settings/providers/backup_provider.dart';
import 'package:aftertone/src/features/settings/providers/language_provider.dart';
import 'package:aftertone/src/features/settings/providers/theme_mode_provider.dart';
import 'package:aftertone/src/features/settings/widgets/backup_action_bar.dart';
import 'package:aftertone/src/features/settings/widgets/backup_intro.dart';
import 'package:aftertone/src/features/settings/widgets/backup_section_list.dart';
import 'package:aftertone/src/widgets/app_section_heading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class BackupExportView extends ConsumerStatefulWidget {
  const new({super.key, required this.activeAction, required this.builder});

  final ValueNotifier<BackupAction?> activeAction;
  final Widget Function(List<Widget> children, Widget actionBar) builder;

  @override
  ConsumerState<BackupExportView> createState() => _BackupExportViewState();
}

class _BackupExportViewState extends ConsumerState<BackupExportView> {
  Set<BackupSection> _selected = BackupSection.values.toSet();

  bool get _busy => widget.activeAction.value != null;

  Future<void> _export() async {
    if (_busy || _selected.isEmpty) return;
    widget.activeAction.value = BackupAction.exportData;
    try {
      final serviceFuture = ref.read(backupServiceProvider.future);
      final files = ref.read(fileServiceProvider);
      final package = ref.read(packageInfoProvider);
      final theme = ref.read(themeModeProvider);
      final language = ref.read(languageProvider);
      final selected = {..._selected};
      final (bytes, date) = await AppLoading.run(() async {
        final service = await serviceFuture;
        final backup = await service.create(
          appVersion: package.version,
          theme: theme,
          language: language,
        );
        return (service.encode(backup.select(selected)), backup.exportedAt);
      });
      if (!mounted) return;
      final stamp = DateFormat(
        'yyyy-MM-dd_HHmmss',
        'en_US',
      ).format(date.toLocal());
      final saved = await files.saveJson(
        bytes,
        name: 'aftertone-backup-$stamp.json',
      );
      if (saved && mounted) {
        context.showSuccessMessage(context.t.settings.backup.exported);
      }
    } on Object {
      if (mounted) {
        context.showErrorMessage(context.t.settings.backup.exportError);
      }
    } finally {
      if (mounted) widget.activeAction.value = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.backup;
    final library = ref.watch(libraryProvider).asData?.value;
    final history = ref.watch(searchHistoryProvider).asData?.value;
    final children = <Widget>[
      BackupIntro(
        icon: Icons.upload_file_rounded,
        title: t.createBackup,
        description: t.exportIntro,
      ),
      const SizedBox(height: 24),
      AppSectionHeading(t.chooseExport),
      const SizedBox(height: 12),
      BackupSectionList(
        available: BackupSection.values.toSet(),
        selected: _selected,
        enabled: !_busy,
        onChanged: (selected) => setState(() => _selected = selected),
        count: (section) => switch (section) {
          BackupSection.favourites => library?.favourites.length,
          BackupSection.lines => library?.lines.length,
          BackupSection.recent => library?.recent.length,
          BackupSection.searchHistory => history?.length,
          BackupSection.preferences => null,
        },
      ),
      const SizedBox(height: 16),
      Text(t.exportNote, style: Theme.of(context).textTheme.bodySmall),
    ];
    return widget.builder(
      children,
      BackupActionBar(
        icon: Icons.upload_file_rounded,
        label: t.exportAction,
        loading: widget.activeAction.value == BackupAction.exportData,
        onPressed: _busy || _selected.isEmpty ? null : _export,
      ),
    );
  }
}
