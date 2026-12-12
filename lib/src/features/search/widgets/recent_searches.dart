import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/theme/app_shapes.dart';
import 'package:aftertone/src/widgets/app_section_heading.dart';
import 'package:aftertone/src/widgets/app_skeleton.dart';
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
    final t = context.t.search;
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: AppSectionHeading(t.history.title)),
            TextButton(onPressed: onClear, child: Text(t.history.clear)),
          ],
        ),
        const SizedBox(height: 8),
        for (final (index, query) in queries.indexed) ...[
          if (index > 0) const Divider(indent: 72, endIndent: 16),
          Material(
            key: ValueKey(query),
            color: scheme.surface,
            shape: const RoundedRectangleBorder(
              borderRadius: AppShapes.songTile,
            ),
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 4,
              ),
              minLeadingWidth: 44,
              horizontalTitleGap: 12,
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
                tooltip: t.history.remove,
                icon: const Icon(Icons.close_rounded),
                onPressed: () => onRemove(query),
              ),
              onTap: () => onSearch(query),
            ),
          ),
        ],
      ],
    );
  }
}

class RecentSearchesSkeleton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      AppSectionHeading(context.t.search.history.title),
      const SizedBox(height: 8),
      AppSkeleton(
        child: Column(
          children: [
            for (var index = 0; index < 4; index++) ...[
              if (index > 0) const Divider(indent: 72, endIndent: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  children: [
                    AppSkeletonBlock(width: 44, height: 44, radius: 14),
                    SizedBox(width: 12),
                    Expanded(child: AppSkeletonLine(fraction: 0.72)),
                    SizedBox(width: 12),
                    AppSkeletonBlock(width: 24, height: 24),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    ],
  );
}
