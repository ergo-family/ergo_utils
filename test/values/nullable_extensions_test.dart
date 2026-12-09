import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoNullableX<T>', () {
    group('letErgo', () {
      test('transforms non-null value', () {
        const int value = 42;
        expect(value.letErgo((v) => v * 2), 84);
      });

      test('returns null for null value', () {
        const int? value = null;
        expect(value.letErgo((v) => v * 2), isNull);
      });

      test('can change type', () {
        const int value = 42;
        final result = value.letErgo((v) => 'Value: $v');
        expect(result, 'Value: 42');
        expect(result, isA<String?>());
      });
    });

    group('orElse', () {
      test('returns value when non-null', () {
        const int value = 42;
        expect(value.orElse(0), 42);
      });

      test('returns fallback when null', () {
        const int? value = null;
        expect(value.orElse(0), 0);
      });
    });

    group('orNull', () {
      test('returns value when non-null', () {
        const int value = 42;
        expect(value.orNull, 42);
      });

      test('returns null when null', () {
        const int? value = null;
        expect(value.orNull, isNull);
      });
    });

    group('isNotNull', () {
      test('is true when non-null', () {
        const int value = 42;
        expect(value.isNotNull, isTrue);
      });

      test('is false when null', () {
        const int? value = null;
        expect(value.isNotNull, isFalse);
      });
    });

    group('alsoErgo', () {
      test('runs side effect and returns original value when non-null', () {
        const int value = 42;
        var captured = 0;

        final result = value.alsoErgo((v) => captured = v);

        expect(captured, 42);
        expect(result, 42);
      });

      test('does not run side effect and returns null when null', () {
        const int? value = null;
        var called = false;

        final result = value.alsoErgo((v) => called = true);

        expect(called, isFalse);
        expect(result, isNull);
      });
    });
  });
}
