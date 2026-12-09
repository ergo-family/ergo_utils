import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoStringEncodeX', () {
    group('ergoBase64Encode / ergoBase64Decode', () {
      test('encodes and decodes simple ASCII', () {
        const text = 'Hello, World!';
        final encoded = text.ergoBase64Encode;
        expect(encoded, 'SGVsbG8sIFdvcmxkIQ==');
        expect(encoded.ergoBase64Decode, text);
      });

      test('handles unicode correctly', () {
        const text = 'Flutter 🚀';
        final encoded = text.ergoBase64Encode;
        expect(encoded.ergoBase64Decode, text);
      });

      test('decodes empty string to null', () {
        expect(''.ergoBase64Decode, isNull);
      });

      test('returns null for invalid base64', () {
        expect('not valid base64!!!'.ergoBase64Decode, isNull);
        expect('a'.ergoBase64Decode, isNull); // Invalid length
      });
    });

    group('ergoEscapeHtml / ergoUnescapeHtml', () {
      test('escapes all five essential characters', () {
        const raw = '& < > " \'';
        const escaped = '&amp; &lt; &gt; &quot; &#39;';
        expect(raw.ergoEscapeHtml(), escaped);
      });

      test('unescapes standard entities', () {
        const escaped = '&amp; &lt; &gt; &quot; &#39;';
        const raw = '& < > " \'';
        expect(escaped.ergoUnescapeHtml(), raw);
      });

      test('unescapes apas alias for single quote', () {
        expect('&apos;'.ergoUnescapeHtml(), "'");
      });
      test('unescapes numeric character references', () {
        expect('&#65;&#66;&#67;'.ergoUnescapeHtml(), 'ABC');
        expect('&#x41;&#x42;&#x43;'.ergoUnescapeHtml(), 'ABC');
      });
      test('handles case-insensitive entities', () {
        expect('&AMP;'.ergoUnescapeHtml(), '&');
        expect('&LT;'.ergoUnescapeHtml(), '<');
      });

      test('ignores unknown entities', () {
        expect('&unknown; &copy;'.ergoUnescapeHtml(), '&unknown; &copy;');
      });

      test('handles empty strings', () {
        expect(''.ergoEscapeHtml(), '');
        expect(''.ergoUnescapeHtml(), '');
      });
    });

    group('ergoEscapeRegExp', () {
      test('escapes metacharacters', () {
        const raw = 'Hello. How are you? (Fine) * [Yes] \\ ^ \$';
        const escaped = r'Hello\. How are you\? \(Fine\) \* \[Yes\] \\ \^ \$';
        expect(raw.ergoEscapeRegExp, escaped);
      });

      test('safely creates a RegExp from user input', () {
        const userInput = 'a+b';
        final regex = RegExp('^${userInput.ergoEscapeRegExp}\$');
        expect(regex.hasMatch('a+b'), isTrue);
        expect(regex.hasMatch('aab'), isFalse);
      });

      test('does not alter alphanumeric strings', () {
        expect('hello123'.ergoEscapeRegExp, 'hello123');
      });
    });

    group('ergoEscapeUri', () {
      test('encodes spaces', () {
        expect('Hello World'.ergoEscapeUri, 'Hello%20World');
      });

      test('encodes special characters', () {
        expect('a&b=c'.ergoEscapeUri, 'a&b=c'); // Preserves reserved chars
        expect(
          'a b/c?d=e#f'.ergoEscapeUri,
          'a%20b/c?d=e#f',
        ); // Preserves URL structural chars
      });

      test('encodes unicode', () {
        expect('Flutter 🚀'.ergoEscapeUri, 'Flutter%20%F0%9F%9A%80');
      });

      test('leaves safe strings unchanged', () {
        expect('hello-world_123'.ergoEscapeUri, 'hello-world_123');
      });
    });
  });
}
