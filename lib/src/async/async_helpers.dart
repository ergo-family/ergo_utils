import 'dart:async';

/// Retries a failing asynchronous [action] up to [maxAttempts] times.
///
/// If the [action] throws an error, it waits for [delay] and tries again.
/// If it fails on the final attempt, the last error is thrown.
///
/// Throws an [ArgumentError] if [maxAttempts] is less than 1.
///
/// ```dart
/// final data = await ergoRetry(
///   () => api.fetchData(),
///   maxAttempts: 3,
///   delay: const Duration(seconds: 2),
/// );
/// ```
Future<T> ergoRetry<T>(
  Future<T> Function() action, {
  int maxAttempts = 3,
  Duration delay = const Duration(milliseconds: 500),
}) async {
  if (maxAttempts < 1) {
    throw ArgumentError.value(
      maxAttempts,
      'maxAttempts',
      'Must be at least 1',
    );
  }

  var attempt = 0;
  while (true) {
    try {
      attempt++;
      return await action();
    } catch (e) {
      if (attempt >= maxAttempts) {
        rethrow;
      }
      if (delay > Duration.zero) {
        await Future<void>.delayed(delay);
      }
    }
  }
}

/// Extensions for [Future] to handle timeouts safely.
extension ErgoFutureX<T> on Future<T> {
  /// Resolves to the value of this future if it completes within [duration].
  ///
  /// If the future takes longer than [duration], it resolves to `null` instead
  /// of throwing a [TimeoutException].
  ///
  /// ```dart
  /// final data = await api.fetchData().ergoTimeoutOrNull(
  ///   const Duration(seconds: 5),
  /// );
  /// if (data == null) {
  ///   // Handle timeout or null result
  /// }
  /// ```
  Future<T?> ergoTimeoutOrNull(Duration duration) {
    // By converting the future to Future<T?> first, the `timeout` method
    // expects an onTimeout callback that returns FutureOr<T?>.
    // Returning `null` is now completely type-safe.
    final nullableFuture = then<T?>((value) => value);

    return nullableFuture.timeout(
      duration,
      onTimeout: () => null,
    );
  }
}
