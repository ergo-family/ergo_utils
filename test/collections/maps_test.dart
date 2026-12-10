import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoMapX', () {
    group('ergoGetOrDefault', () {
      test('returns the value if the key exists', () {
        final map = {'a': 1, 'b': 2};
        expect(map.ergoGetOrDefault('a', 99), 1);
      });

      test('returns the fallback if the key is missing', () {
        final map = {'a': 1, 'b': 2};
        expect(map.ergoGetOrDefault('c', 99), 99);
      });

      test('works with non-nullable types', () {
        final map = <String, int>{};
        // If map['c'] returns null, `map['c'] ?? 0` evaluates to 0,
        // but the return type of `ergoGetOrDefault` is strictly `int`,
        // not `int?`. This prevents type errors downstream.
        final int value = map.ergoGetOrDefault('c', 0);
        expect(value, 0);
      });

      test('handles null values in the map', () {
        // If the map explicitly contains a null value, ergoGetOrDefault
        // correctly falls back.
        final map = <String, int?>{'a': 1, 'b': null};
        expect(map.ergoGetOrDefault('b', 99), 99);
      });
    });
  });
}
