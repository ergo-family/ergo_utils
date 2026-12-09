import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoStringCompareX', () {
    group('Case-Insensitive Checks', () {
      test('ergoEqualsIgnoreCase', () {
        expect('Hello'.ergoEqualsIgnoreCase('hello'), isTrue);
        expect('HELLO'.ergoEqualsIgnoreCase('hello'), isTrue);
        expect('Hello'.ergoEqualsIgnoreCase('World'), isFalse);
        expect(''.ergoEqualsIgnoreCase(''), isTrue);
      });

      test('ergoContainsIgnoreCase', () {
        expect('Hello World'.ergoContainsIgnoreCase('WORLD'), isTrue);
        expect('Hello World'.ergoContainsIgnoreCase('hello'), isTrue);
        expect('Hello'.ergoContainsIgnoreCase('World'), isFalse);
      });

      test('ergoStartsWithIgnoreCase', () {
        expect('Hello World'.ergoStartsWithIgnoreCase('hello'), isTrue);
        expect('Hello World'.ergoStartsWithIgnoreCase('world'), isFalse);
      });

      test('ergoEndsWithIgnoreCase', () {
        expect('Hello World'.ergoEndsWithIgnoreCase('WORLD'), isTrue);
        expect('Hello World'.ergoEndsWithIgnoreCase('hello'), isFalse);
      });
    });

    group('ergoLevenshtein', () {
      test('returns 0 for identical strings', () {
        expect('kitten'.ergoLevenshtein('kitten'), 0);
        expect(''.ergoLevenshtein(''), 0);
      });

      test('returns length for empty vs non-empty', () {
        expect(''.ergoLevenshtein('hello'), 5);
        expect('hello'.ergoLevenshtein(''), 5);
      });

      test('calculates standard distance', () {
        expect('kitten'.ergoLevenshtein('sitting'), 3);
        expect('saturday'.ergoLevenshtein('sunday'), 3);
        expect('flaw'.ergoLevenshtein('lawn'), 2);
      });

      test('handles insertions, deletions, and substitutions', () {
        expect('abc'.ergoLevenshtein('ab'), 1); // Deletion
        expect('ab'.ergoLevenshtein('abc'), 1); // Insertion
        expect('abc'.ergoLevenshtein('abd'), 1); // Substitution
      });
    });

    group('ergoSimilarity', () {
      test('returns 1.0 for identical strings', () {
        expect('hello'.ergoSimilarity('hello'), 1.0);
        expect(''.ergoSimilarity(''), 1.0);
      });

      test('returns 0.0 for completely different strings', () {
        expect('abc'.ergoSimilarity('xyz'), 0.0);
      });

      test('returns partial similarity', () {
        final sim = 'kitten'.ergoSimilarity('sitting');
        expect(sim, closeTo(0.571, 0.001)); // 1 - (3 / 7)
      });

      test('handles empty vs non-empty', () {
        expect(''.ergoSimilarity('hello'), 0.0);
        expect('hello'.ergoSimilarity(''), 0.0);
      });
    });

    group('ergoDiff', () {
      test('returns original when identical', () {
        expect('hello'.ergoDiff('hello'), 'hello');
      });

      test('highlights substitutions', () {
        expect('Hello World'.ergoDiff('Hello there'), 'Hello [t][h][e][r][e]');
      });

      test('highlights insertions', () {
        expect('abc'.ergoDiff('abcd'), 'abc[d]');
      });

      test('highlights deletions', () {
        expect('abcd'.ergoDiff('abc'), 'abc[ ]');
      });

      test('handles empty strings', () {
        expect(''.ergoDiff('abc'), '[a][b][c]');
        expect('abc'.ergoDiff(''), '[ ][ ][ ]');
      });
    });
  });
}
