/// Extensions for safely inspecting and defaulting nullable strings.
///
/// These helpers exist to remove the repeated `value == null || value.isEmpty`
/// and `value?.trim().isEmpty ?? true` patterns that appear in every screen
/// that renders user-supplied data.
extension ErgoNullableStringX on String? {
  // ---------------------------------------------------------------------------
  // Blank / empty checks
  // ---------------------------------------------------------------------------

  /// Whether this string is `null`, empty, or contains only whitespace.
  ///
  /// Returns `true` for `null`, `''`, `'   '`, `'\n'`, and `'\t'`.
  bool get isBlankErgo => this == null || this!.trim().isEmpty;

  /// The opposite of [isBlankErgo].
  bool get isNotBlankErgo => !isBlankErgo;

  /// Whether this string is `null` or empty.
  ///
  /// Unlike [isBlankErgo], returns `false` for whitespace-only strings.
  bool get ergoIsNullOrEmpty => this == null || this!.isEmpty;

  /// The opposite of [ergoIsNullOrEmpty].
  bool get ergoIsNotNullOrEmpty => !ergoIsNullOrEmpty;

  // ---------------------------------------------------------------------------
  // Fallback / defaulting
  // ---------------------------------------------------------------------------

  /// Returns this string if it is non-blank, otherwise returns [fallback].
  ///
  /// Returns [fallback] for `null`, `''`, and `'   '`.
  ///
  /// ```dart
  /// final displayName = user.nickname.orIfBlankErgo('Anonymous');
  /// ```
  String orIfBlankErgo(String fallback) => isBlankErgo ? fallback : this!;

  /// Returns this string if it is non-null, otherwise returns [fallback].
  ///
  /// Unlike [orIfBlankErgo], returns the original string even when it is
  /// whitespace-only. Returns [fallback] only for `null`.
  String orIfNullErgo(String fallback) => this ?? fallback;

  /// Returns this string if non-blank, otherwise returns the empty string.
  ///
  /// Equivalent to `orIfBlankErgo('')`. Useful in widget builders where a
  /// `Text` widget must always be given a non-null string.
  ///
  /// ```dart
  /// Text(user.nickname.orEmpty); // never throws
  /// ```
  String get orEmpty => isBlankErgo ? '' : this!;

  /// Returns this string if non-blank, otherwise returns an em dash (`—`).
  ///
  /// The conventional placeholder for "no value" in tabular UI.
  ///
  /// ```dart
  /// Text(user.phone.orDash);
  /// ```
  String get orDash => isBlankErgo ? '—' : this!;

  /// Returns this string if non-blank, otherwise returns [fallback].
  ///
  /// An alias of [orIfBlankErgo] kept for symmetry with the `ergo` prefix
  /// convention used elsewhere in this file and in `ErgoNullableX`.
  ///
  /// ```dart
  /// final display = user.email.ergoOrElse('not set');
  /// ```
  String ergoOrElse(String fallback) => orIfBlankErgo(fallback);

  // ---------------------------------------------------------------------------
  // Trimming
  // ---------------------------------------------------------------------------

  /// Returns this string trimmed of leading and trailing whitespace, or
  /// `null` if the trimmed result is empty.
  ///
  /// Useful when you want to normalize user input but preserve the
  /// "no value" signal for downstream logic.
  ///
  /// ```dart
  /// '  hello  '.ergoTrimmedOrNull; // 'hello'
  /// '  '.ergoTrimmedOrNull;        // null
  /// null.ergoTrimmedOrNull;        // null
  /// ```
  String? get ergoTrimmedOrNull {
    final trimmed = this?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
