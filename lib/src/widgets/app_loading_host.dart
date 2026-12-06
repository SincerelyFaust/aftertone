import 'package:aftertone/src/core/loading/app_loading.dart';
import 'package:aftertone/src/widgets/app_activity_indicator.dart';
import 'package:material_ui/material_ui.dart';

/// Install once using MaterialApp.builder. Covers every route, including
/// drawers and dialogs, and intercepts taps while visible.
class AppLoadingHost extends StatelessWidget {
  const new({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<String?>(
    valueListenable: AppLoading.message,
    builder: (context, message, _) => Stack(
      children: [
        child,
        if (message != null) ...[
          Positioned.fill(
            child: ModalBarrier(
              dismissible: false,
              color: Theme.of(context).colorScheme.scrim
                  .withValues(alpha: 0.42),
            ),
          ),
          Positioned.fill(
            child: SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Semantics(
                    liveRegion: true,
                    label: message,
                    excludeSemantics: true,
                    child: Card(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 300),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 20,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const AppActivityIndicator(size: 32),
                              const SizedBox(width: 16),
                              Flexible(
                                child: Text(
                                  message,
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    ),
  );
}
