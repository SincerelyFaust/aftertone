import 'dart:async';

import 'package:aftertone/src/widgets/updates/update_check.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Attempts a non-blocking startup check; the controller enforces its interval.
class UpdateCheckHost extends ConsumerStatefulWidget {
  const new({super.key, required this.navigatorKey, required this.child});

  final GlobalKey<NavigatorState> navigatorKey;
  final Widget child;

  @override
  ConsumerState<UpdateCheckHost> createState() => _UpdateCheckHostState();
}

class _UpdateCheckHostState extends ConsumerState<UpdateCheckHost> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final navigatorContext = widget.navigatorKey.currentContext;
      if (navigatorContext != null) {
        unawaited(checkForUpdates(navigatorContext, ref, automatic: true));
      }
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
