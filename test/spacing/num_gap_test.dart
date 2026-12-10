import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoNumGapX', () {
    group('vGapErgo', () {
      test('creates a vertical SizedBox with the given height', () {
        final gap = 16.vGapErgo;
        expect(gap.height, 16.0);
        expect(gap.width, isNull);
      });

      test('works with integers', () {
        final gap = 8.vGapErgo;
        expect(gap.height, 8.0);
      });

      test('works with doubles', () {
        final gap = 12.5.vGapErgo;
        expect(gap.height, 12.5);
      });

      test('works with zero', () {
        final gap = 0.vGapErgo;
        expect(gap.height, 0.0);
      });

      test('renders inside a Column', () {
        final widget = Column(
          children: [
            const SizedBox(height: 10, width: 10),
            16.vGapErgo,
            const SizedBox(height: 10, width: 10),
          ],
        );
        // Compile-time check — if `vGapErgo` returns a non-Widget, this
        // won't compile.
        expect(widget, isNotNull);
      });
    });

    group('hGapErgo', () {
      test('creates a horizontal SizedBox with the given width', () {
        final gap = 16.hGapErgo;
        expect(gap.width, 16.0);
        expect(gap.height, isNull);
      });

      test('works with doubles', () {
        final gap = 8.5.hGapErgo;
        expect(gap.width, 8.5);
      });

      test('works with zero', () {
        final gap = 0.hGapErgo;
        expect(gap.width, 0.0);
      });
    });
  });
}
