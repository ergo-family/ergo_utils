import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoEffectsX', () {
    // A minimal WidgetsApp wrapper that provides Directionality, MediaQuery,
    // Navigator, and Overlay (all required for effects).
    Widget buildTestApp(Widget child) {
      return WidgetsApp(
        color: const Color(0xFFFFFFFF),
        builder: (context, _) => child,
        pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
          settings: settings,
          pageBuilder: (c, _, __) => builder(c),
        ),
      );
    }

    // Helper to tap the background and settle animations
    Future<void> tapBackground(WidgetTester tester) async {
      await tester.tap(find.byType(SizedBox).first);
      await tester.pumpAndSettle();
    }

    group('snack', () {
      testWidgets('displays and removes after duration', (tester) async {
        await tester.pumpWidget(
          buildTestApp(
            Builder(
              builder: (ctx) => GestureDetector(
                onTap: () => ctx.ergo.snackBar('Hello'),
                child: const SizedBox.expand(),
              ),
            ),
          ),
        );

        expect(find.text('Hello'), findsNothing);

        await tapBackground(tester);
        expect(find.text('Hello'), findsOneWidget);

        await tester.pump(const Duration(seconds: 3));
        await tester.pumpAndSettle();
        expect(find.text('Hello'), findsNothing);
      });

      testWidgets('snackError uses red background by default', (tester) async {
        await tester.pumpWidget(
          buildTestApp(
            Builder(
              builder: (ctx) => GestureDetector(
                onTap: () => ctx.ergo.snackError('Error!'),
                child: const SizedBox.expand(),
              ),
            ),
          ),
        );

        await tapBackground(tester);

        final container = tester.widget<Container>(
          find.byType(Container).first,
        );
        final decoration = container.decoration as BoxDecoration;
        expect(decoration.color, const Color(0xCCB00020));
        expect(find.text('Error!'), findsOneWidget);
      });

      testWidgets('multiple snacks display simultaneously', (tester) async {
        await tester.pumpWidget(
          buildTestApp(
            Builder(
              builder: (ctx) => GestureDetector(
                onTap: () {
                  ctx.ergo.snackBar('Snack 1');
                  ctx.ergo.snackBar('Snack 2');
                },
                child: const SizedBox.expand(),
              ),
            ),
          ),
        );

        await tapBackground(tester);

        expect(find.text('Snack 1'), findsOneWidget);
        expect(find.text('Snack 2'), findsOneWidget);
      });

      testWidgets('custom alignment places snack at the top', (tester) async {
        await tester.pumpWidget(
          buildTestApp(
            Builder(
              builder: (ctx) => GestureDetector(
                onTap: () => ctx.ergo.snack(
                  (c) => const Text('Top'),
                  alignment: Alignment.topCenter,
                ),
                child: const SizedBox.expand(),
              ),
            ),
          ),
        );

        await tapBackground(tester);

        final positioned = tester.widget<Positioned>(
          find.byType(Positioned).first,
        );
        expect(positioned.top, 32.0);
        expect(positioned.bottom, isNull);
      });
    });

    group('dialog', () {
      testWidgets('shows content and pops with value', (tester) async {
        bool? result;
        await tester.pumpWidget(
          buildTestApp(
            Builder(
              builder: (ctx) => GestureDetector(
                onTap: () async {
                  result = await ctx.ergo.dialog<bool>(
                    builder: (c) => GestureDetector(
                      onTap: () => Navigator.pop(c, true),
                      child: const Text('Tap Me'),
                    ),
                  );
                },
                child: const SizedBox.expand(),
              ),
            ),
          ),
        );

        await tapBackground(tester);
        expect(find.text('Tap Me'), findsOneWidget);

        await tester.tap(find.text('Tap Me'));
        await tester.pumpAndSettle();

        expect(find.text('Tap Me'), findsNothing);
        expect(result, isTrue);
      });

      testWidgets('dismisses on barrier tap by default', (tester) async {
        bool? result = true;
        await tester.pumpWidget(
          buildTestApp(
            Builder(
              builder: (ctx) => GestureDetector(
                onTap: () async {
                  result = await ctx.ergo.dialog<bool>(
                    builder: (c) => const SizedBox.expand(),
                  );
                },
                child: const SizedBox.expand(),
              ),
            ),
          ),
        );

        await tapBackground(tester);

        await tester.tapAt(const Offset(10, 10));
        await tester.pumpAndSettle();

        expect(result, isNull);
      });

      testWidgets('does not dismiss on barrier tap if disabled', (
        tester,
      ) async {
        await tester.pumpWidget(
          buildTestApp(
            Builder(
              builder: (ctx) => GestureDetector(
                onTap: () {
                  ctx.ergo.dialog<bool>(
                    barrierDismissible: false,
                    builder: (c) => const SizedBox.expand(),
                  );
                },
                child: const SizedBox.expand(),
              ),
            ),
          ),
        );

        await tapBackground(tester);

        await tester.tapAt(const Offset(10, 10));
        await tester.pumpAndSettle();

        expect(find.byType(ModalBarrier), findsOneWidget);
      });
    });

    group('confirm', () {
      testWidgets('returns true when tapped', (tester) async {
        bool? result;
        await tester.pumpWidget(
          buildTestApp(
            Builder(
              builder: (ctx) => GestureDetector(
                onTap: () async {
                  result = await ctx.ergo.confirm(
                    builder: (c) => GestureDetector(
                      onTap: () => Navigator.pop(c, true),
                      child: const Text('OK'),
                    ),
                  );
                },
                child: const SizedBox.expand(),
              ),
            ),
          ),
        );

        await tapBackground(tester);
        await tester.tap(find.text('OK'));
        await tester.pumpAndSettle();

        expect(result, isTrue);
      });

      testWidgets('returns false when dismissed via barrier', (tester) async {
        bool? result;
        await tester.pumpWidget(
          buildTestApp(
            Builder(
              builder: (ctx) => GestureDetector(
                onTap: () async {
                  result = await ctx.ergo.confirm(
                    builder: (c) => const SizedBox.expand(),
                  );
                },
                child: const SizedBox.expand(),
              ),
            ),
          ),
        );

        await tapBackground(tester);
        await tester.tapAt(const Offset(10, 10));
        await tester.pumpAndSettle();

        expect(result, isFalse);
      });
    });

    group('sheet', () {
      testWidgets('slides up and returns value', (tester) async {
        String? result;
        await tester.pumpWidget(
          buildTestApp(
            Builder(
              builder: (ctx) => GestureDetector(
                onTap: () async {
                  result = await ctx.ergo.sheet<String>(
                    builder: (c) => GestureDetector(
                      onTap: () => Navigator.pop(c, 'Closed'),
                      child: const Text('Sheet'),
                    ),
                  );
                },
                child: const SizedBox.expand(),
              ),
            ),
          ),
        );

        await tapBackground(tester);
        expect(find.text('Sheet'), findsOneWidget);

        await tester.tap(find.text('Sheet'));
        await tester.pumpAndSettle();

        expect(result, 'Closed');
      });

      testWidgets('respects isScrollControlled height constraint', (
        tester,
      ) async {
        await tester.pumpWidget(
          buildTestApp(
            Builder(
              builder: (ctx) => GestureDetector(
                onTap: () {
                  ctx.ergo.sheet<void>(
                    isScrollControlled: true,
                    builder: (c) => const SizedBox.expand(),
                  );
                },
                child: const SizedBox.expand(),
              ),
            ),
          ),
        );

        await tapBackground(tester);

        // Find the ConstrainedBox created by the sheet
        final constrainedBox = tester.widget<ConstrainedBox>(
          find.byType(ConstrainedBox).last,
        );
        // 600 is the default test screen height. 600 * 0.9 = 540.
        expect(constrainedBox.constraints.maxHeight, 540.0);
      });
    });

    group('runWithSnack', () {
      testWidgets('shows success snack on successful future', (tester) async {
        await tester.pumpWidget(
          buildTestApp(
            Builder(
              builder: (ctx) => GestureDetector(
                onTap: () {
                  ctx.ergo.runWithSnack<void>(
                    () async {},
                    onSuccess: (c) => const Text('Success!'),
                  );
                },
                child: const SizedBox.expand(),
              ),
            ),
          ),
        );

        await tapBackground(tester);
        expect(find.text('Success!'), findsOneWidget);
      });

      testWidgets('shows error snack on failed future', (tester) async {
        await tester.pumpWidget(
          buildTestApp(
            Builder(
              builder: (ctx) => GestureDetector(
                onTap: () {
                  ctx.ergo.runWithSnack<void>(
                    () async => throw Exception('Boom'),
                    onError: (c, e) => Text('Error: $e'),
                  );
                },
                child: const SizedBox.expand(),
              ),
            ),
          ),
        );

        await tapBackground(tester);
        expect(find.textContaining('Error: Exception: Boom'), findsOneWidget);
      });

      testWidgets('does not show snack if context is unmounted', (
        tester,
      ) async {
        await tester.pumpWidget(
          buildTestApp(
            Builder(
              builder: (ctx) => GestureDetector(
                onTap: () async {
                  final future = ctx.ergo.runWithSnack<void>(
                    () => Future.delayed(const Duration(seconds: 1)),
                    onSuccess: (c) => const Text('Success!'),
                  );
                  // Replace the widget tree to unmount the context
                  await tester.pumpWidget(const SizedBox());
                  await future;
                },
                child: const SizedBox.expand(),
              ),
            ),
          ),
        );

        await tapBackground(tester);
        expect(find.text('Success!'), findsNothing);
      });
    });
  });
}
