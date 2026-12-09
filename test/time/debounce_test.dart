import 'package:ergo_utils/ergo_utils.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ergoDebounce', () {
    test('executes action once after duration', () {
      fakeAsync((async) {
        var count = 0;
        final debounce = ergoDebounce(
          () => count++,
          const Duration(milliseconds: 300),
        );

        debounce();
        expect(count, 0);
        async.elapse(const Duration(milliseconds: 200));
        expect(count, 0);
        async.elapse(const Duration(milliseconds: 100));
        expect(count, 1);
      });
    });

    test('cancels previous pending execution on rapid calls', () {
      fakeAsync((async) {
        var count = 0;
        final debounce = ergoDebounce(
          () => count++,
          const Duration(milliseconds: 300),
        );

        debounce();
        async.elapse(const Duration(milliseconds: 200));
        debounce(); // Resets the 300ms wait
        async.elapse(const Duration(milliseconds: 200));
        expect(count, 0);
        async.elapse(const Duration(milliseconds: 100));
        expect(count, 1);
      });
    });

    test('cancel() prevents execution', () {
      fakeAsync((async) {
        var count = 0;
        final debounce = ergoDebounce(
          () => count++,
          const Duration(milliseconds: 300),
        );

        debounce();
        debounce.cancel();
        async.elapse(const Duration(milliseconds: 400));
        expect(count, 0);
      });
    });

    test('isActive reflects waiting state', () {
      fakeAsync((async) {
        final debounce = ergoDebounce(() {}, const Duration(milliseconds: 300));

        expect(debounce.isActive, isFalse);
        debounce();
        expect(debounce.isActive, isTrue);
        async.elapse(const Duration(milliseconds: 300));
        expect(debounce.isActive, isFalse);
      });
    });
  });

  group('ergoThrottle', () {
    test('executes first call immediately, ignores subsequent calls', () {
      fakeAsync((async) {
        var count = 0;
        final throttle = ergoThrottle(
          () => count++,
          const Duration(milliseconds: 300),
        );

        throttle();
        expect(count, 1); // Immediate

        throttle();
        expect(count, 1); // Ignored

        async.elapse(const Duration(milliseconds: 200));
        throttle();
        expect(count, 1); // Still ignored

        async.elapse(const Duration(milliseconds: 100));
        expect(count, 1); // Window passed, but no call triggered

        throttle();
        expect(count, 2); // Immediate again
      });
    });

    test('cancel() unlocks the throttle', () {
      fakeAsync((async) {
        var count = 0;
        final throttle = ergoThrottle(
          () => count++,
          const Duration(milliseconds: 300),
        );

        throttle();
        expect(count, 1);

        throttle.cancel();

        throttle(); // Should be treated as first call
        expect(count, 2);
      });
    });
  });
}
