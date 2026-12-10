import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ergoRetry', () {
    test('returns the value immediately if successful', () async {
      var attempts = 0;
      final result = await ergoRetry(() async {
        attempts++;
        return 'Success';
      });

      expect(result, 'Success');
      expect(attempts, 1);
    });

    test('retries and succeeds on the second attempt', () async {
      var attempts = 0;
      final result = await ergoRetry(
        () async {
          attempts++;
          if (attempts < 2) throw Exception('Fail');
          return 'Success';
        },
        delay: Duration.zero, // Skip delay for fast test
      );

      expect(result, 'Success');
      expect(attempts, 2);
    });

    test('throws the last error if all attempts fail', () async {
      var attempts = 0;
      await expectLater(
        ergoRetry<void>(
          () async {
            attempts++;
            throw Exception('Fail $attempts');
          },
          maxAttempts: 3,
          delay: Duration.zero,
        ),
        throwsA(
          isA<Exception>().having(
            (e) => e.toString(),
            'message',
            'Exception: Fail 3',
          ),
        ),
      );

      // Ensure it actually ran 3 times (now safe because we awaited the future)
      expect(attempts, 3);
    });

    test('throws ArgumentError if maxAttempts is less than 1', () async {
      expect(
        () => ergoRetry(() async {}, maxAttempts: 0),
        throwsArgumentError,
      );
    });

    test('respects the delay duration', () async {
      final stopwatch = Stopwatch()..start();

      // We expect the retry to fail and throw the final exception
      await expectLater(
        ergoRetry<void>(
          () async => throw Exception('Fail'),
          maxAttempts: 2,
          delay: const Duration(milliseconds: 50),
        ),
        throwsException,
      );

      stopwatch.stop();

      // Should have delayed at least 50ms
      expect(stopwatch.elapsedMilliseconds, greaterThanOrEqualTo(50));
    });
  });

  group('Future.ergoTimeoutOrNull', () {
    test('returns the value if it completes within the duration', () async {
      final future = Future.delayed(const Duration(milliseconds: 10), () => 42);
      final result = await future.ergoTimeoutOrNull(const Duration(seconds: 1));

      expect(result, 42);
    });

    test('returns null if the future times out', () async {
      final future = Future.delayed(const Duration(seconds: 10), () => 42);
      final result =
          await future.ergoTimeoutOrNull(const Duration(milliseconds: 10));

      expect(result, isNull);
    });

    test('preserves types correctly', () async {
      final future = Future.value('String value');
      final result = await future.ergoTimeoutOrNull(const Duration(seconds: 1));

      // The compiler knows result is String? (nullable String)
      expect(result, isA<String?>());
      expect(result, 'String value');
    });

    test('handles futures that complete with an error', () async {
      final future = Future<int>.error(Exception('Boom'));

      expect(
        () => future.ergoTimeoutOrNull(const Duration(seconds: 1)),
        throwsException,
      );
    });
  });
}
