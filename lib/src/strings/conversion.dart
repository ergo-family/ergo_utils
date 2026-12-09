/// Extensions for safely parsing and converting strings.
extension ErgoStringConvertX on String {
  /// Attempts to parse this string as an `int`.
  ///
  /// Returns `null` if the string is empty, contains whitespace, or is not a
  /// valid integer.
  ///
  /// ```dart
  /// '42'.ergoTryInt; // 42
  /// '3.14'.ergoTryInt; // null
  /// ```
  int? get ergoTryInt {
    if (trim().isEmpty) return null;
    return int.tryParse(this);
  }

  /// Attempts to parse this string as a `double`.
  ///
  /// Returns `null` if the string is empty or not a valid double.
  ///
  /// ```dart
  /// '3.14'.ergoTryDouble; // 3.14
  /// '42'.ergoTryDouble; // 42.0
  /// ```
  double? get ergoTryDouble {
    if (trim().isEmpty) return null;
    return double.tryParse(this);
  }

  /// Attempts to parse this string as a `bool`.
  ///
  /// Case-insensitive. Recognizes `'true'`, `'t'`, `'1'` as `true` and
  /// `'false'`, `'f'`, `'0'` as `false`. Returns `null` for anything else.
  ///
  /// ```dart
  /// 'True'.ergoTryBool; // true
  /// '0'.ergoTryBool; // false
  /// 'yes'.ergoTryBool; // null
  /// ```
  bool? get ergoTryBool {
    final lower = trim().toLowerCase();
    if (lower == 'true' || lower == 't' || lower == '1') return true;
    if (lower == 'false' || lower == 'f' || lower == '0') return false;
    return null;
  }

  /// Attempts to parse this string as a `DateTime`.
  ///
  /// Returns `null` if the string cannot be parsed.
  ///
  /// ```dart
  /// '2026-12-10T10:00:00Z'.ergoTryDateTime; // DateTime object
  /// ```
  DateTime? get ergoTryDateTime {
    if (trim().isEmpty) return null;
    return DateTime.tryParse(this);
  }

  /// Attempts to parse this string as a 32-bit ARGB color integer.
  ///
  /// Accepts `#RGB`, `#RRGGBB`, and `#AARRGGBB` (with or without the leading `#`).
  /// Returns `null` if the string is not a valid hex color.
  ///
  /// Because `ergo_utils` is UI-kit agnostic, this returns an `int` rather
  /// than a Flutter `Color`. You can convert it in Flutter via `Color(value)`.
  ///
  /// ```dart
  /// '#FF0000'.ergoTryColor; // 0xFFFF0000
  /// 'FF0000'.ergoTryColor; // 0xFFFF0000
  /// '#F00'.ergoTryColor; // 0xFFFF0000
  /// ```
  int? get ergoTryColor {
    var hex = trim().replaceFirst('#', '');
    if (hex.isEmpty) return null;

    // Expand shorthand (RGB -> RRGGBB)
    if (hex.length == 3) {
      hex = '${hex[0]}${hex[0]}${hex[1]}${hex[1]}${hex[2]}${hex[2]}';
    }

    // If RGB/RRGGBB, prepend FF for opacity
    if (hex.length == 6) {
      hex = 'FF$hex';
    }

    // Must be exactly 8 chars (AARRGGBB) at this point
    if (hex.length != 8) return null;

    return int.tryParse(hex, radix: 16);
  }

  /// Attempts to parse this string as a `Uri`.
  ///
  /// Returns `null` if the string is empty, contains raw whitespace, or
  /// contains malformed percent-encoding. Unlike Dart's `Uri.tryParse`, which
  /// silently accepts raw spaces (or rejects them, depending on SDK version)
  /// and accepts malformed `%` sequences as literal text, this method applies
  /// a consistent validation pass so behavior is identical across SDKs.
  ///
  /// ```dart
  /// 'https://example.com'.ergoTryUri;          // Uri object
  /// 'http://example .com'.ergoTryUri;          // null (raw whitespace)
  /// 'http://example.com/%ZZ'.ergoTryUri;       // null (bad encoding)
  /// 'http://example.com/a%20b'.ergoTryUri;     // Uri object (valid encoding)
  /// ```
  Uri? get ergoTryUri {
    final trimmed = trim();
    if (trimmed.isEmpty) return null;

    // Reject any raw whitespace. Both spaces and control characters.
    if (RegExp(r'\s').hasMatch(trimmed)) return null;

    // Reject malformed percent-encoding: any `%` not followed by exactly
    // two hex digits. `Uri.tryParse` accepts `%ZZ` and `%` as literal text,
    // which hides invalid input.
    if (RegExp(r'%(?![0-9A-Fa-f]{2})').hasMatch(trimmed)) return null;

    return Uri.tryParse(trimmed);
  }

  /// Splits this string into a list of non-empty words.
  ///
  /// Splits on any whitespace (spaces, tabs, newlines).
  ///
  /// ```dart
  /// 'hello   world'.ergoWords; // ['hello', 'world']
  /// ```
  List<String> get ergoWords {
    if (trim().isEmpty) return [];
    return trim().split(RegExp(r'\s+'));
  }

  /// Returns a string containing only the digits (`0-9`) from this string.
  ///
  /// ```dart
  /// 'a1b2c3'.ergoDigitsOnly; // '123'
  /// ```
  String get ergoDigitsOnly {
    return replaceAll(RegExp(r'[^0-9]'), '');
  }

  /// Removes all whitespace characters from this string.
  ///
  /// ```dart
  /// ' a b '.ergoRemoveWhitespace; // 'ab'
  /// ```
  String get ergoRemoveWhitespace {
    return replaceAll(RegExp(r'\s+'), '');
  }

  /// Collapses consecutive whitespace characters into a single space.
  ///
  /// Also trims leading and trailing whitespace.
  ///
  /// ```dart
  /// '  hello   world  '.ergoCollapseWhitespace; // 'hello world'
  /// ```
  String get ergoCollapseWhitespace {
    return trim().replaceAll(RegExp(r'\s+'), ' ');
  }
}
