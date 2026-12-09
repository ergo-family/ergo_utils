import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoStringFormatX', () {
    group('ergoTruncate', () {
      test('returns original string if shorter than maxLength', () {
        expect('hello'.ergoTruncate(10), 'hello');
      });

      test('truncates and appends ellipsis', () {
        expect('hello world'.ergoTruncate(8), 'hello w…');
      });

      test('includes ellipsis length in total length', () {
        final result = 'hello world'.ergoTruncate(5);
        expect(result.length, 5);
        expect(result, 'hell…');
      });

      test('handles custom ellipsis', () {
        expect('hello world'.ergoTruncate(8, ellipsis: '...'), 'hello...');
      });

      test('handles maxLength smaller than ellipsis', () {
        expect('hello'.ergoTruncate(2, ellipsis: '...'), '...');
      });

      test('handles empty string', () {
        expect(''.ergoTruncate(5), '');
      });

      test('handles zero or negative maxLength', () {
        expect('hello'.ergoTruncate(0), 'hello');
        expect('hello'.ergoTruncate(-5), 'hello');
      });
    });

    group('ergoTruncateMiddle', () {
      test('returns original string if shorter than maxLength', () {
        expect('hello'.ergoTruncateMiddle(10), 'hello');
      });

      test('truncates middle, keeping start and end', () {
        expect('abcdefghijklmno'.ergoTruncateMiddle(9), 'abcd…lmno');
      });

      test('handles even split', () {
        expect('abcdefghijklmno'.ergoTruncateMiddle(10), 'abcde…lmno');
      });

      test('handles custom ellipsis', () {
        expect(
          'abcdefghijklmno'.ergoTruncateMiddle(11, ellipsis: '...'),
          'abcd...lmno',
        );
      });

      test('handles maxLength smaller than ellipsis', () {
        expect('hello world'.ergoTruncateMiddle(2, ellipsis: '...'), '...');
      });
    });

    group('ergoMask', () {
      test('masks middle, keeping visible ends', () {
        expect('1234567890'.ergoMask(visibleEnd: 4), '******7890');
        expect(
          '1234567890'.ergoMask(visibleStart: 2, visibleEnd: 2),
          '12******90',
        );
      });

      test('returns unmasked if visibleStart + visibleEnd >= length', () {
        expect('12345'.ergoMask(visibleStart: 3, visibleEnd: 3), '12345');
      });

      test('handles custom mask string', () {
        expect('1234567890'.ergoMask(visibleEnd: 2, mask: 'x'), 'xxxxxxxx90');
      });

      test('handles empty string', () {
        expect(''.ergoMask(), '');
      });

      test('throws on negative visibleStart or visibleEnd', () {
        expect(() => 'test'.ergoMask(visibleStart: -1), throwsArgumentError);
        expect(() => 'test'.ergoMask(visibleEnd: -1), throwsArgumentError);
      });
    });

    group('ergoInitials', () {
      test('extracts first letter of first two words by default', () {
        expect('John Doe'.ergoInitials(), 'JD');
      });

      test('extracts custom count', () {
        expect('John Ronald Reuel Tolkien'.ergoInitials(count: 3), 'JRR');
      });

      test('handles single word', () {
        expect('John'.ergoInitials(), 'J');
      });

      test('handles empty string', () {
        expect(''.ergoInitials(), '');
      });

      test('handles multiple spaces', () {
        expect('  John   Doe  '.ergoInitials(), 'JD');
      });
    });

    group('ergoPluralize', () {
      test('returns singular for count 1', () {
        expect('item'.ergoPluralize(1), 'item');
      });

      test('returns plural (append s) for count != 1', () {
        expect('item'.ergoPluralize(0), 'items');
        expect('item'.ergoPluralize(2), 'items');
        expect('item'.ergoPluralize(-1), 'items');
      });

      test('uses custom plural suffix', () {
        expect('city'.ergoPluralize(2, plural: 'cities'), 'cities');
      });
    });

    group('ergoOrdinal', () {
      test('handles standard numbers', () {
        expect('1'.ergoOrdinal(), '1st');
        expect('2'.ergoOrdinal(), '2nd');
        expect('3'.ergoOrdinal(), '3rd');
        expect('4'.ergoOrdinal(), '4th');
        expect('11'.ergoOrdinal(), '11th');
        expect('12'.ergoOrdinal(), '12th');
        expect('13'.ergoOrdinal(), '13th');
        expect('21'.ergoOrdinal(), '21st');
        expect('22'.ergoOrdinal(), '22nd');
        expect('23'.ergoOrdinal(), '23rd');
        expect('101'.ergoOrdinal(), '101st');
      });

      test('handles negative numbers', () {
        expect('-1'.ergoOrdinal(), '-1st');
        expect('-2'.ergoOrdinal(), '-2nd');
        expect('-11'.ergoOrdinal(), '-11th');
      });

      test('handles non-numeric strings', () {
        expect('abc'.ergoOrdinal(), 'abc');
        expect('1.5'.ergoOrdinal(), '1.5');
      });
    });

    group('ergoPadLeft', () {
      test('pads string to the left', () {
        expect('42'.ergoPadLeft(5), '00042');
      });

      test('returns original if already longer than width', () {
        expect('12345'.ergoPadLeft(3), '12345');
      });

      test('uses custom padding', () {
        expect('42'.ergoPadLeft(5, padding: ' '), '   42');
      });
    });
  });
}
