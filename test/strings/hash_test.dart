import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoStringHashX', () {
    group('ergoToSha256', () {
      test('hashes empty string', () {
        expect(
          ''.ergoToSha256(),
          'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855',
        );
      });

      test('hashes "abc"', () {
        expect(
          'abc'.ergoToSha256(),
          'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
        );
      });

      test('hashes "hello"', () {
        expect(
          'hello'.ergoToSha256(),
          '2cf24dba5fb0a30e26e83b2ac5b9e29e1b161e5c1fa7425e73043362938b9824',
        );
      });

      test('hashes "The quick brown fox jumps over the lazy dog"', () {
        expect(
          'The quick brown fox jumps over the lazy dog'.ergoToSha256(),
          'd7a8fbb307d7809469ca9abcb0082e4f8d5651e46d3cdb762d02d0bf37c9e592',
        );
      });

      test('returns lowercase hex', () {
        final hash = 'hello'.ergoToSha256();
        expect(hash, matches(RegExp(r'^[0-9a-f]{64}$')));
      });

      test('different inputs produce different hashes', () {
        expect('a'.ergoToSha256(), isNot('b'.ergoToSha256()));
      });

      test('handles Unicode', () {
        final hash = '🎉'.ergoToSha256();
        expect(hash, matches(RegExp(r'^[0-9a-f]{64}$')));
      });

      test('handles long strings', () {
        final long = 'a' * 1000;
        final hash = long.ergoToSha256();
        expect(hash, matches(RegExp(r'^[0-9a-f]{64}$')));
      });
    });
  });
}
