import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoNullableStringX', () {
    group('isBlankErgo', () {
      test('returns true for null', () {
        String? value;
        expect(value.isBlankErgo, isTrue);
      });

      test('returns true for empty string', () {
        expect(''.isBlankErgo, isTrue);
      });

      test('returns true for whitespace-only strings', () {
        expect(' '.isBlankErgo, isTrue);
        expect('   '.isBlankErgo, isTrue);
        expect('\n'.isBlankErgo, isTrue);
        expect('\t\r\n'.isBlankErgo, isTrue);
      });

      test('returns false for strings with content', () {
        expect('a'.isBlankErgo, isFalse);
        expect(' a '.isBlankErgo, isFalse);
        expect('hello world'.isBlankErgo, isFalse);
        expect('0'.isBlankErgo, isFalse);
      });
    });

    group('isNotBlankErgo', () {
      test('is the exact inverse of isBlankErgo', () {
        String? nullValue;
        expect(nullValue.isNotBlankErgo, isFalse);
        expect(''.isNotBlankErgo, isFalse);
        expect('   '.isNotBlankErgo, isFalse);
        expect('a'.isNotBlankErgo, isTrue);
        expect(' a '.isNotBlankErgo, isTrue);
      });
    });

    group('ergoIsNullOrEmpty', () {
      test('returns true for null', () {
        String? value;
        expect(value.ergoIsNullOrEmpty, isTrue);
      });

      test('returns true for empty string', () {
        expect(''.ergoIsNullOrEmpty, isTrue);
      });

      test(
        'returns false for whitespace-only strings (unlike isBlankErgo)',
        () {
          expect(' '.ergoIsNullOrEmpty, isFalse);
          expect('   '.ergoIsNullOrEmpty, isFalse);
        },
      );

      test('returns false for strings with content', () {
        expect('a'.ergoIsNullOrEmpty, isFalse);
      });
    });

    group('ergoIsNotNullOrEmpty', () {
      test('is the exact inverse of ergoIsNullOrEmpty', () {
        String? nullValue;
        expect(nullValue.ergoIsNotNullOrEmpty, isFalse);
        expect(''.ergoIsNotNullOrEmpty, isFalse);
        expect(' '.ergoIsNotNullOrEmpty, isTrue); // whitespace counts
        expect('a'.ergoIsNotNullOrEmpty, isTrue);
      });
    });

    group('orIfBlankErgo', () {
      test('returns fallback for null', () {
        String? value;
        expect(value.orIfBlankErgo('default'), 'default');
      });

      test('returns fallback for empty and whitespace-only', () {
        expect(''.orIfBlankErgo('default'), 'default');
        expect('   '.orIfBlankErgo('default'), 'default');
      });

      test('returns original value for content', () {
        expect('hello'.orIfBlankErgo('default'), 'hello');
        expect(' a '.orIfBlankErgo('default'), ' a ');
      });

      test('handles empty fallback', () {
        String? value;
        expect(value.orIfBlankErgo(''), '');
      });
    });

    group('orIfNullErgo', () {
      test('returns fallback only for null', () {
        String? value;
        expect(value.orIfNullErgo('default'), 'default');
      });

      test('returns original value for empty and whitespace', () {
        expect(''.orIfNullErgo('default'), '');
        expect('   '.orIfNullErgo('default'), '   ');
      });

      test('returns original value for content', () {
        expect('hello'.orIfNullErgo('default'), 'hello');
      });
    });

    group('orEmpty', () {
      test('returns original for content', () {
        expect('hello'.orEmpty, 'hello');
        expect(' hello '.orEmpty, ' hello ');
      });

      test('returns empty string for null', () {
        String? nullValue;
        expect(nullValue.orEmpty, '');
      });

      test('returns empty string for empty and whitespace-only', () {
        expect(''.orEmpty, '');
        expect('   '.orEmpty, '');
        expect('\n\t'.orEmpty, '');
      });
    });

    group('orDash', () {
      test('returns original for content', () {
        expect('hello'.orDash, 'hello');
        expect(' hello '.orDash, ' hello ');
      });

      test('returns em dash for null', () {
        String? nullValue;
        expect(nullValue.orDash, '—');
      });

      test('returns em dash for empty and whitespace-only', () {
        expect(''.orDash, '—');
        expect('   '.orDash, '—');
        expect('\n'.orDash, '—');
      });
    });

    group('ergoOrElse', () {
      // ignore: deprecated_member_use_from_same_package
      test('is an alias of orIfBlankErgo', () {
        String? nullValue;
        // ignore: deprecated_member_use_from_same_package
        expect(nullValue.ergoOrElse('fallback'), 'fallback');
        // ignore: deprecated_member_use_from_same_package
        expect(''.ergoOrElse('fallback'), 'fallback');
        // ignore: deprecated_member_use_from_same_package
        expect('   '.ergoOrElse('fallback'), 'fallback');
        // ignore: deprecated_member_use_from_same_package
        expect('hello'.ergoOrElse('fallback'), 'hello');
      });
    });

    group('ergoTrimmedOrNull', () {
      test('trims content and returns it', () {
        expect('  hello  '.ergoTrimmedOrNull, 'hello');
        expect('a'.ergoTrimmedOrNull, 'a');
        expect('  a b  '.ergoTrimmedOrNull, 'a b');
      });

      test('returns null for null input', () {
        String? nullValue;
        expect(nullValue.ergoTrimmedOrNull, isNull);
      });

      test('returns null for empty input', () {
        expect(''.ergoTrimmedOrNull, isNull);
      });

      test('returns null for whitespace-only input', () {
        expect('   '.ergoTrimmedOrNull, isNull);
        expect('\n\t'.ergoTrimmedOrNull, isNull);
        expect('  \r\n  '.ergoTrimmedOrNull, isNull);
      });

      test('preserves internal whitespace', () {
        expect('  hello   world  '.ergoTrimmedOrNull, 'hello   world');
      });
    });
  });
}
