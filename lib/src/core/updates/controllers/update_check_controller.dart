import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Prevents overlapping automatic and manual checks or update dialogs.
class UpdateCheckController extends Notifier<bool> {
  @override
  bool build() => false;

  Future<void> run(Future<void> Function() action) async {
    if (state) return;
    state = true;
    try {
      await action();
    } finally {
      if (ref.mounted) state = false;
    }
  }
}
