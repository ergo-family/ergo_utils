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

  group('ergoIsValidIp', () {
    group('IPv4', () {
      test('valid', () {
        expect('0.0.0.0'.ergoIsValidIp, isTrue);
        expect('192.168.1.1'.ergoIsValidIp, isTrue);
        expect('255.255.255.255'.ergoIsValidIp, isTrue);
      });

      test('invalid', () {
        expect('256.0.0.1'.ergoIsValidIp, isFalse);
        expect('192.168.1'.ergoIsValidIp, isFalse);
        expect('192.168.1.1.1'.ergoIsValidIp, isFalse);
        expect('01.02.03.04'.ergoIsValidIp, isFalse);
        expect('192.168.1.1:8080'.ergoIsValidIp, isFalse);
        expect(''.ergoIsValidIp, isFalse);
      });
    });

    group('IPv6', () {
      test('valid full form', () {
        expect('2001:0db8:85a3:0000:0000:8a2e:0370:7334'.ergoIsValidIp, isTrue);
      });

      test('valid compressed', () {
        expect('::1'.ergoIsValidIp, isTrue);
        expect('::'.ergoIsValidIp, isTrue);
        expect('2001:db8::1'.ergoIsValidIp, isTrue);
        expect('fe80::'.ergoIsValidIp, isTrue);
      });

      test('valid IPv4-mapped', () {
        expect('::ffff:192.168.1.1'.ergoIsValidIp, isTrue);
      });

      test('invalid — multiple ::', () {
        expect('1::2::3'.ergoIsValidIp, isFalse);
        expect('::1::'.ergoIsValidIp, isFalse);
      });

      test('invalid — triple colon', () {
        expect('2001:db8:::1'.ergoIsValidIp, isFalse);
      });

      test('invalid — too many groups', () {
        expect('1:2:3:4:5:6:7:8:9'.ergoIsValidIp, isFalse);
        expect('1:2:3:4:5:6:7:8::'.ergoIsValidIp, isFalse);
        expect('::1:2:3:4:5:6:7:8'.ergoIsValidIp, isFalse);
      });

      test('invalid — too few groups without ::', () {
        expect('1:2:3:4:5:6:7'.ergoIsValidIp, isFalse);
      });

      test('invalid — bad hex', () {
        expect('gggg::1'.ergoIsValidIp, isFalse);
        expect('2001:db8::xyz'.ergoIsValidIp, isFalse);
      });

      test('invalid — whitespace', () {
        expect(' 192.168.1.1'.ergoIsValidIp, isFalse);
        expect('::1 '.ergoIsValidIp, isFalse);
      });

      test('invalid — zone ID', () {
        expect('fe80::1%eth0'.ergoIsValidIp, isFalse);
      });
    });
  });
}
