import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter/widgets.dart';

void main() => runApp(const ErgoExampleApp());

/// The main application widget for the Ergo Utils example.
class ErgoExampleApp extends StatelessWidget {
  /// Creates the example app.
  const ErgoExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetsApp(
      color: const Color(0xFFFFFFFF),
      home: const ExamplePage(),
      pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
        settings: settings,
        pageBuilder: (routeContext, _, __) => builder(routeContext),
      ),
    );
  }
}

/// The home page demonstrating the utilities.
class ExamplePage extends StatelessWidget {
  /// Creates the example page.
  const ExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        color: const Color(0xFFFAFAFA),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ergo_utils',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111111),
                  ),
                ),
                4.vGapErgo,
                const Text(
                  'Pure flutter/widgets. No Material, no Cupertino.',
                  style: TextStyle(fontSize: 12, color: Color(0xFF666666)),
                ),
                24.vGapErgo,

                // ---- Strings (1.0.0) ----
                _row('casing', 'hello world'.ergoTitleCase),
                _row('validate', '${'user@mail.com'.ergoIsEmail}'),
                _row('mask', '1234567890'.ergoMask(visibleEnd: 4)),
                _row('null-safe', 'hi'.orEmpty),
                16.vGapErgo,

                // ---- Strings (1.2.0 — new) ----
                _row('sha256', 'hello'.ergoToSha256()),
                _row('isValidIp', '${'192.168.1.1'.ergoIsValidIp}'),
                _row('isValidIp', '${'::1'.ergoIsValidIp}'),
                16.vGapErgo,

                // ---- Numbers (1.0.0) ----
                _row('comma', 1234567.ergoToCommaString()),
                _row('percent', 0.456.ergoToPercent()),
                _row('round', '${3.14159.ergoRoundTo(2)}'),
                16.vGapErgo,

                // ---- Numbers (1.2.0 — new) ----
                _row('compact', 12500.ergoFormatCompact()),
                _row('compact', 1500000.ergoFormatCompact()),
                _row('bytes', 1536.ergoFormatBytes()),
                _row('bytes', 1048576.ergoFormatBytes()),
                16.vGapErgo,

                // ---- Values ----
                _row('letErgo', '${42.letErgo((n) => n * 2)}'),
                _row('orElse', (null as String?).orElse('fallback')),
                16.vGapErgo,

                // ---- Context ----
                Builder(
                  builder: (ctx) {
                    final e = ctx.ergo;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _row(
                          'screen',
                          '${e.screenWidth.toInt()} × ${e.screenHeight.toInt()}',
                        ),
                        _row('portrait', '${e.isPortrait}'),
                      ],
                    );
                  },
                ),
                16.vGapErgo,

                // ---- Effects ----
                Builder(
                  builder: (ctx) => Wrap(
                    spacing: 8,
                    children: [
                      _Button(
                        label: 'Snack',
                        onTap: () => ctx.ergo.snackBar('Hello!'),
                      ),
                      _Button(
                        label: 'Dialog',
                        onTap: () => ctx.ergo.dialog<void>(
                          builder: (_) => Container(
                            padding: const EdgeInsets.all(24),
                            color: const Color(0xFFFFFFFF),
                            child: const Text('A dialog'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 100,
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF111111),
                ),
              ),
            ),
            Expanded(
              child: Text(
                value,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  color: Color(0xFF555555),
                ),
              ),
            ),
          ],
        ),
      );
}

class _Button extends StatelessWidget {
  const _Button({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.ergo.unfocus();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF2196F3),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Color(0xFFFFFFFF),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
