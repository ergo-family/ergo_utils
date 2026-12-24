import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoNumFormatX', () {
    group('ergoFormatCompact', () {
      test('returns small numbers as-is', () {
        expect(0.ergoFormatCompact(), '0');
        expect(1.ergoFormatCompact(), '1');
        expect(999.ergoFormatCompact(), '999');
        expect(500.5.ergoFormatCompact(), '500.5');
      });

      test('formats thousands', () {
        expect(1000.ergoFormatCompact(), '1K');
        expect(1500.ergoFormatCompact(), '1.5K');
        expect(12500.ergoFormatCompact(), '12.5K');
        expect(999999.ergoFormatCompact(), '1000K');
      });

      test('formats millions', () {
        expect(1000000.ergoFormatCompact(), '1M');
        expect(1500000.ergoFormatCompact(), '1.5M');
        expect(2300000.ergoFormatCompact(), '2.3M');
      });

      test('formats billions', () {
        expect(1000000000.ergoFormatCompact(), '1B');
        expect(2300000000.ergoFormatCompact(), '2.3B');
      });

      test('formats trillions', () {
        expect(1000000000000.ergoFormatCompact(), '1T');
        expect(1500000000000.ergoFormatCompact(), '1.5T');
      });

      test('handles negatives', () {
        expect((-1500).ergoFormatCompact(), '-1.5K');
        expect((-1500000).ergoFormatCompact(), '-1.5M');
      });

      test('drops trailing zeros', () {
        expect(1000.ergoFormatCompact(), '1K');
        expect(1000000.ergoFormatCompact(), '1M');
      });

      test('respects precision', () {
        expect(1500.ergoFormatCompact(precision: 0), '2K');
        expect(1500.ergoFormatCompact(precision: 2), '1.5K');
        expect(1234567.ergoFormatCompact(precision: 2), '1.23M');
      });

      test('throws on negative precision', () {
        expect(
            () => 1000.ergoFormatCompact(precision: -1), throwsArgumentError);
      });
    });

    group('ergoFormatBytes', () {
      test('formats bytes', () {
        expect(0.ergoFormatBytes(), '0 B');
        expect(1.ergoFormatBytes(), '1 B');
        expect(512.ergoFormatBytes(), '512 B');
        expect(1023.ergoFormatBytes(), '1023 B');
      });

      test('formats KB in binary (default)', () {
        expect(1024.ergoFormatBytes(), '1 KB');
        expect(1536.ergoFormatBytes(), '1.5 KB');
        expect(2048.ergoFormatBytes(), '2 KB');
      });

      test('formats KB in decimal (SI)', () {
        expect(1000.ergoFormatBytes(decimal: true), '1 KB');
        expect(1500.ergoFormatBytes(decimal: true), '1.5 KB');
      });

      test('formats MB, GB, TB (binary)', () {
        expect(1048576.ergoFormatBytes(), '1 MB');
        expect(1073741824.ergoFormatBytes(), '1 GB');
        expect(1099511627776.ergoFormatBytes(), '1 TB');
      });

      test('formats MB, GB, TB (decimal)', () {
        expect(1000000.ergoFormatBytes(decimal: true), '1 MB');
        expect(1000000000.ergoFormatBytes(decimal: true), '1 GB');
        expect(1000000000000.ergoFormatBytes(decimal: true), '1 TB');
      });

      test('handles negatives', () {
        expect((-512).ergoFormatBytes(), '-512 B');
        expect((-1536).ergoFormatBytes(), '-1.5 KB');
      });

      test('respects precision', () {
        expect(1536.ergoFormatBytes(precision: 0), '2 KB');
        expect(1536.ergoFormatBytes(precision: 2), '1.5 KB');
      });

      test('throws on negative precision', () {
        expect(() => 1024.ergoFormatBytes(precision: -1), throwsArgumentError);
      });
    });
  });
}
