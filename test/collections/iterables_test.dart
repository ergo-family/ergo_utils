import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoIterableX', () {
    group('ergoFirstWhereOrNull', () {
      test('returns the first matching element', () {
        final list = [1, 2, 3, 4, 5];
        expect(list.ergoFirstWhereOrNull((e) => e > 2), 3);
      });

      test('returns null if no element matches', () {
        final list = [1, 2, 3];
        expect(list.ergoFirstWhereOrNull((e) => e > 5), isNull);
      });

      test('returns null for empty list', () {
        final list = <int>[];
        expect(list.ergoFirstWhereOrNull((e) => e == 1), isNull);
      });

      test('works with custom objects', () {
        final users = [
          const User('Alice', 25),
          const User('Bob', 30),
        ];
        final result = users.ergoFirstWhereOrNull((u) => u.name == 'Bob');
        expect(result?.age, 30);
      });
    });

    group('ergoGroupBy', () {
      test('groups elements by key', () {
        final list = [
          const User('Alice', 25),
          const User('Bob', 30),
          const User('Charlie', 25),
        ];

        final grouped = list.ergoGroupBy((u) => u.age);

        expect(grouped.length, 2);
        expect(grouped[25]?.length, 2);
        expect(grouped[30]?.length, 1);
        expect(grouped[25]?[0].name, 'Alice');
      });

      test('handles empty list', () {
        final list = <User>[];
        final grouped = list.ergoGroupBy((u) => u.age);
        expect(grouped, isEmpty);
      });
    });
  });

  group('ErgoListX', () {
    group('ergoGetOrNull', () {
      final list = ['a', 'b', 'c'];

      test('returns element at valid index', () {
        expect(list.ergoGetOrNull(0), 'a');
        expect(list.ergoGetOrNull(2), 'c');
      });

      test('returns null for out-of-bounds index', () {
        expect(list.ergoGetOrNull(3), isNull);
        expect(list.ergoGetOrNull(100), isNull);
      });

      test('returns null for negative index', () {
        expect(list.ergoGetOrNull(-1), isNull);
      });

      test('handles empty list', () {
        final emptyList = <String>[];
        expect(emptyList.ergoGetOrNull(0), isNull);
      });
    });
  });
}

class User {
  const User(this.name, this.age);
  final String name;
  final int age;
}
