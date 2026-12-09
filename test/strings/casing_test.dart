import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoStringCaseX', () {
    group('ergoTitleCase', () {
      test('handles spaces', () {
        expect('hello world'.ergoTitleCase, 'Hello World');
      });

      test('handles underscores', () {
        expect('hello_world'.ergoTitleCase, 'Hello World');
      });

      test('handles hyphens', () {
        expect('hello-world'.ergoTitleCase, 'Hello World');
      });

      test('handles camelCase', () {
        expect('helloWorld'.ergoTitleCase, 'Hello World');
      });

      test('handles PascalCase', () {
        expect('HelloWorld'.ergoTitleCase, 'Hello World');
      });

      test('handles mixed case and separators', () {
        expect(
          'hello-WORLD_this is me'.ergoTitleCase,
          'Hello World This Is Me',
        );
      });

      test('handles empty string', () {
        expect(''.ergoTitleCase, '');
      });
    });

    group('ergoCamelCase', () {
      test('handles spaces', () {
        expect('hello world'.ergoCamelCase, 'helloWorld');
      });

      test('handles underscores', () {
        expect('hello_world'.ergoCamelCase, 'helloWorld');
      });

      test('handles PascalCase input', () {
        expect('HelloWorld'.ergoCamelCase, 'helloWorld');
      });

      test('handles empty string', () {
        expect(''.ergoCamelCase, '');
      });
    });

    group('ergoPascalCase', () {
      test('handles spaces', () {
        expect('hello world'.ergoPascalCase, 'HelloWorld');
      });

      test('handles snake_case', () {
        expect('hello_world'.ergoPascalCase, 'HelloWorld');
      });
    });

    group('ergoSnakeCase', () {
      test('handles camelCase', () {
        expect('helloWorld'.ergoSnakeCase, 'hello_world');
      });

      test('handles spaces', () {
        expect('Hello World'.ergoSnakeCase, 'hello_world');
      });
    });

    group('ergoKebabCase', () {
      test('handles camelCase', () {
        expect('helloWorld'.ergoKebabCase, 'hello-world');
      });
    });

    group('ergoConstantCase', () {
      test('handles camelCase', () {
        expect('helloWorld'.ergoConstantCase, 'HELLO_WORLD');
      });

      test('handles spaces', () {
        expect('Hello World'.ergoConstantCase, 'HELLO_WORLD');
      });
    });

    group('ergoSentenceCase', () {
      test('handles camelCase', () {
        expect('helloWorld'.ergoSentenceCase, 'Hello world');
      });

      test('handles PascalCase', () {
        expect('HelloWorld'.ergoSentenceCase, 'Hello world');
      });
    });

    group('Edge Cases', () {
      test('handles acronyms (XMLParser -> XML Parser)', () {
        expect('XMLParser'.ergoTitleCase, 'Xml Parser'); // Ergo normalizes case
        expect('XMLParser'.ergoSnakeCase, 'xml_parser');
      });

      test('handles numbers', () {
        expect('user2Name'.ergoSnakeCase, 'user_2_name');
        expect('version1_2'.ergoCamelCase, 'version12');
      });

      test('handles consecutive separators', () {
        expect('hello__world'.ergoCamelCase, 'helloWorld');
        expect('hello--world'.ergoCamelCase, 'helloWorld');
      });

      test('handles leading/trailing separators', () {
        expect('_hello_'.ergoTitleCase, 'Hello');
      });
    });
  });
}
