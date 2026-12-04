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
              color: Theme.of(context).colorScheme.scrim.withValues(alpha: 0.4),
            ),
          ),
          Positioned.fill(
            child: Center(
              child: Semantics(
                liveRegion: true,
                label: message,
                excludeSemantics: true,
                child: Card(
                  elevation: 7,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 270),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 26,
                        vertical: 24,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            'assets/branding/aftertone-logomark.png',
                            width: 44,
                            height: 44,
                          ),
                          const SizedBox(height: 12),
                          const AppActivityIndicator(size: 30),
                          const SizedBox(height: 16),
                          Text(
                            message,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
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
