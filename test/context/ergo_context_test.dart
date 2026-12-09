import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoContext', () {
    late BuildContext capturedContext;

    // Helper to pump widgets with the Builder placed *inside* the inherited
    // widget, ensuring `MediaQuery.of(context)` resolves correctly.
    Future<void> pumpUnder(
      WidgetTester tester, {
      required Widget Function(Widget child) inherited,
    }) async {
      await tester.pumpWidget(
        inherited(
          Builder(
            builder: (ctx) {
              capturedContext = ctx;
              return const SizedBox();
            },
          ),
        ),
      );
    }

    // A default wrapper that provides Directionality (required by MediaQuery)
    Future<void> pumpWithMediaQuery(
      WidgetTester tester,
      MediaQueryData data,
    ) async {
      await pumpUnder(
        tester,
        inherited: (child) => MediaQuery(
          data: data,
          child: Directionality(textDirection: TextDirection.ltr, child: child),
        ),
      );
    }

    testWidgets('wraps the same BuildContext', (tester) async {
      await pumpUnder(
        tester,
        inherited: (child) =>
            Directionality(textDirection: TextDirection.ltr, child: child),
      );
      expect(capturedContext.ergo, isA<ErgoContext>());
      expect(capturedContext.ergo.context, same(capturedContext));
    });

    group('Media getters', () {
      testWidgets('screenSize, width, and height reflect MediaQuery', (
        tester,
      ) async {
        await pumpWithMediaQuery(
          tester,
          const MediaQueryData(size: Size(390, 844)),
        );

        final ergo = capturedContext.ergo;
        expect(ergo.screenSize, const Size(390, 844));
        expect(ergo.screenWidth, 390);
        expect(ergo.screenHeight, 844);
      });

      testWidgets('handles zero screen size gracefully', (tester) async {
        await pumpWithMediaQuery(tester, const MediaQueryData(size: Size.zero));

        final ergo = capturedContext.ergo;
        expect(ergo.screenSize, Size.zero);
        expect(ergo.screenWidth, 0);
        expect(ergo.screenHeight, 0);
      });

      testWidgets('viewInsets and viewPadding reflect MediaQuery', (
        tester,
      ) async {
        await pumpWithMediaQuery(
          tester,
          const MediaQueryData(
            viewInsets: EdgeInsets.only(bottom: 300),
            padding: EdgeInsets.only(top: 44, bottom: 34),
          ),
        );

        final ergo = capturedContext.ergo;
        expect(ergo.viewInsets.bottom, 300);
        expect(ergo.viewPadding.top, 44);
        expect(ergo.viewPadding.bottom, 34);
        expect(ergo.padding.top, 44); // Alias check
        expect(ergo.padding.bottom, 34);
      });

      testWidgets('devicePixelRatio reflects MediaQuery', (tester) async {
        await pumpWithMediaQuery(
          tester,
          const MediaQueryData(devicePixelRatio: 3.0),
        );
        expect(capturedContext.ergo.devicePixelRatio, 3.0);
      });

      testWidgets('orientation booleans reflect MediaQuery', (tester) async {
        await pumpWithMediaQuery(
          tester,
          const MediaQueryData(size: Size(390, 844)),
        ); // Portrait
        expect(capturedContext.ergo.isPortrait, isTrue);
        expect(capturedContext.ergo.isLandscape, isFalse);

        await pumpWithMediaQuery(
          tester,
          const MediaQueryData(size: Size(844, 390)),
        ); // Landscape
        expect(capturedContext.ergo.isPortrait, isFalse);
        expect(capturedContext.ergo.isLandscape, isTrue);
      });

      testWidgets('brightness booleans reflect MediaQuery', (tester) async {
        await pumpWithMediaQuery(
          tester,
          const MediaQueryData(platformBrightness: Brightness.dark),
        );
        final ergo = capturedContext.ergo;
        expect(ergo.brightness, Brightness.dark);
        expect(ergo.platformBrightness, Brightness.dark);
        expect(ergo.platformIsDark, isTrue);
        expect(ergo.platformIsLight, isFalse);
      });

      testWidgets('textScaler reflects MediaQuery', (tester) async {
        await pumpWithMediaQuery(
          tester,
          const MediaQueryData(textScaler: TextScaler.linear(1.5)),
        );
        expect(capturedContext.ergo.textScaler.scale(10), 15.0);
      });
    });

    group('System getters', () {
      testWidgets('textDirection and RTL booleans reflect Directionality', (
        tester,
      ) async {
        await pumpUnder(
          tester,
          inherited: (child) =>
              Directionality(textDirection: TextDirection.rtl, child: child),
        );

        final ergo = capturedContext.ergo;
        expect(ergo.textDirection, TextDirection.rtl);
        expect(ergo.isRtl, isTrue);
        expect(ergo.isLtr, isFalse);
      });

      testWidgets('defaultTextStyle reflects DefaultTextStyle', (tester) async {
        const style = TextStyle(fontSize: 20, fontWeight: FontWeight.w600);
        await pumpUnder(
          tester,
          inherited: (child) => DefaultTextStyle(style: style, child: child),
        );

        expect(capturedContext.ergo.defaultTextStyle.fontSize, 20);
        expect(
          capturedContext.ergo.defaultTextStyle.fontWeight,
          FontWeight.w600,
        );
      });

      testWidgets('locale reflects Localizations', (tester) async {
        await pumpUnder(
          tester,
          inherited: (child) => Localizations(
            locale: const Locale('fr', 'FR'),
            delegates: const [
              DefaultWidgetsLocalizations.delegate,
            ], // Required to avoid assertion
            child: child,
          ),
        );

        expect(capturedContext.ergo.locale, const Locale('fr', 'FR'));
      });

      testWidgets('accessibility returns the full MediaQueryData', (
        tester,
      ) async {
        await pumpWithMediaQuery(
          tester,
          const MediaQueryData(accessibleNavigation: true),
        );
        expect(capturedContext.ergo.accessibility.accessibleNavigation, isTrue);
      });
    });

    group('Focus methods', () {
      // Helper specifically for focus tests to bind the FocusNode correctly
      Future<void> pumpWithFocus(WidgetTester tester, FocusNode node) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Focus(
              focusNode: node,
              child: Builder(
                builder: (ctx) {
                  capturedContext = ctx;
                  return const SizedBox();
                },
              ),
            ),
          ),
        );
      }

      testWidgets('unfocus clears focus', (tester) async {
        final node = FocusNode();
        addTearDown(node.dispose);

        await pumpWithFocus(tester, node);

        // 1. Initial state
        expect(node.hasFocus, isFalse);
        expect(capturedContext.ergo.mq.viewInsets.bottom, 0);

        // 2. Request focus (simulates keyboard opening)
        node.requestFocus();
        await tester.pump();
        expect(node.hasFocus, isTrue);

        // 3. Clear focus
        capturedContext.ergo.unfocus();
        await tester.pump();
        expect(node.hasFocus, isFalse);
      });

      testWidgets('unfocusAndThen runs the callback and clears focus', (
        tester,
      ) async {
        final node = FocusNode();
        addTearDown(node.dispose);

        await pumpWithFocus(tester, node);

        node.requestFocus();
        await tester.pump();
        expect(node.hasFocus, isTrue);

        var ran = false;
        capturedContext.ergo.unfocusAndThen(() => ran = true);
        await tester.pump();

        expect(ran, isTrue);
        expect(node.hasFocus, isFalse);
      });

      testWidgets('unfocus does not throw when no node has focus', (
        tester,
      ) async {
        final node = FocusNode();
        addTearDown(node.dispose);

        await pumpWithFocus(tester, node);

        // Ensure no focus before calling
        expect(node.hasFocus, isFalse);

        // Should be safe to call
        expect(() => capturedContext.ergo.unfocus(), returnsNormally);
        await tester.pump();

        expect(node.hasFocus, isFalse);
      });
    });
  });
}
