import 'dart:math' as math;

/// Extensions on [num] for common numeric operations that `dart:core`
/// does not provide out of the box.
extension ErgoNumX on num {
  // ---------------------------------------------------------------------------
  // Bounds
  // ---------------------------------------------------------------------------

  /// This value clamped between [min] and [max].
  ///
  /// Convenience over `x.clamp(min, max)`. The `clamp` method in `dart:core`
  /// exists, but this extension provides a consistent `ergo`-prefixed API
  /// and returns a `double` to avoid type promotion issues when chaining.
  ///
  /// Throws an [ArgumentError] if [min] is greater than [max].
  ///
  /// ```dart
  /// 1.5.ergoClamp(0, 1);      // 1.0
  /// -0.3.ergoClamp(0, 1);     // 0.0
  /// 5.ergoClamp(1, 10);       // 5.0
  /// ```
  double ergoClamp(num min, num max) {
    if (min > max) {
      throw ArgumentError('min ($min) must be <= max ($max)');
    }
    return clamp(min, max).toDouble();
  }

  /// Whether this value is within the inclusive range `[min, max]`.
  ///
  /// ```dart
  /// 5.ergoIsBetween(1, 10);   // true
  /// 5.ergoIsBetween(6, 10);   // false
  /// 5.ergoIsBetween(5, 5);    // true (inclusive)
  /// ```
  bool ergoIsBetween(num min, num max) => this >= min && this <= max;

  // ---------------------------------------------------------------------------
  // Rounding
  // ---------------------------------------------------------------------------

  /// This value rounded to [places] decimal places, returned as a `double`.
  ///
  /// Unlike `toStringAsFixed`, this returns a numeric value, not a string,
  /// so it can be used in further arithmetic without parsing back.
  ///
  /// ```dart
  /// 3.14159.ergoRoundTo(2);  // 3.14
  /// 2.5.ergoRoundTo(0);      // 3.0
  /// -1.234.ergoRoundTo(1);   // -1.2
  /// ```
  double ergoRoundTo(int places) {
    if (places < 0) {
      throw ArgumentError.value(places, 'places', 'Must be >= 0');
    }

    final mod = math.pow(10, places);
    return ((this * mod) + (this >= 0 ? 1e-9 : -1e-9)).round() / mod;
  }

  // ---------------------------------------------------------------------------
  // Formatting
  // ---------------------------------------------------------------------------

  /// This value formatted with comma thousands separators.
  ///
  /// Pure Dart, no `intl` dependency. Handles integers, negatives, and
  /// fractional values (fractional part is preserved as-is).
  ///
  /// ```dart
  /// 1234567.ergoToCommaString();     // '1,234,567'
  /// -1234567.ergoToCommaString();    // '-1,234,567'
  /// 1234567.89.ergoToCommaString();  // '1,234,567.89'
  /// 42.ergoToCommaString();          // '42'
  /// ```
  String ergoToCommaString() {
    final str = toString();
    final dotIndex = str.indexOf('.');

    final intPart = dotIndex >= 0 ? str.substring(0, dotIndex) : str;
    final fracPart = dotIndex >= 0 ? str.substring(dotIndex) : '';

    final isNegative = intPart.startsWith('-');
    final digits = isNegative ? intPart.substring(1) : intPart;

    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(digits[i]);
    }

    return '${isNegative ? '-' : ''}$buffer$fracPart';
  }

  /// This value expressed as a percentage string.
  ///
  /// Multiplies by 100, formats with [decimals] decimal places, and appends
  /// `%`.
  ///
  /// ```dart
  /// 0.456.ergoToPercent();             // '45.6%'
  /// 0.456.ergoToPercent(decimals: 0);  // '46%'
  /// 1.0.ergoToPercent();               // '100.0%'
  /// 0.0.ergoToPercent();               // '0.0%'
  /// ```
  String ergoToPercent({int decimals = 1}) {
    final percent = this * 100;
    return '${percent.toStringAsFixed(decimals)}%';
  }
}
