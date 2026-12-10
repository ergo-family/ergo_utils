import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoNumX', () {
    group('ergoClamp', () {
      test('clamps values above max', () {
        expect(1.5.ergoClamp(0, 1), 1.0);
        expect(100.ergoClamp(0, 10), 10.0);
      });

      test('clamps values below min', () {
        expect((-0.5).ergoClamp(0, 1), 0.0); // ← parens added
        expect((-100).ergoClamp(-10, 10), -10.0); // ← parens added
      });

      test('leaves values within range unchanged', () {
        expect(0.0.ergoClamp(0, 1), 0.0);
        expect(0.5.ergoClamp(0, 1), 0.5);
        expect(1.0.ergoClamp(0, 1), 1.0);
        expect(5.ergoClamp(1, 10), 5.0);
      });

      test('returns a double even when called on an int', () {
        expect(0.ergoClamp(0, 1), isA<double>());
        expect(1.ergoClamp(0, 1), 1.0);
      });

      test('throws if min > max', () {
        expect(() => 5.ergoClamp(10, 1), throwsArgumentError);
      });
    });

    group('ergoIsBetween', () {
      test('returns true for values within bounds', () {
        expect(5.ergoIsBetween(1, 10), isTrue);
        expect(5.0.ergoIsBetween(1.0, 10.0), isTrue);
      });

      test('is inclusive of the bounds', () {
        expect(1.ergoIsBetween(1, 10), isTrue);
        expect(10.ergoIsBetween(1, 10), isTrue);
        expect(5.ergoIsBetween(5, 5), isTrue);
      });

      test('returns false for values outside bounds', () {
        expect(0.ergoIsBetween(1, 10), isFalse);
        expect(11.ergoIsBetween(1, 10), isFalse);
      });

      test('handles mixed int and double types', () {
        expect(5.ergoIsBetween(1.0, 10.0), isTrue);
        expect(5.5.ergoIsBetween(1, 10), isTrue);
      });
    });

    group('ergoRoundTo', () {
      test('rounds to the given number of decimal places', () {
        expect(3.14159.ergoRoundTo(2), 3.14);
        expect(3.14159.ergoRoundTo(3), 3.142);
        expect(3.14159.ergoRoundTo(0), 3.0);
      });

      test('handles exact halves by rounding away from zero', () {
        expect(2.5.ergoRoundTo(0), 3.0);
        expect(-2.5.ergoRoundTo(0), -3.0);
      });

      test('handles floating-point representation edge cases', () {
        expect(1.005.ergoRoundTo(2), 1.01);
      });

      test('handles negative values', () {
        expect(-1.234.ergoRoundTo(1), -1.2);
        expect(-1.235.ergoRoundTo(2), -1.24);
      });

      test('handles large values', () {
        expect(1234567.891.ergoRoundTo(2), 1234567.89);
      });

      test('throws on negative places', () {
        expect(() => 1.23.ergoRoundTo(-1), throwsArgumentError);
      });
    });

    group('ergoToCommaString', () {
      test('formats small integers without commas', () {
        expect(0.ergoToCommaString(), '0');
        expect(42.ergoToCommaString(), '42');
        expect(999.ergoToCommaString(), '999');
      });

      test('formats thousands with commas', () {
        expect(1000.ergoToCommaString(), '1,000');
        expect(1234.ergoToCommaString(), '1,234');
        expect(999999.ergoToCommaString(), '999,999');
      });

      test('formats millions and billions', () {
        expect(1234567.ergoToCommaString(), '1,234,567');
        expect(1234567890.ergoToCommaString(), '1,234,567,890');
      });

      test('formats negative integers', () {
        expect((-1234).ergoToCommaString(), '-1,234');
        expect((-1234567).ergoToCommaString(), '-1,234,567');
      });

      test('preserves fractional parts', () {
        expect(1234.56.ergoToCommaString(), '1,234.56');
        expect((-1234.56).ergoToCommaString(), '-1,234.56');
      });
    });

    group('ergoToPercent', () {
      test('defaults to 1 decimal place', () {
        expect(0.456.ergoToPercent(), '45.6%');
        expect(0.0.ergoToPercent(), '0.0%');
        expect(1.0.ergoToPercent(), '100.0%');
      });

      test('accepts custom decimal places', () {
        expect(0.456.ergoToPercent(decimals: 0), '46%');
        expect(0.456.ergoToPercent(decimals: 2), '45.60%');
      });

      test('handles values above 1.0', () {
        expect(1.5.ergoToPercent(), '150.0%');
        expect(2.5.ergoToPercent(decimals: 0), '250%');
      });

      test('handles negative values', () {
        expect((-0.25).ergoToPercent(decimals: 0), '-25%');
      });
    });
  });
}
