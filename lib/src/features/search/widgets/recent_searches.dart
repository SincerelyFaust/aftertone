import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/theme/app_shapes.dart';
import 'package:aftertone/src/widgets/app_section_heading.dart';
import 'package:aftertone/src/widgets/app_skeleton.dart';
import 'package:material_ui/material_ui.dart';

const _horizontalPadding = 8.0;
const _iconSize = 24.0;
const _actionSize = 48.0;
const _titleGap = 12.0;
const _minTileHeight = 54.0;
const _contentPadding = EdgeInsets.symmetric(
  horizontal: _horizontalPadding,
  vertical: 2,
);
const _separator = Divider(
  indent: _horizontalPadding + _iconSize + _titleGap,
  endIndent: _horizontalPadding + (_actionSize - _iconSize) / 2,
);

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
          if (index > 0) _separator,
          Material(
            key: ValueKey(query),
            color: scheme.surface,
            shape: const RoundedRectangleBorder(
              borderRadius: AppShapes.songTile,
            ),
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: _contentPadding,
              minVerticalPadding: 6,
              minTileHeight: _minTileHeight,
              minLeadingWidth: _iconSize,
              horizontalTitleGap: _titleGap,
              leading: Icon(
                Icons.history_rounded,
                color: scheme.onSurfaceVariant,
                size: _iconSize,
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
      Row(
        children: [
          Expanded(child: AppSectionHeading(context.t.search.history.title)),
          const SizedBox(width: 48, height: 48),
        ],
      ),
      const SizedBox(height: 8),
      AppSkeleton(
        child: Column(
          children: [
            for (var index = 0; index < 4; index++) ...[
              if (index > 0) _separator,
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: _minTileHeight),
                child: const Padding(
                  padding: _contentPadding,
                  child: Row(
                    children: [
                      AppSkeletonBlock(
                        width: _iconSize,
                        height: _iconSize,
                        radius: 12,
                      ),
                      SizedBox(width: _titleGap),
                      Expanded(child: AppSkeletonLine(fraction: 0.72)),
                      SizedBox(width: _titleGap),
                      SizedBox(
                        width: _actionSize,
                        child: Center(
                          child: AppSkeletonBlock(
                            width: _iconSize,
                            height: _iconSize,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    ],
  );
}
