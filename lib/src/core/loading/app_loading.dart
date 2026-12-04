import 'dart:async';

import 'package:aftertone/src/core/localization/generated/strings.g.dart';
import 'package:flutter/foundation.dart';

/// Centralized, app-wide progress indicator. No screen-level Stack or overlay
/// widget is needed: call `AppLoading.run(() async { ... }, message: '...')`.
/// The overlay is displayed only for slow operations and kept visible briefly
/// once shown to prevent a distracting flash on quick operations.
class AppLoading {
  new _();

  static final ValueNotifier<String?> message = ValueNotifier<String?>(null);
  static final Map<int, String> _active = {};
  static int _nextId = 0;
  static Timer? _revealTimer;
  static DateTime? _visibleSince;

  static const Duration revealDelay = Duration(milliseconds: 140);
  static const Duration minimumVisible = Duration(milliseconds: 360);

  static bool get isBusy => _active.isNotEmpty;

  /// For operations requiring explicit lifecycle control. Prefer [run].
  static int show([String? text]) {
    final label = text ?? t.common.loading;
    final id = ++_nextId;
    _active[id] = label;
    if (message.value != null) {
      message.value = label;
    } else {
      _revealTimer ??= Timer(revealDelay, () {
        _revealTimer = null;
        if (_active.isNotEmpty) {
          _visibleSince = DateTime.now();
          message.value = _active.values.last;
        }
      });
    }
    return id;
  }

  static Future<void> hide(int id) async {
    if (_active.remove(id) == null) return;
    if (_active.isNotEmpty) {
      if (message.value != null) message.value = _active.values.last;
      return;
    }
    _revealTimer?.cancel();
    _revealTimer = null;
    final shownAt = _visibleSince;
    if (shownAt != null) {
      final remaining = minimumVisible - DateTime.now().difference(shownAt);
      if (remaining > Duration.zero) await Future<void>.delayed(remaining);
    }
    // A second operation may have started during the minimum visible period.
    if (_active.isEmpty) {
      message.value = null;
      _visibleSince = null;
    }
  }

  static Future<T> run<T>(
    Future<T> Function() operation, {
    String? message,
  }) async {
    final token = show(message);
    try {
      return await operation();
    } finally {
      await hide(token);
    }
  }
}
