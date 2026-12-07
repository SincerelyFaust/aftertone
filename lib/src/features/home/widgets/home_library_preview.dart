import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:aftertone/src/theme/app_shapes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeLibraryPreview extends StatelessWidget {
  const new({super.key, required this.data});

  final LibraryData data;

  @override
  Widget build(BuildContext context) {
    final t = context.t.library;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        borderRadius: AppShapes.card,
        onTap: () => context.go('/library'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.collections_bookmark_outlined,
                    color: scheme.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(t.title, style: theme.textTheme.titleMedium),
                  ),
                  Icon(Icons.arrow_forward_rounded, color: scheme.primary),
                ],
              ),
              const SizedBox(height: 14),
              const Divider(),
              const SizedBox(height: 14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _LibraryCount(
                      icon: Icons.bookmark_border_rounded,
                      count: data.favourites.length,
                      label: t.savedSongs.title,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _LibraryCount(
                      icon: Icons.format_quote_rounded,
                      count: data.lines.length,
                      label: t.savedLines.title,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LibraryCount extends StatelessWidget {
  const new({required this.icon, required this.count, required this.label});

  final IconData icon;
  final int count;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 10,
          runSpacing: 4,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: AppShapes.small,
              ),
              child: Icon(icon, color: scheme.onPrimaryContainer, size: 20),
            ),
            Text('$count', style: theme.textTheme.headlineSmall),
          ],
        ),
        const SizedBox(height: 6),
        Text(label, style: theme.textTheme.bodySmall),
      ],
    );
  }
}
