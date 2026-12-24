/// Extensions for formatting numbers compactly and as byte sizes.
///
/// Both methods are zero-dependency pure Dart — no `intl`, no `number_format`.
extension ErgoNumFormatX on num {
  /// Formats this number in compact notation.
  ///
  /// Uses K (thousands), M (millions), B (billions), T (trillions) suffixes.
  /// Numbers below 1,000 are returned as-is.
  ///
  /// Trailing zeros in the decimal part are dropped: `1000.ergoFormatCompact()`
  /// returns `"1K"`, not `"1.0K"`.
  ///
  /// ```dart
  /// 12500.ergoFormatCompact();       // "12.5K"
  /// 1500000.ergoFormatCompact();     // "1.5M"
  /// 2300000000.ergoFormatCompact();  // "2.3B"
  /// 999.ergoFormatCompact();         // "999"
  /// ```
  String ergoFormatCompact({int precision = 1}) {
    if (precision < 0) {
      throw ArgumentError.value(precision, 'precision', 'Must be >= 0');
    }

    final absValue = abs();
    if (absValue < 1000) {
      return toString();
    }

    const units = ['K', 'M', 'B', 'T'];
    var value = absValue.toDouble();
    var unitIndex = -1;

    while (value >= 1000 && unitIndex < units.length - 1) {
      value /= 1000;
      unitIndex++;
    }

    final formatted = _stripTrailingZeros(value.toStringAsFixed(precision));
    final sign = this < 0 ? '-' : '';
    return '$sign$formatted${units[unitIndex]}';
  }

  /// Formats this number as a byte size.
  ///
  /// Uses binary units by default (1 KB = 1024 bytes). Set [decimal] to true
  /// to use SI units (1 KB = 1000 bytes).
  ///
  /// ```dart
  /// 1536.ergoFormatBytes();               // "1.5 KB"
  /// 1048576.ergoFormatBytes();            // "1 MB"
  /// 1500.ergoFormatBytes(decimal: true);  // "1.5 KB"
  /// ```
  String ergoFormatBytes({bool decimal = false, int precision = 1}) {
    if (precision < 0) {
      throw ArgumentError.value(precision, 'precision', 'Must be >= 0');
    }

    if (this == 0) return '0 B';

    final base = decimal ? 1000 : 1024;
    const units = ['B', 'KB', 'MB', 'GB', 'TB'];

    var value = abs().toDouble();
    var unitIndex = 0;

    while (value >= base && unitIndex < units.length - 1) {
      value /= base;
      unitIndex++;
    }

    final formatted = unitIndex == 0
        ? value.toInt().toString()
        : _stripTrailingZeros(value.toStringAsFixed(precision));

    final sign = this < 0 ? '-' : '';
    return '$sign$formatted ${units[unitIndex]}';
  }

  /// Removes trailing zeros from a fixed-point decimal string.
  ///
  /// `"1.0"` → `"1"`, `"1.50"` → `"1.5"`, `"1.00"` → `"1"`, `"1"` → `"1"`.
  String _stripTrailingZeros(String value) {
    if (!value.contains('.')) return value;
    return value.replaceAll(RegExp(r'\.?0+$'), '');
  }
}
