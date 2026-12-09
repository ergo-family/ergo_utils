import 'dart:async';

import 'package:flutter/foundation.dart';

/// A cancellable and callable timer returned by [ergoDebounce] and [ergoThrottle].
///
/// Because it implements `call()`, it can be used exactly like a standard
/// `VoidCallback` (e.g., passed directly to `onTap` or `onChanged`).
///
/// ```dart
/// final search = ergoDebounce(() => print('searched'), const Duration(milliseconds: 300));
///
/// // Usage as a callback
/// TextField(onChanged: (val) => search());
///
/// // Usage as a cleanup
/// @override
/// void dispose() {
///   search.cancel();
///   super.dispose();
/// }
/// ```
class ErgoTimer {
  ErgoTimer._(this._action, this._duration, this._isThrottle);

  final VoidCallback _action;
  final Duration _duration;
  final bool _isThrottle;

  Timer? _timer;
  bool _isLocked = false;

  /// Triggers the timer.
  ///
  /// For a debounce, this cancels the previous pending execution and starts a
  /// new wait period.
  /// For a throttle, this executes immediately and then locks the timer for
  /// the given duration.
  void call() {
    if (_isThrottle) {
      if (_isLocked) return;
      _action();
      _isLocked = true;
      _timer = Timer(_duration, () {
        _isLocked = false;
      });
    } else {
      _timer?.cancel();
      _timer = Timer(_duration, _action);
    }
  }

  /// Cancels any pending execution and frees the internal timer.
  ///
  /// Always call this in `dispose()` to prevent memory leaks if the caller
  /// is destroyed before the duration elapses.
  void cancel() {
    _timer?.cancel();
    _timer = null;
    _isLocked = false;
  }

  /// Whether the debounce is currently waiting to fire.
  bool get isActive => _timer?.isActive ?? false;
}

/// Creates a debounced callback.
///
/// The returned [ErgoTimer] can be called multiple times rapidly, but will only
/// execute the [action] once the [duration] has passed *without* any new calls.
///
/// This is perfect for search inputs, auto-saving, or window resize events.
///
/// Remember to call `.cancel()` in `dispose()` if the owner of this timer is
/// a Widget that might be destroyed before the timer fires.
ErgoTimer ergoDebounce(VoidCallback action, Duration duration) {
  return ErgoTimer._(action, duration, false);
}

/// Creates a throttled callback.
///
/// The returned [ErgoTimer] executes the [action] immediately, but ignores
/// subsequent calls until the [duration] has passed.
///
/// This is perfect for scroll events, drag updates, or preventing button
/// double-taps.
ErgoTimer ergoThrottle(VoidCallback action, Duration duration) {
  return ErgoTimer._(action, duration, true);
}
