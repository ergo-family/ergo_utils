import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter/widgets.dart';

void main() {
  runApp(const ErgoExampleApp());
}

/// A minimal [WidgetsApp] proving `ergo_utils` runs on pure `flutter/widgets`.
class ErgoExampleApp extends StatelessWidget {
  const ErgoExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetsApp(
      color: const Color(0xFFFFFFFF),
      // Use `home:` so the page is mounted inside the Navigator's route.
      // That puts the page *below* the Navigator's Overlay, so `Overlay.of`
      // resolves correctly for snackbars, dialogs, and sheets.
      home: const ExampleHomePage(),
      // The default WidgetsApp navigator uses this to build routes for
      // `Navigator.push(...)`.
      pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
        settings: settings,
        pageBuilder: (context, animation, secondaryAnimation) =>
            builder(context),
      ),
    );
  }
}
// ---------------------------------------------------------------------------
// Palette & Scope
// ---------------------------------------------------------------------------

class _Palette {
  const _Palette({
    required this.background,
    required this.surface,
    required this.surfaceBorder,
    required this.text,
    required this.muted,
    required this.accent,
    required this.accentText,
  });

  final Color background;
  final Color surface;
  final Color surfaceBorder;
  final Color text;
  final Color muted;
  final Color accent;
  final Color accentText;

  static const light = _Palette(
    background: Color(0xFFFAFAFA),
    surface: Color(0xFFFFFFFF),
    surfaceBorder: Color(0xFFE0E0E0),
    text: Color(0xFF111111),
    muted: Color(0xFF666666),
    accent: Color(0xFF2196F3),
    accentText: Color(0xFFFFFFFF),
  );

  static const dark = _Palette(
    background: Color(0xFF111111),
    surface: Color(0xFF1E1E1E),
    surfaceBorder: Color(0xFF333333),
    text: Color(0xFFF5F5F5),
    muted: Color(0xFFAAAAAA),
    accent: Color(0xFF4CAF50),
    accentText: Color(0xFF111111),
  );
}

class _PaletteScope extends InheritedWidget {
  const _PaletteScope({required this.palette, required super.child});

  final _Palette palette;

  static _Palette of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<_PaletteScope>();
    assert(scope != null, 'No _PaletteScope found.');
    return scope!.palette;
  }

  @override
  bool updateShouldNotify(_PaletteScope oldWidget) =>
      palette != oldWidget.palette;
}

// ---------------------------------------------------------------------------
// Main Page
// ---------------------------------------------------------------------------

class ExampleHomePage extends StatefulWidget {
  const ExampleHomePage({super.key});

  @override
  State<ExampleHomePage> createState() => _ExampleHomePageState();
}

class _ExampleHomePageState extends State<ExampleHomePage> {
  final _searchController = TextEditingController();
  late final _debouncedSearch = ergoDebounce(
    () => _runSearch(_searchController.text),
    const Duration(milliseconds: 400),
  );

  String? _lastSearchResult;
  _Palette _palette = _Palette.light;

  @override
  void dispose() {
    _debouncedSearch.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _runSearch(String query) {
    if (query.isBlankErgo) {
      setState(() => _lastSearchResult = null);
      return;
    }
    setState(
      () => _lastSearchResult = 'Searched for "${query.ergoTrimmedOrNull}"',
    );
  }

  @override
  Widget build(BuildContext context) {
    final e = context.ergo;

    return _PaletteScope(
      palette: _palette,
      child: Directionality(
        textDirection: e.textDirection,
        child: Container(
          color: _palette.background,
          child: SafeArea(
            child: SingleChildScrollView(
              padding: e.viewPadding.add(const EdgeInsets.all(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Header(),
                  24.vGapErgo,
                  _Section(
                    title: 'Context',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Row('screenSize',
                            '${e.screenWidth.toInt()} × ${e.screenHeight.toInt()}'),
                        _Row('devicePixelRatio', '${e.devicePixelRatio}'),
                        _Row('textDirection', e.textDirection.name),
                        _Row('locale', '${e.locale}'),
                        _Row('isDark (OS)', '${e.platformIsDark}'),
                        _Row('isPortrait', '${e.isPortrait}'),
                        _Row('isNarrow (< 600)', '${e.screenWidth < 600}'),
                      ],
                    ),
                  ),
                  _Section(
                    title: 'Time — debounce',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _TextInput(
                          controller: _searchController,
                          hint: 'Type to search (debounced 400ms)…',
                          onChanged: (_) => _debouncedSearch(),
                        ),
                        8.vGapErgo,
                        _Row('Last result', _lastSearchResult.orDash),
                      ],
                    ),
                  ),
                  _Section(
                    title: 'Values — nullable helpers',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Row(
                          'letErgo',
                          '${_lastSearchResult?.length.letErgo((n) => '$n chars')}',
                        ),
                        _Row('orElse', _lastSearchResult.orElse('nothing yet')),
                        _Row('orIfBlankErgo',
                            _lastSearchResult.orIfBlankErgo('—')),
                        _Row('orEmpty', '"${_lastSearchResult.orEmpty}"'),
                        _Row('isNotBlankErgo',
                            '${_lastSearchResult.isNotBlankErgo}'),
                      ],
                    ),
                  ),
                  _Section(
                    title: 'Strings — casing',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Row('ergoTitleCase', 'hello world'.ergoTitleCase),
                        _Row('ergoCamelCase', 'hello_world'.ergoCamelCase),
                        _Row('ergoPascalCase', 'hello world'.ergoPascalCase),
                        _Row('ergoSnakeCase', 'helloWorld'.ergoSnakeCase),
                        _Row('ergoKebabCase', 'helloWorld'.ergoKebabCase),
                        _Row('ergoConstantCase', 'helloWorld'.ergoConstantCase),
                        _Row('ergoSentenceCase', 'helloWorld'.ergoSentenceCase),
                      ],
                    ),
                  ),
                  _Section(
                    title: 'Strings — validation',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Row('email', '${'a@b.co'.ergoIsEmail}'),
                        _Row('url', '${'https://example.com'.ergoIsUrl}'),
                        _Row('phone', '${'+1234567890'.ergoIsPhone}'),
                        _Row('numeric', '${'12345'.ergoIsNumeric}'),
                        _Row('alphanumeric', '${'abc123'.ergoIsAlphanumeric}'),
                        _Row('hexColor', '${'#FF5722'.ergoIsHexColor}'),
                        _Row(
                          'uuid',
                          '${'123e4567-e89b-12d3-a456-426614174000'.ergoIsUuid}',
                        ),
                        _Row('isbn', '${'9780306406157'.ergoIsIsbn}'),
                        _Row('creditCard',
                            '${'4111111111111111'.ergoIsCreditCard}'),
                      ],
                    ),
                  ),
                  _Section(
                    title: 'Strings — formatting',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Row(
                          'ergoTruncate(20)',
                          'The quick brown fox jumps over the lazy dog'
                              .ergoTruncate(20),
                        ),
                        _Row(
                          'ergoTruncateMiddle(20)',
                          'abcdefghijklmnopqrstuvwxyz'.ergoTruncateMiddle(20),
                        ),
                        _Row('ergoMask', '1234567890'.ergoMask(visibleEnd: 4)),
                        _Row(
                          'ergoInitials',
                          'John Ronald Reuel Tolkien'.ergoInitials(count: 3),
                        ),
                        _Row('ergoPluralize', 'item'.ergoPluralize(3)),
                        _Row('ergoOrdinal', '12'.ergoOrdinal()),
                        _Row('ergoPadLeft', '42'.ergoPadLeft(5)),
                      ],
                    ),
                  ),
                  _Section(
                    title: 'Strings — conversion',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Row('ergoTryInt', '${'42'.ergoTryInt}'),
                        _Row('ergoTryDouble', '${'3.14'.ergoTryDouble}'),
                        _Row('ergoTryBool', '${'True'.ergoTryBool}'),
                        _Row(
                          'ergoTryDateTime',
                          '${'2026-12-10T10:00:00Z'.ergoTryDateTime?.year}',
                        ),
                        _Row(
                          'ergoTryColor',
                          '0x${'#FF5722'.ergoTryColor?.toRadixString(16).toUpperCase()}',
                        ),
                        _Row(
                          'ergoTryUri',
                          '${'https://example.com'.ergoTryUri?.host}',
                        ),
                        _Row('ergoWords', '${'hello world foo'.ergoWords}'),
                        _Row('ergoDigitsOnly', 'a1b2c3'.ergoDigitsOnly),
                        _Row('ergoRemoveWhitespace',
                            'a b c'.ergoRemoveWhitespace),
                        _Row('ergoCollapseWhitespace',
                            '  hello   world  '.ergoCollapseWhitespace),
                      ],
                    ),
                  ),
                  _Section(
                    title: 'Strings — comparison',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Row(
                          'equalsIgnoreCase',
                          '${'Hello'.ergoEqualsIgnoreCase('hello')}',
                        ),
                        _Row(
                          'containsIgnoreCase',
                          '${'Hello World'.ergoContainsIgnoreCase('WORLD')}',
                        ),
                        _Row('levenshtein',
                            '${'kitten'.ergoLevenshtein('sitting')}'),
                        _Row(
                          'similarity',
                          'kitten'.ergoSimilarity('sitting').toStringAsFixed(3),
                        ),
                        _Row('diff', 'Hello World'.ergoDiff('Hello there')),
                      ],
                    ),
                  ),
                  _Section(
                    title: 'Strings — encoding',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Row('base64Encode', 'Hello'.ergoBase64Encode),
                        _Row('base64Decode',
                            'SGVsbG8='.ergoBase64Decode.orEmpty),
                        _Row('escapeHtml', '<div>'.ergoEscapeHtml()),
                        _Row('unescapeHtml', '&lt;div&gt;'.ergoUnescapeHtml()),
                        _Row('escapeRegExp', 'a.b'.ergoEscapeRegExp),
                        _Row('escapeUri', 'Hello World'.ergoEscapeUri),
                      ],
                    ),
                  ),
                  _Section(
                    title: 'Numbers',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Row('ergoClamp', '${5.ergoClamp(1, 10)}'),
                        _Row('ergoIsBetween', '${5.ergoIsBetween(1, 10)}'),
                        _Row('ergoRoundTo', '${3.14159.ergoRoundTo(2)}'),
                        _Row('ergoToCommaString', 1234567.ergoToCommaString()),
                        _Row(
                            'ergoToCommaStringWithLetErgo',
                            '1234567'
                                .letErgo((_) => 1234567.ergoToCommaString())!),
                        _Row(
                            'ergoToPercent',
                            '0.456'.letErgo((_) => '') ??
                                '0.456'.letErgo(
                                  (_) => 0.456.ergoToPercent(),
                                )!),
                      ],
                    ),
                  ),
                  _Section(
                    title: 'Spacing',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('16.vGapErgo →'),
                        16.vGapErgo,
                        Container(
                          width: 100,
                          height: 20,
                          color: _palette.accent,
                        ),
                        16.vGapErgo,
                        Row(
                          children: [
                            const Text('8.hGapErgo →'),
                            8.hGapErgo,
                            Container(
                              width: 40,
                              height: 20,
                              color: _palette.accent,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  _Section(
                    title: 'Effects — snack / dialog / sheet',
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _Button(
                          label: 'Snack',
                          onTap: () =>
                              context.ergo.snackBar('Hello from Ergo!'),
                        ),
                        _Button(
                          label: 'Error snack',
                          onTap: () =>
                              context.ergo.snackError('Something broke'),
                        ),
                        _Button(
                          label: 'Dialog',
                          onTap: () => context.ergo.dialog<void>(
                            builder: (ctx) => Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: _palette.surface,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text('A dialog, no Material.'),
                            ),
                          ),
                        ),
                        _Button(
                          label: 'Confirm',
                          onTap: () async {
                            final ok = await context.ergo.confirm(
                              builder: (ctx) => Container(
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  color: _palette.surface,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text('Are you sure?'),
                              ),
                            );
                            // ignore: use_build_context_synchronously
                            if (ok) context.ergo.snackBar('Confirmed');
                          },
                        ),
                        _Button(
                          label: 'Sheet',
                          onTap: () => context.ergo.sheet<void>(
                            builder: (ctx) => Container(
                              height: 200,
                              decoration: BoxDecoration(
                                color: _palette.surface,
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(16),
                                ),
                              ),
                              child: const Center(
                                child: Text('A bottom sheet, no Material.'),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  24.vGapErgo,
                  _Section(
                    title: 'Theme',
                    child: _Button(
                      label: _palette == _Palette.light
                          ? 'Switch to dark'
                          : 'Switch to light',
                      onTap: () => setState(() {
                        _palette = _palette == _Palette.light
                            ? _Palette.dark
                            : _Palette.light;
                      }),
                    ),
                  ),
                  48.vGapErgo,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final palette = _PaletteScope.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ergo_utils · demo',
          style: TextStyle(
            color: palette.text,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        4.vGapErgo,
        Text(
          'Pure flutter/widgets. No Material, no Cupertino, no dependencies.',
          style: TextStyle(color: palette.muted, fontSize: 12),
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final palette = _PaletteScope.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.ergoConstantCase,
            style: TextStyle(
              color: palette.text,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
          8.vGapErgo,
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: palette.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: palette.surfaceBorder),
            ),
            child: child,
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final palette = _PaletteScope.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 160,
            child: Text(
              label,
              style: TextStyle(
                color: palette.text,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: palette.muted,
                fontFamily: 'monospace',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TextInput extends StatefulWidget {
  const _TextInput({
    required this.controller,
    required this.onChanged,
    required this.hint,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final String hint;

  @override
  State<_TextInput> createState() => _TextInputState();
}

class _TextInputState extends State<_TextInput> {
  late final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = _PaletteScope.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: palette.background,
        border: Border.all(color: palette.surfaceBorder),
        borderRadius: BorderRadius.circular(6),
      ),
      child: GestureDetector(
        onTap: () => _focusNode.requestFocus(),
        child: Stack(
          children: [
            // The hint is rendered behind the EditableText only when empty.
            if (widget.controller.text.isEmpty)
              Text(
                widget.hint,
                style: TextStyle(color: palette.muted, fontSize: 14),
              ),
            EditableText(
              controller: widget.controller,
              focusNode: _focusNode,
              onChanged: widget.onChanged,
              style: TextStyle(color: palette.text, fontSize: 14),
              cursorColor: palette.accent,
              backgroundCursorColor: palette.muted,
              maxLines: 1,
            ),
          ],
        ),
      ),
    );
  }
}

class _Button extends StatelessWidget {
  const _Button({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = _PaletteScope.of(context);

    return GestureDetector(
      onTap: () {
        context.ergo.unfocus();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: palette.accent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: palette.accentText,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
