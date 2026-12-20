import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/loading/app_loading.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/lyrics/providers/lyrics_providers.dart';
import 'package:aftertone/src/features/settings/widgets/clear_cache_sheet.dart';
import 'package:aftertone/src/features/settings/widgets/settings_detail_scaffold.dart';
import 'package:aftertone/src/theme/app_shapes.dart';
import 'package:aftertone/src/widgets/app_activity_indicator.dart';
import 'package:aftertone/src/widgets/app_content_reveal.dart';
import 'package:aftertone/src/widgets/app_skeleton.dart';
import 'package:aftertone/src/widgets/app_state_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class CacheScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<CacheScreen> createState() => _CacheScreenState();
}

class _CacheScreenState extends ConsumerState<CacheScreen> {
  bool _clearing = false;

  String _formatSize(int bytes) {
    final formatter = NumberFormat('0.#', context.currentLocaleName);
    if (bytes < 1000) return '$bytes B';
    if (bytes < 1000000) return '${formatter.format(bytes / 1000)} KB';
    if (bytes < 1000000000) {
      return '${formatter.format(bytes / 1000000)} MB';
    }
    return '${formatter.format(bytes / 1000000000)} GB';
  }

  Future<void> _clear(int bytes) async {
    if (_clearing) return;
    setState(() => _clearing = true);
    try {
      final size = _formatSize(bytes);
      final confirmed = await showModalBottomSheet<bool>(
        context: context,
        useSafeArea: true,
        isScrollControlled: true,
        builder: (context) => ClearCacheSheet(size: size),
      );
      if (confirmed != true || !mounted) return;

      final repositoryFuture = ref.read(lyricsRepositoryProvider.future);
      await AppLoading.run(() async {
        final repository = await repositoryFuture;
        await repository.clearCache();
      });
      if (mounted) context.showSuccessMessage(context.t.settings.cache.cleared);
    } on Object {
      if (mounted) context.showErrorMessage(context.t.settings.cache.error);
    } finally {
      if (mounted) setState(() => _clearing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final usage = ref.watch(cacheUsageProvider);
    final data = usage.asData?.value;
    final total = data == null ? 0 : data.lyricsBytes + data.searchBytes;

    return PopScope<Object?>(
      canPop: !_clearing,
      child: SettingsDetailScaffold(
        title: t.settings.cache.title,
        backEnabled: !_clearing,
        bottomNavigationBar: data == null
            ? null
            : Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Divider(),
                  SafeArea(
                    top: false,
                    child: Center(
                      heightFactor: 1,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 580),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                          child: SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                              onPressed: _clearing || total == 0
                                  ? null
                                  : () => _clear(total),
                              icon: _clearing
                                  ? const AppActivityIndicator(size: 18)
                                  : const Icon(Icons.delete_outline_rounded),
                              label: Text(
                                _clearing
                                    ? t.common.loading
                                    : t.settings.cache.clear,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
        children: [
          AppContentReveal(
            loading: usage.isLoading && !usage.hasValue && !usage.hasError,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: usage.when(
                skipLoadingOnRefresh: true,
                skipLoadingOnReload: usage.hasValue || usage.hasError,
                loading: () => const [_CacheSkeleton()],
                error: (_, _) => [
                  AppErrorView(
                    message: t.settings.cache.loadError,
                    onRetry: () => ref.invalidate(cacheUsageProvider),
                    retrying: usage.isLoading,
                  ),
                ],
                data: (data) => [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Column(
                      children: [
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            borderRadius: AppShapes.controlGroup,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Icon(
                              Icons.storage_rounded,
                              size: 40,
                              color: scheme.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _formatSize(data.lyricsBytes + data.searchBytes),
                          textAlign: TextAlign.center,
                          style: theme.textTheme.displaySmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          t.settings.cache.cachedData,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    color: scheme.surfaceContainerLow,
                    child: Column(
                      children: [
                        _UsageTile(
                          icon: Icons.music_note_rounded,
                          title: t.settings.cache.lyrics,
                          size: _formatSize(data.lyricsBytes),
                        ),
                        const Divider(indent: 52, endIndent: 16),
                        _UsageTile(
                          icon: Icons.search_rounded,
                          title: t.settings.cache.searchResults,
                          size: _formatSize(data.searchBytes),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      t.settings.cache.sizeEstimate,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Card(
                    color: scheme.surfaceContainerLow,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 24,
                            child: Icon(
                              Icons.info_outline_rounded,
                              size: 20,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  t.settings.cache.explanation,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  t.settings.cache.librarySafe,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CacheSkeleton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const AppSkeleton(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              AppSkeletonBlock(width: 80, height: 80, radius: 16),
              SizedBox(height: 16),
              AppSkeletonBlock(width: 110, height: 36),
              SizedBox(height: 4),
              AppSkeletonBlock(width: 128, height: 16),
            ],
          ),
        ),
        SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              _CacheTileSkeleton(),
              Divider(indent: 52, endIndent: 16),
              _CacheTileSkeleton(),
            ],
          ),
        ),
        SizedBox(height: 8),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: AppSkeletonLine(fraction: 0.8, height: 12),
        ),
        SizedBox(height: 20),
        Card(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSkeletonLine(fraction: 0.9),
                SizedBox(height: 8),
                AppSkeletonLine(fraction: 0.75),
                SizedBox(height: 8),
                AppSkeletonLine(fraction: 0.5),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class _CacheTileSkeleton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    child: Row(
      children: [
        AppSkeletonBlock(width: 24, height: 24),
        SizedBox(width: 12),
        Expanded(child: AppSkeletonLine(fraction: 0.68)),
        SizedBox(width: 12),
        AppSkeletonBlock(width: 56, height: 16),
      ],
    ),
  );
}

class _UsageTile extends StatelessWidget {
  const new({required this.icon, required this.title, required this.size});

  final IconData icon;
  final String title;
  final String size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, size: 24, color: scheme.primary),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: theme.textTheme.bodyMedium)),
          const SizedBox(width: 12),
          Text(
            size,
            textAlign: TextAlign.end,
            style: theme.textTheme.labelLarge?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
