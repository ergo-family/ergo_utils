/// Extensions for validating string formats.
extension ErgoStringValidateX on String {
  // --- RegExp Constants (compiled once for performance) ---

  static final _emailRegex = RegExp(
    r'^[a-zA-Z0-9.!#$%&’*+/=?^_`{|}~-]+@'
    r'[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?'
    r'(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)+$',
  );

  static final _urlRegex = RegExp(
    r'^(https?|ftp)://[^\s/$.?#].[^\s]*$',
    caseSensitive: false,
  );

  static final _phoneRegex = RegExp(r'^\+?[0-9]{7,15}$');

  static final _numericRegex = RegExp(r'^[0-9]+$');

  static final _alphanumericRegex = RegExp(r'^[a-zA-Z0-9]+$');

  static final _hexColorRegex = RegExp(
    r'^#([0-9a-fA-F]{3}|[0-9a-fA-F]{6}|[0-9a-fA-F]{8})$',
  );

  static final _uuidRegex = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[1-5][0-9a-fA-F]{3}-[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12}$',
  );

  static final _isbn10Regex = RegExp(r'^[0-9]{9}[0-9Xx]$');
  static final _isbn13Regex = RegExp(r'^[0-9]{13}$');

  static final _creditCardRegex = RegExp(r'^[0-9]{13,19}$');

  static final _whitespaceRegex = RegExp(r'^\s*$');

  /// Whether this string is a valid email address.
  ///
  /// Uses a pragmatic RFC 5322 subset that covers 99% of real-world emails
  /// without the catastrophic backtracking of fully compliant regexes.
  bool get ergoIsEmail => _emailRegex.hasMatch(this);

  /// Whether this string is a valid URL.
  ///
  /// Accepts `http`, `https`, and `ftp` schemes.
  bool get ergoIsUrl => _urlRegex.hasMatch(this);

  /// Whether this string is a valid international phone number.
  ///
  /// Accepts an optional leading `+`, followed by 7 to 15 digits.
  /// Does not enforce country-specific formatting or separators.
  bool get ergoIsPhone => _phoneRegex.hasMatch(this);

  /// Whether this string contains only digits (`0-9`).
  bool get ergoIsNumeric => _numericRegex.hasMatch(this);

  /// Whether this string contains only letters and digits.
  bool get ergoIsAlphanumeric => _alphanumericRegex.hasMatch(this);

  /// Whether this string is a valid hex color code.
  ///
  /// Accepts `#RGB`, `#RRGGBB`, and `#AARRGGBB` formats.
  bool get ergoIsHexColor => _hexColorRegex.hasMatch(this);

  /// Whether this string is a valid UUID (v1 to v5).
  bool get ergoIsUuid => _uuidRegex.hasMatch(this);

  /// Whether this string is a valid ISBN-10 or ISBN-13.
  ///
  /// Validates the checksum algorithm, not just the length and characters.
  bool get ergoIsIsbn {
    final clean = replaceAll(RegExp(r'[-\s]'), '');

    if (_isbn10Regex.hasMatch(clean)) {
      var sum = 0;
      for (var i = 0; i < 9; i++) {
        sum += int.parse(clean[i]) * (10 - i);
      }
      final lastChar = clean[9].toUpperCase();
      final lastValue = lastChar == 'X' ? 10 : int.parse(lastChar);
      sum += lastValue;
      return sum % 11 == 0;
    }

    if (_isbn13Regex.hasMatch(clean)) {
      var sum = 0;
      for (var i = 0; i < 12; i++) {
        final digit = int.parse(clean[i]);
        sum += (i.isEven ? 1 : 3) * digit;
      }
      final checkDigit = int.parse(clean[12]);
      final calculated = (10 - (sum % 10)) % 10;
      return checkDigit == calculated;
    }

    return false;
  }

  /// Whether this string is a valid credit card number.
  ///
  /// Validates the length (13-19 digits) and the Luhn algorithm checksum.
  /// Use this alongside length-specific regexes if you need to enforce
  /// specific card networks (Visa, Mastercard, etc.).
  bool get ergoIsCreditCard {
    final clean = replaceAll(RegExp(r'[-\s]'), '');
    if (!_creditCardRegex.hasMatch(clean)) return false;

    var sum = 0;
    var isEven = false;

    // Iterate from right to left for the Luhn algorithm
    for (var i = clean.length - 1; i >= 0; i--) {
      var digit = int.parse(clean[i]);

      if (isEven) {
        digit *= 2;
        if (digit > 9) digit -= 9;
      }

      sum += digit;
      isEven = !isEven;
    }

    return sum % 10 == 0;
  }

  /// Whether this string contains only whitespace characters (or is empty).
  ///
  /// Returns `true` for `"   "`, `"\n"`, and `""`.
  bool get ergoHasOnlyWhitespace => _whitespaceRegex.hasMatch(this);
}

/// Extensions for validating nullable strings.
extension ErgoNullableStringValidateX on String? {
  /// Whether this string is `null`, empty, or contains only whitespace.
  bool get isBlankErgo => this == null || this!.ergoHasOnlyWhitespace;

  /// The opposite of [isBlankErgo].
  bool get isNotBlankErgo => !isBlankErgo;

  /// Whether this string is `null` or empty.
  bool get ergoIsNullOrEmpty => this == null || this!.isEmpty;

  /// The opposite of [ergoIsNullOrEmpty].
  bool get ergoIsNotNullOrEmpty => !ergoIsNullOrEmpty;
}
