import 'dart:async';

/// A reusable, trailing-edge debounce gate. Replacing or cancelling a wait
/// completes it with false, so callers never need to leave a future pending.
/// The caller owns the instance and any subsequently started work.
class Debouncer {
  new(this.duration);

  final Duration duration;
  Timer? _timer;
  Completer<bool>? _pending;

  Future<bool> wait() {
    cancel();
    final pending = Completer<bool>();
    _pending = pending;
    _timer = Timer(duration, () {
      _timer = null;
      _pending = null;
      pending.complete(true);
    });
    return pending.future;
  }

  void cancel() {
    _timer?.cancel();
    _timer = null;
    _pending?.complete(false);
    _pending = null;
  }
}
