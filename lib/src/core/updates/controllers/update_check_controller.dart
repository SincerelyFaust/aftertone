import 'dart:async';

import 'package:aftertone/src/core/updates/models/app_release.dart';
import 'package:aftertone/src/core/updates/providers/update_preferences_provider.dart';
import 'package:aftertone/src/core/updates/services/update_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef UpdateCheckState = ({bool checking, int cooldownSeconds});

/// Coordinates automatic and manual checks, including their shared cooldown.
class UpdateCheckController extends Notifier<UpdateCheckState> {
  static const _manualCooldown = Duration(minutes: 1);
  static const _automaticInterval = Duration(hours: 6);

  Timer? _timer;
  DateTime? _retryAfter;
  DateTime? _lastSuccess;
  bool _loaded = false;

  @override
  UpdateCheckState build() {
    ref.onDispose(() => _timer?.cancel());
    return (checking: false, cooldownSeconds: 0);
  }

  int get _remainingSeconds {
    final milliseconds = _retryAfter?.difference(DateTime.now()).inMilliseconds;
    return milliseconds == null || milliseconds <= 0
        ? 0
        : (milliseconds / 1000).ceil();
  }

  void _publish({required bool checking}) {
    final remaining = _remainingSeconds;
    state = (checking: checking, cooldownSeconds: remaining);
    if (remaining == 0) {
      _timer?.cancel();
      _timer = null;
    } else {
      _timer ??= Timer.periodic(const Duration(seconds: 1), (_) {
        if (ref.mounted) _publish(checking: state.checking);
      });
    }
  }

  Future<void> _loadSchedule() async {
    if (_loaded) return;
    final preferences = ref.read(updatePreferencesProvider);
    try {
      _retryAfter = await preferences.getRetryAfter();
      _lastSuccess = await preferences.getLastSuccessfulCheck();
    } on Object {
      // Storage failure must not disable update checks for the session.
    }
    _loaded = true;
  }

  Future<void> _setCooldown(Duration duration) async {
    final deadline = DateTime.now().add(duration);
    _retryAfter = deadline;
    _publish(checking: true);
    try {
      await ref.read(updatePreferencesProvider).setRetryAfter(deadline);
    } on Object {
      // The in-memory deadline still protects this session.
    }
  }

  Future<void> run({
    required bool automatic,
    required Future<AppRelease?> Function() check,
    required Future<bool> Function(AppRelease?) onResult,
    required void Function() onError,
  }) async {
    if (state.checking || _remainingSeconds > 0) return;
    _publish(checking: true);
    try {
      await _loadSchedule();
      if (!ref.mounted || _remainingSeconds > 0) return;
      final lastSuccess = _lastSuccess;
      if (automatic &&
          lastSuccess != null &&
          DateTime.now().difference(lastSuccess) < _automaticInterval) {
        return;
      }

      // Persist before the request so restarting the app cannot bypass it.
      await _setCooldown(_manualCooldown);
      if (!ref.mounted) return;
      final AppRelease? result;
      try {
        result = await check();
      } on Object catch (error) {
        if (!ref.mounted) return;
        final retryAfter = error is UpdateCheckUnavailable
            ? error.retryAfter
            : null;
        await _setCooldown(
          retryAfter != null && retryAfter > _manualCooldown
              ? retryAfter
              : _manualCooldown,
        );
        if (ref.mounted) onError();
        return;
      }
      if (!ref.mounted) return;
      final checkedAt = DateTime.now();
      await _setCooldown(_manualCooldown);
      if (!ref.mounted) return;

      // A deferred notification must not suppress the next startup check.
      if (!await onResult(result) || !ref.mounted) return;
      _lastSuccess = checkedAt;
      try {
        await ref
            .read(updatePreferencesProvider)
            .setLastSuccessfulCheck(checkedAt);
      } on Object {
        // The in-memory timestamp still applies.
      }
    } finally {
      if (ref.mounted) _publish(checking: false);
    }
  }
}
