import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:aftertone/src/widgets/empty_state_art.dart';
import 'package:material_ui/material_ui.dart';

/// Shared presentation for errors and empty states across screens.
class AppStateView extends StatelessWidget {
  const new({
    super.key,
    required this.icon,
    required this.title,
    this.description,
    this.actionLabel,
    this.onAction,
    this.isError = false,
  });

  final IconData icon;
  final String title;
  final String? description;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(26),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isError)
              CircleAvatar(
                radius: 46,
                backgroundColor: scheme.errorContainer,
                child: Icon(icon, color: scheme.onErrorContainer, size: 44),
              )
            else
              EmptyStateArt(icon: icon),
            const SizedBox(height: 20),
            Text(title, textAlign: TextAlign.center, style: text.titleLarge),
            if (description != null) ...[
              const SizedBox(height: 8),
              Text(
                description!,
                textAlign: TextAlign.center,
                style: text.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 20),
              if (isError)
                FilledButton.icon(
                  onPressed: onAction,
                  icon: const Icon(Icons.refresh),
                  label: Text(actionLabel!),
                )
              else
                FilledButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}

class AppErrorView extends StatelessWidget {
  const new({super.key, required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => AppStateView(
    icon: Icons.error_outline_rounded,
    title: context.t.common.error,
    description: message,
    actionLabel: onRetry == null ? null : context.t.common.retry,
    onAction: onRetry,
    isError: true,
  );
}

/// Compact empty state beneath an existing section heading.
class EmptySection extends StatelessWidget {
  const new({super.key, required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stacked =
              constraints.maxWidth < 240 ||
              MediaQuery.textScalerOf(context).scale(14) > 22;
          final art = EmptyStateArt(icon: icon, width: 84);
          final copy = Text(
            message,
            textAlign: stacked ? TextAlign.center : TextAlign.start,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          );
          if (stacked) {
            return Column(children: [art, const SizedBox(height: 12), copy]);
          }
          return Row(
            children: [
              art,
              const SizedBox(width: 16),
              Expanded(child: copy),
            ],
          );
        },
      ),
    );
  }
}
