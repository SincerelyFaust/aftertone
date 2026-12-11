import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/loading/app_loading.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/lyrics/providers/lyrics_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class ClearCacheTile extends ConsumerWidget {
  const new({super.key});

  Future<void> _clear(BuildContext context, WidgetRef ref) async {
    final t = context.t;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t.settings.cache.title),
        content: Text(t.settings.cache.confirmation),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(t.common.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(t.settings.cache.clear),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    try {
      final repositoryFuture = ref.read(lyricsRepositoryProvider.future);
      await AppLoading.run(() async {
        final repository = await repositoryFuture;
        await repository.clearCache();
      });
      if (context.mounted) {
        context.showMessage(context.t.settings.cache.cleared);
      }
    } on Object {
      if (context.mounted) context.showMessage(context.t.settings.cache.error);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t.settings.cache;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Card(
      color: scheme.surfaceContainerLow,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Icon(Icons.cleaning_services_outlined, color: scheme.primary),
        title: Text(t.title, style: theme.textTheme.titleMedium),
        subtitle: Text(t.description),
        onTap: () => _clear(context, ref),
      ),
    );
  }
}
