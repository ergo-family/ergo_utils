import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ergoAfterFrame', () {
    testWidgets('executes the callback after the frame', (tester) async {
      var executed = false;

      await tester.pumpWidget(
        Builder(
          builder: (context) {
            ergoAfterFrame(() {
              executed = true;
            });
            // It should not have run yet during the build phase
            expect(executed, isFalse);
            return const SizedBox();
          },
        ),
      );

      // After pumpAndSettle (which finishes the frame), it should have run
      await tester.pumpAndSettle();
      expect(executed, isTrue);
    });

    testWidgets('safely handles multiple calls', (tester) async {
      var count = 0;

      await tester.pumpWidget(
        Builder(
          builder: (context) {
            ergoAfterFrame(() => count++);
            ergoAfterFrame(() => count++);
            return const SizedBox();
          },
        ),
      );

      await tester.pumpAndSettle();
      expect(count, 2);
    });

    testWidgets('can safely show a dialog after frame', (tester) async {
      var dialogShown = false;

      await tester.pumpWidget(
        WidgetsApp(
          color: const Color(0xFFFFFFFF),
          // Use `home:` so the widget is inside a Navigator route
          home: Builder(
            builder: (innerContext) {
              ergoAfterFrame(() {
                innerContext.ergo.dialog<void>(
                  builder: (ctx) => const Text('Dialog'),
                );
                dialogShown = true;
              });
              return const SizedBox();
            },
          ),
          pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
            settings: settings,
            pageBuilder: (context, animation, secondaryAnimation) =>
                builder(context),
          ),
        ),
      );

      // Let the initial build complete, then run the post-frame callback
      await tester.pumpAndSettle();

      expect(dialogShown, isTrue);
      expect(find.text('Dialog'), findsOneWidget);
    });
  });
}
