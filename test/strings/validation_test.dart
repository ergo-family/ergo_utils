import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoStringValidateX', () {
    group('ergoIsEmail', () {
      test('valid emails', () {
        expect('test@example.com'.ergoIsEmail, isTrue);
        expect('user.name+tag@sub.domain.co.uk'.ergoIsEmail, isTrue);
        expect('a@b.co'.ergoIsEmail, isTrue);
      });

      test('invalid emails', () {
        expect(''.ergoIsEmail, isFalse);
        expect('plainaddress'.ergoIsEmail, isFalse);
        expect('@missingusername.com'.ergoIsEmail, isFalse);
        expect('username@.com'.ergoIsEmail, isFalse);
        expect('username@domain'.ergoIsEmail, isFalse); // No TLD
        expect('username@domain..com'.ergoIsEmail, isFalse);
      });
    });

    group('ergoIsUrl', () {
      test('valid URLs', () {
        expect('https://example.com'.ergoIsUrl, isTrue);
        expect('http://localhost:8080/path?query=1'.ergoIsUrl, isTrue);
        expect('ftp://ftp.example.com'.ergoIsUrl, isTrue);
      });

      test('invalid URLs', () {
        expect('example.com'.ergoIsUrl, isFalse); // Missing scheme
        expect('https://'.ergoIsUrl, isFalse);
        expect('https:// example.com'.ergoIsUrl, isFalse);
      });
    });

    group('ergoIsPhone', () {
      test('valid phones', () {
        expect('+1234567890'.ergoIsPhone, isTrue);
        expect('1234567'.ergoIsPhone, isTrue); // Min 7 digits
        expect('123456789012345'.ergoIsPhone, isTrue); // Max 15 digits
      });

      test('invalid phones', () {
        expect('123'.ergoIsPhone, isFalse); // Too short
        expect('1234567890123456'.ergoIsPhone, isFalse); // Too long
        expect(
          '+123 456'.ergoIsPhone,
          isFalse,
        ); // Contains spaces (regex forbids)
        expect('abc123'.ergoIsPhone, isFalse);
      });
    });

    group('ergoIsNumeric', () {
      test('valid numerics', () {
        expect('12345'.ergoIsNumeric, isTrue);
        expect('0'.ergoIsNumeric, isTrue);
      });

      test('invalid numerics', () {
        expect('123.45'.ergoIsNumeric, isFalse);
        expect('-123'.ergoIsNumeric, isFalse);
        expect('123a'.ergoIsNumeric, isFalse);
      });
    });

    group('ergoIsAlphanumeric', () {
      test('valid alphanumerics', () {
        expect('abc123'.ergoIsAlphanumeric, isTrue);
        expect('ABC'.ergoIsAlphanumeric, isTrue);
      });

      test('invalid alphanumerics', () {
        expect('abc 123'.ergoIsAlphanumeric, isFalse);
        expect('abc-123'.ergoIsAlphanumeric, isFalse);
      });
    });

    group('ergoIsHexColor', () {
      test('valid hex colors', () {
        expect('#FFF'.ergoIsHexColor, isTrue);
        expect('#FFFFFF'.ergoIsHexColor, isTrue);
        expect('#12345678'.ergoIsHexColor, isTrue); // ← replaced
        expect('#A1B2C3D4'.ergoIsHexColor, isTrue); // ← extra case
      });

      test('invalid hex colors', () {
        expect('FFF'.ergoIsHexColor, isFalse);
        expect('#FF'.ergoIsHexColor, isFalse);
        expect('#GGGGGG'.ergoIsHexColor, isFalse);
      });
    });
    group('ergoIsUuid', () {
      test('valid UUIDs', () {
        expect('123e4567-e89b-12d3-a456-426614174000'.ergoIsUuid, isTrue);
        expect('123e4567-e89b-42d3-a456-426614174000'.ergoIsUuid, isTrue); // v4
      });

      test('invalid UUIDs', () {
        expect(
          '123e4567-e89b-12d3-a456-42661417400'.ergoIsUuid,
          isFalse,
        ); // Too short
        expect(
          '123e4567-e89b-92d3-a456-426614174000'.ergoIsUuid,
          isFalse,
        ); // Invalid version (9)
      });
    });

    group('ergoIsIsbn', () {
      test('valid ISBN-10', () {
        expect('0306406152'.ergoIsIsbn, isTrue);
        expect('0-306-40615-2'.ergoIsIsbn, isTrue); // With hyphens
        expect('097522980X'.ergoIsIsbn, isTrue); // With X
      });

      test('valid ISBN-13', () {
        expect('9780306406157'.ergoIsIsbn, isTrue);
        expect('978-0-306-40615-7'.ergoIsIsbn, isTrue);
      });

      test('invalid ISBNs', () {
        expect('0306406153'.ergoIsIsbn, isFalse); // Bad checksum
        expect('9780306406158'.ergoIsIsbn, isFalse); // Bad checksum
        expect('123'.ergoIsIsbn, isFalse);
      });
    });

    group('ergoIsCreditCard', () {
      test('valid credit cards', () {
        expect('4111111111111111'.ergoIsCreditCard, isTrue); // Visa
        expect('5555555555554444'.ergoIsCreditCard, isTrue); // Mastercard
        expect('378282246310005'.ergoIsCreditCard, isTrue); // Amex
        expect('4111-1111-1111-1111'.ergoIsCreditCard, isTrue); // Formatted
      });

      test('invalid credit cards', () {
        expect('4111111111111112'.ergoIsCreditCard, isFalse); // Bad Luhn
        expect('1234'.ergoIsCreditCard, isFalse); // Too short
      });
    });

    group('ergoHasOnlyWhitespace', () {
      test('valid whitespace', () {
        expect(''.ergoHasOnlyWhitespace, isTrue);
        expect('   '.ergoHasOnlyWhitespace, isTrue);
        expect('\n\t'.ergoHasOnlyWhitespace, isTrue);
      });

      test('invalid whitespace', () {
        expect(' a '.ergoHasOnlyWhitespace, isFalse);
      });
    });
  });

  group('ErgoNullableStringValidateX', () {
    group('isBlankErgo', () {
      test('handles null, empty, and whitespace', () {
        String? nullString;
        expect(nullString.isBlankErgo, isTrue);
        expect(''.isBlankErgo, isTrue);
        expect('   '.isBlankErgo, isTrue);
      });

      test('handles content', () {
        expect(' a '.isBlankErgo, isFalse);
      });
    });

    group('isNotBlankErgo', () {
      test('returns opposite of isBlankErgo', () {
        String? nullString;
        expect(nullString.isNotBlankErgo, isFalse);
        expect(' a '.isNotBlankErgo, isTrue);
      });
    });

    group('ergoIsNullOrEmpty', () {
      test('handles null and empty', () {
        String? nullString;
        expect(nullString.ergoIsNullOrEmpty, isTrue);
        expect(''.ergoIsNullOrEmpty, isTrue);
        expect('  '.ergoIsNullOrEmpty, isFalse); // Only blank, not empty
      });
    });

    group('ergoIsNotNullOrEmpty', () {
      test('returns opposite', () {
        String? nullString;
        expect(nullString.ergoIsNotNullOrEmpty, isFalse);
        expect(' '.ergoIsNotNullOrEmpty, isTrue);
      });
    });
  });
}
