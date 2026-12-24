import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoStringConvertX', () {
    group('ergoTryInt', () {
      test('parses valid integers', () {
        expect('42'.ergoTryInt, 42);
        expect('-10'.ergoTryInt, -10);
        expect('0'.ergoTryInt, 0);
      });

      test('returns null for invalid integers', () {
        expect('3.14'.ergoTryInt, isNull);
        expect('42a'.ergoTryInt, isNull);
        expect(''.ergoTryInt, isNull);
        expect('   '.ergoTryInt, isNull);
      });
    });

    group('ergoTryDouble', () {
      test('parses valid doubles', () {
        expect('3.14'.ergoTryDouble, 3.14);
        expect('42'.ergoTryDouble, 42.0);
        expect('-0.5'.ergoTryDouble, -0.5);
      });

      test('returns null for invalid doubles', () {
        expect('3.14a'.ergoTryDouble, isNull);
        expect(''.ergoTryDouble, isNull);
      });
    });

    group('ergoTryBool', () {
      test('parses valid booleans', () {
        expect('true'.ergoTryBool, isTrue);
        expect('True'.ergoTryBool, isTrue);
        expect('T'.ergoTryBool, isTrue);
        expect('1'.ergoTryBool, isTrue);

        expect('false'.ergoTryBool, isFalse);
        expect('False'.ergoTryBool, isFalse);
        expect('F'.ergoTryBool, isFalse);
        expect('0'.ergoTryBool, isFalse);
      });

      test('returns null for invalid booleans', () {
        expect('yes'.ergoTryBool, isNull);
        expect('no'.ergoTryBool, isNull);
        expect('2'.ergoTryBool, isNull);
        expect(''.ergoTryBool, isNull);
      });
    });

    group('ergoTryDateTime', () {
      test('parses valid ISO-8601 strings', () {
        final date = '2026-12-10T10:00:00Z'.ergoTryDateTime;
        expect(date, isNotNull);
        expect(date!.year, 2026);
        expect(date.month, 12);
        expect(date.day, 10);
      });

      test('returns null for invalid dates', () {
        expect('not a date'.ergoTryDateTime, isNull);
        expect(''.ergoTryDateTime, isNull);
      });
    });

    group('ergoTryColor', () {
      test('parses 6-digit hex with #', () {
        expect('#FF0000'.ergoTryColor, 0xFFFF0000);
      });

      test('parses 6-digit hex without #', () {
        expect('FF0000'.ergoTryColor, 0xFFFF0000);
      });

      test('parses 3-digit shorthand hex', () {
        expect('#F00'.ergoTryColor, 0xFFFF0000);
        expect('F00'.ergoTryColor, 0xFFFF0000);
      });

      test('parses 8-digit hex with alpha', () {
        expect('#80FF0000'.ergoTryColor, 0x80FF0000);
      });

      test('returns null for invalid hex', () {
        expect('#GGGGGG'.ergoTryColor, isNull);
        expect('#FF00'.ergoTryColor, isNull);
        expect(''.ergoTryColor, isNull);
      });
    });

    group('ergoTryUri', () {
      test('parses valid URIs', () {
        final uri = 'https://example.com/path'.ergoTryUri;
        expect(uri, isNotNull);
        expect(uri!.host, 'example.com');
        expect(uri.path, '/path');
      });

      test('parses URIs with query and fragment', () {
        final uri = 'https://example.com/search?q=test#results'.ergoTryUri;
        expect(uri, isNotNull);
        expect(uri!.query, 'q=test');
        expect(uri.fragment, 'results');
      });

      test('parses mailto and tel URIs', () {
        expect('mailto:a@b.com'.ergoTryUri, isNotNull);
        expect('tel:+1234567890'.ergoTryUri, isNotNull);
      });

      test('returns null for empty and whitespace-only', () {
        expect(''.ergoTryUri, isNull);
        expect('   '.ergoTryUri, isNull);
      });

      test('returns null for raw whitespace in the URL', () {
        expect('http://example .com'.ergoTryUri, isNull);
        expect('http://example.com/a b'.ergoTryUri, isNull);
        expect('http://exa\tmple.com'.ergoTryUri, isNull);
      });

      test('returns null for malformed percent-encoding', () {
        expect('http://example.com/%ZZ'.ergoTryUri, isNull);
        expect('http://example.com/%'.ergoTryUri, isNull);
        expect('http://example.com/50%'.ergoTryUri, isNull);
      });

      test('accepts correctly percent-encoded spaces', () {
        final uri = 'http://example.com/a%20b'.ergoTryUri;
        expect(uri, isNotNull);
        expect(uri!.path, '/a%20b');
      });

      test('trims surrounding whitespace before parsing', () {
        final uri = '  https://example.com  '.ergoTryUri;
        expect(uri, isNotNull);
        expect(uri!.host, 'example.com');
      });
    });

    group('ergoWords', () {
      test('splits on whitespace', () {
        expect('hello world'.ergoWords, ['hello', 'world']);
        expect('  hello   world  '.ergoWords, ['hello', 'world']);
        expect('hello\nworld'.ergoWords, ['hello', 'world']);
      });

      test('handles empty strings', () {
        expect(''.ergoWords, isEmpty);
        expect('   '.ergoWords, isEmpty);
      });
    });

    group('ergoDigitsOnly', () {
      test('extracts only digits', () {
        expect('a1b2c3'.ergoDigitsOnly, '123');
        expect('123'.ergoDigitsOnly, '123');
        expect('abc'.ergoDigitsOnly, '');
      });
    });

    group('ergoRemoveWhitespace', () {
      test('removes all whitespace', () {
        expect(' a b '.ergoRemoveWhitespace, 'ab');
        expect('a\nb\tc'.ergoRemoveWhitespace, 'abc');
      });
    });

    group('ergoCollapseWhitespace', () {
      test('collapses and trims', () {
        expect('  hello   world  '.ergoCollapseWhitespace, 'hello world');
        expect('a\n\tb'.ergoCollapseWhitespace, 'a b');
      });
    });
  });
}
