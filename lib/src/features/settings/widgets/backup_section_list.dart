import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/settings/models/backup_data.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class BackupSectionList extends StatelessWidget {
  const new({
    super.key,
    required this.available,
    required this.selected,
    required this.onChanged,
    required this.count,
    this.enabled = true,
  });

  final Set<BackupSection> available;
  final Set<BackupSection> selected;
  final ValueChanged<Set<BackupSection>> onChanged;
  final int? Function(BackupSection) count;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.backup;
    final scheme = Theme.of(context).colorScheme;
    final sections = BackupSection.values.where(available.contains).toList();
    final formatter = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toString(),
    );
    return Card(
      color: scheme.surfaceContainerLow,
      child: Column(
        children: [
          for (final (index, section) in sections.indexed) ...[
            if (index > 0) const Divider(indent: 52, endIndent: 16),
            CheckboxListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 6,
              ),
              secondary: Icon(switch (section) {
                BackupSection.favourites => Icons.favorite_border_rounded,
                BackupSection.lines => Icons.format_quote_rounded,
                BackupSection.recent => Icons.history_rounded,
                BackupSection.searchHistory => Icons.search_rounded,
                BackupSection.preferences => Icons.tune_rounded,
              }, color: scheme.primary),
              title: Text(switch (section) {
                BackupSection.favourites => t.favourites,
                BackupSection.lines => t.lines,
                BackupSection.recent => t.recent,
                BackupSection.searchHistory => t.searchHistory,
                BackupSection.preferences => t.preferences,
              }),
              subtitle: section == BackupSection.preferences
                  ? Text(t.preferencesDescription)
                  : switch (count(section)) {
                      final int value => Text(
                        t.entryCount(count: formatter.format(value)),
                      ),
                      null => null,
                    },
              value: selected.contains(section),
              onChanged: !enabled
                  ? null
                  : (checked) {
                      final next = {...selected};
                      if (checked ?? false) {
                        next.add(section);
                      } else {
                        next.remove(section);
                      }
                      onChanged(next);
                    },
            ),
          ],
        ],
      ),
    );
  }
}
