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
  });
}
