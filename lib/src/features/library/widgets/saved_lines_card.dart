import 'package:aftertone/src/core/extensions/context_extensions.dart';
import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/features/library/models/library_data.dart';
import 'package:aftertone/src/features/library/providers/library_provider.dart';
import 'package:aftertone/src/widgets/app_activity_indicator.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SavedLinesCard extends ConsumerStatefulWidget {
  const new({super.key, required this.selection});

  final SavedLines selection;

  @override
  ConsumerState<SavedLinesCard> createState() => _SavedLinesCardState();
}

class _SavedLinesCardState extends ConsumerState<SavedLinesCard> {
  bool _removing = false;

  Future<void> _remove() async {
    if (_removing) return;
    setState(() => _removing = true);
    try {
      await ref.read(libraryProvider.notifier).removeLines(widget.selection);
    } on Object {
      if (mounted) context.showMessage(context.t.common.saveError);
    } finally {
      if (mounted) setState(() => _removing = false);
    }
  }

  Future<void> _openStudio() async {
    if (_removing) return;
    await context.push('/studio', extra: widget.selection);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final selection = widget.selection;
    return Card(
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: _removing ? null : _openStudio,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.format_quote_rounded,
                    size: 36,
                    color: scheme.primary,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    selection.text,
                    maxLines: 8,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.music_note_rounded,
                          color: scheme.onPrimaryContainer,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              selection.song.trackName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleSmall,
                            ),
                            Text(
                              selection.song.artistName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const Divider(indent: 20, endIndent: 20),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
            child: Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton.icon(
                      onPressed: _removing ? null : _openStudio,
                      icon: const Icon(Icons.auto_awesome_outlined, size: 18),
                      label: Text(t.shareStudio.actions.createCard),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: t.library.savedLines.remove,
                  onPressed: _removing ? null : _remove,
                  icon: _removing
                      ? const AppActivityIndicator(size: 18)
                      : const Icon(Icons.delete_outline_rounded),
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
