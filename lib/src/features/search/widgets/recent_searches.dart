import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/theme/app_shapes.dart';
import 'package:aftertone/src/widgets/app_section_heading.dart';
import 'package:material_ui/material_ui.dart';

class RecentSearches extends StatelessWidget {
  const new({
    super.key,
    required this.queries,
    required this.onSearch,
    required this.onRemove,
    required this.onClear,
  });

  final List<String> queries;
  final ValueChanged<String> onSearch;
  final ValueChanged<String> onRemove;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final t = context.t.lyrics;
    final scheme = Theme.of(context).colorScheme;
    const shape = RoundedRectangleBorder(borderRadius: AppShapes.songTile);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: AppSectionHeading(t.recentSearches)),
            TextButton(onPressed: onClear, child: Text(t.clearSearchHistory)),
          ],
        ),
        const SizedBox(height: 8),
        for (final query in queries)
          Material(
            key: ValueKey(query),
            color: scheme.surface,
            shape: shape,
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              shape: shape,
              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHigh,
                  borderRadius: AppShapes.songTile,
                ),
                child: Icon(
                  Icons.history_rounded,
                  color: scheme.onSurfaceVariant,
                ),
              ),
              title: Text(query, maxLines: 2, overflow: TextOverflow.ellipsis),
              trailing: IconButton(
                tooltip: t.removeSearch,
                icon: const Icon(Icons.close_rounded),
                onPressed: () => onRemove(query),
              ),
              onTap: () => onSearch(query),
            ),
          ),
      ],
    );
  }
}
