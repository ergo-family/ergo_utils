import 'dart:convert';

/// Extensions for encoding, escaping, and decoding strings.
extension ErgoStringEncodeX on String {
  /// Encodes this string as a Base64 string.
  ///
  /// By default, this uses UTF-8 to convert the string to bytes before encoding.
  ///
  /// ```dart
  /// 'Hello'.ergoBase64Encode; // 'SGVsbG8='
  /// ```
  String get ergoBase64Encode {
    final bytes = utf8.encode(this);
    return base64Encode(bytes);
  }

  /// Decodes this Base64 string back to its original text.
  ///
  /// Returns `null` if the string is not valid Base64 or cannot be decoded
  /// as UTF-8.
  ///
  /// ```dart
  /// 'SGVsbG8='.ergoBase64Decode; // 'Hello'
  /// 'invalid'.ergoBase64Decode;  // null
  /// ```
  String? get ergoBase64Decode {
    if (isEmpty) return null;
    try {
      final bytes = base64Decode(this);
      return utf8.decode(bytes);
    } catch (_) {
      // FormatException from base64Decode, or ArgumentError from utf8.decode
      return null;
    }
  }

  /// Escapes HTML special characters to prevent XSS or layout breakage.
  ///
  /// Replaces `&`, `<`, `>`, `"`, and `'` with their corresponding HTML
  /// entities.
  ///
  /// ```dart
  /// '<div>'.ergoEscapeHtml(); // '&lt;div&gt;'
  /// ```
  String ergoEscapeHtml() {
    return replaceAllMapped(_htmlEscapes, (match) {
      final char = match.group(0)!;
      return _htmlEscapeMap[char]!;
    });
  }

  /// Unescapes HTML entities back to their original characters.
  ///
  /// Handles the five essential entities (`&amp;`, `&lt;`, `&gt;`, `&quot;`,
  /// `&#39;`) and common aliases like `&apos;`.
  ///
  /// ```dart
  /// '&lt;div&gt;'.ergoUnescapeHtml(); // '<div>'
  /// ```
  String ergoUnescapeHtml() {
    // First handle named entities
    var result = replaceAllMapped(_htmlUnescapes, (match) {
      final entity = match.group(0)!;
      return _htmlUnescapeMap[entity.toLowerCase()] ?? entity;
    });

    // Then handle numeric character references
    result = result.replaceAllMapped(_htmlNumeric, (match) {
      final isHex = match.group(1) == 'x';
      final radix = isHex ? 16 : 10;
      final code = int.tryParse(match.group(2)!, radix: radix);
      if (code == null || code > 0x10FFFF) return match.group(0)!;
      return String.fromCharCode(code);
    });

    return result;
  }

  /// Escapes all regular expression metacharacters in this string.
  ///
  /// Allows the string to be safely used inside a `RegExp` constructor without
  /// accidentally creating special tokens (like `.`, `*`, `+`, `?`, `(`, `)`).
  ///
  /// ```dart
  /// 'Hello. How are you?'.ergoEscapeRegExp;
  /// // 'Hello\\. How are you\\?'
  /// ```
  String get ergoEscapeRegExp {
    // RegExp.escape is available in Dart 2.4+, but this getter keeps the
    // API consistent with the rest of the ErgoStringEncodeX extension.
    return RegExp.escape(this);
  }

  /// Percent-encodes this string for safe inclusion in a URL.
  ///
  /// Encodes all characters except unreserved characters (`A-Z`, `a-z`,
  /// `0-9`, `-`, `.`, `_`, `~`) and reserved characters (`!`, `*`, `'`,
  /// `(`, `)`, `;`, `:`, `@`, `&`, `=`, `+`, `$`, `,`, `/`, `?`, `#`,
  /// `[`, `]`).
  ///
  /// Note: If you need to encode a specific URL component (like a query
  /// parameter), use `Uri.encodeComponent` instead. This method matches
  /// `Uri.encodeFull`.
  ///
  /// ```dart
  /// 'Hello World!'.ergoEscapeUri; // 'Hello%20World!'
  /// ```
  String get ergoEscapeUri {
    return Uri.encodeFull(this);
  }

  // ---------------------------------------------------------------------------
  // Internal helpers
  // ---------------------------------------------------------------------------

  static final _htmlEscapes = RegExp(r'''[&<>"']''');

  static const _htmlEscapeMap = {
    '&': '&amp;',
    '<': '&lt;',
    '>': '&gt;',
    '"': '&quot;',
    "'": '&#39;',
  };

  // Matches standard entities and numeric variants for the five chars.
  static final _htmlUnescapes = RegExp(
    r'&(amp|lt|gt|quot|#39|apos);',
    caseSensitive: false,
  );
  static final _htmlNumeric = RegExp(r'&#(x?)([0-9a-fA-F]+);');

  static const _htmlUnescapeMap = {
    '&amp;': '&',
    '&lt;': '<',
    '&gt;': '>',
    '&quot;': '"',
    '&#39;': "'",
    '&apos;': "'",
  };
}
