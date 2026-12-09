import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoBuildContextX', () {
    testWidgets('context.ergo wraps the same BuildContext', (tester) async {
      late BuildContext captured;
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Builder(
            builder: (ctx) {
              captured = ctx;
              return const SizedBox();
            },
          ),
        ),
      );

      expect(captured.ergo.context, same(captured));
    });

    testWidgets('context.ergo returns a new wrapper each call', (tester) async {
      late BuildContext captured;
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Builder(
            builder: (ctx) {
              captured = ctx;
              return const SizedBox();
            },
          ),
        ),
      );

      final a = captured.ergo;
      final b = captured.ergo;
      expect(a, isNot(same(b)));
      expect(a.context, same(b.context));
    });
  });
}
