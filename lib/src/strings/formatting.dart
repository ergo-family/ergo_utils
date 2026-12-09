/// Extensions for formatting and displaying strings.
extension ErgoStringFormatX on String {
  /// Truncates the string to [maxLength] characters and appends [ellipsis].
  ///
  /// If the string is shorter than or equal to [maxLength], it is returned
  /// unchanged. The [ellipsis] length is included in the [maxLength] calculation,
  /// so the final string will never exceed [maxLength] characters.
  ///
  /// ```dart
  /// 'Hello world'.ergoTruncate(8); // 'Hello w…'
  /// ```
  String ergoTruncate(int maxLength, {String ellipsis = '…'}) {
    if (length <= maxLength || maxLength <= 0) return this;

    // Ensure we don't try to take a negative substring
    final effectiveLength = (maxLength - ellipsis.length).clamp(0, length);
    return '${substring(0, effectiveLength)}$ellipsis';
  }

  /// Truncates the string in the middle, keeping the beginning and end intact.
  ///
  /// Useful for displaying long identifiers, file paths, or URLs where both
  /// the start and end are important. The final string length will not exceed
  /// [maxLength].
  ///
  /// ```dart
  /// 'abcdefghijklmno'.ergoTruncateMiddle(9); // 'abcd…lmno'
  /// ```
  String ergoTruncateMiddle(int maxLength, {String ellipsis = '…'}) {
    if (length <= maxLength || maxLength <= 0) return this;

    final available = maxLength - ellipsis.length;
    if (available <= 0) return ellipsis;

    final startLength = (available / 2).ceil();
    final endLength = available - startLength;

    return '${substring(0, startLength)}$ellipsis${substring(length - endLength)}';
  }

  /// Masks a portion of the string, keeping [visibleStart] and [visibleEnd]
  /// characters visible.
  ///
  /// Useful for redacting sensitive information (like credit cards or emails).
  /// The masked section is replaced by repeating the [mask] string.
  ///
  /// ```dart
  /// '1234567890'.ergoMask(visibleEnd: 4); // '******7890'
  /// '1234567890'.ergoMask(visibleStart: 2, visibleEnd: 2); // '12******90'
  /// ```
  String ergoMask({
    int visibleStart = 0,
    int visibleEnd = 0,
    String mask = '*',
  }) {
    if (isEmpty) return this;
    if (visibleStart < 0 || visibleEnd < 0) {
      throw ArgumentError('visibleStart and visibleEnd must be non-negative.');
    }

    final start = visibleStart.clamp(0, length);
    final end = visibleEnd.clamp(0, length);

    // If start + end exceeds length, just return the string unmasked
    if (start + end >= length) return this;

    final maskLength = length - start - end;
    final maskString = mask * maskLength;

    return '${substring(0, start)}$maskString${substring(length - end)}';
  }

  /// Extracts the initials from the string.
  ///
  /// By default, returns the first letter of the first [count] words. Words
  /// are split on whitespace. The result is always uppercase.
  ///
  /// ```dart
  /// 'John Doe'.ergoInitials(); // 'JD'
  /// 'John Ronald Reuel Tolkien'.ergoInitials(count: 3); // 'JRR'
  /// ```
  String ergoInitials({int count = 2}) {
    if (isEmpty) return '';

    final words = trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .take(count);

    return words.map((w) => w[0].toUpperCase()).join();
  }

  /// Pluralizes the string based on [count].
  ///
  /// If [count] is 1, returns the string unchanged. Otherwise, appends an 's'
  /// or the provided [plural] suffix.
  ///
  /// ```dart
  /// 'item'.ergoPluralize(1); // 'item'
  /// 'item'.ergoPluralize(2); // 'items'
  /// 'city'.ergoPluralize(2, plural: 'cities'); // 'cities'
  /// ```
  String ergoPluralize(int count, {String? plural}) {
    if (count == 1) return this;
    return plural ?? '${this}s';
  }

  /// Converts the string to its ordinal form (1st, 2nd, 3rd, 4th, etc.).
  ///
  /// Assumes the string is a numeric integer. If it cannot be parsed, returns
  /// the string unchanged.
  ///
  /// ```dart
  /// '1'.ergoOrdinal(); // '1st'
  /// '12'.ergoOrdinal(); // '12th'
  /// ```
  String ergoOrdinal() {
    final number = int.tryParse(this);
    if (number == null) return this;

    // Handle negative numbers? Typically we just want the suffix for positive.
    final n = number.abs();

    // 11th, 12th, 13th are exceptions
    if (n % 100 >= 11 && n % 100 <= 13) {
      return '${this}th';
    }

    switch (n % 10) {
      case 1:
        return '${this}st';
      case 2:
        return '${this}nd';
      case 3:
        return '${this}rd';
      default:
        return '${this}th';
    }
  }

  /// Pads the string on the left until it reaches [width] characters.
  ///
  /// This is a convenience wrapper over `String.padLeft` that handles
  /// the case where the string is already longer than [width].
  /// (Actually, `String.padLeft` already handles this, but we provide this
  /// to keep the API consistent with future Ergo formatting helpers).
  ///
  /// ```dart
  /// '42'.ergoPadLeft(5); // '00042'
  /// ```
  String ergoPadLeft(int width, {String padding = '0'}) {
    return padLeft(width, padding);
  }
}
