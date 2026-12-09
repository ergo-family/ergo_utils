/// Extensions for safely inspecting nullable strings.
///
/// These helpers exist to remove the repeated `value == null || value.isEmpty`
/// and `value?.trim().isEmpty ?? true` patterns that appear in every screen
/// that renders user-supplied data.
extension ErgoNullableStringX on String? {
  /// Whether this string is `null`, empty, or contains only whitespace.
  ///
  /// The most common "is there actually content here?" check. Returns `true`
  /// for `null`, `''`, `'   '`, `'\n'`, and `'\t'`.
  ///
  /// ```dart
  /// String? input = user.nickname;
  /// if (input.isBlankErgo) {
  ///   showDefault();
  /// }
  /// ```
  bool get isBlankErgo => this == null || this!.trim().isEmpty;

  /// The opposite of [isBlankErgo].
  ///
  /// Returns `true` when this string is non-null and contains at least one
  /// non-whitespace character.
  bool get isNotBlankErgo => !isBlankErgo;

  /// Whether this string is `null` or empty.
  ///
  /// Unlike [isBlankErgo], this returns `false` for strings that contain
  /// only whitespace. Use this when whitespace-only input should be treated
  /// as "not empty" (rare, but occasionally correct for content that is
  /// legitimately whitespace).
  bool get ergoIsNullOrEmpty => this == null || this!.isEmpty;

  /// The opposite of [ergoIsNullOrEmpty].
  bool get ergoIsNotNullOrEmpty => !ergoIsNullOrEmpty;

  /// Returns this string if it is non-blank, otherwise returns [fallback].
  ///
  /// Combines the null check, whitespace check, and fallback into one call.
  /// Returns [fallback] for `null`, `''`, and `'   '`.
  ///
  /// ```dart
  /// final displayName = user.nickname.orIfBlankErgo('Anonymous');
  /// ```
  String orIfBlankErgo(String fallback) => isBlankErgo ? fallback : this!;

  /// Returns this string if it is non-null, otherwise returns [fallback].
  ///
  /// Unlike [orIfBlankErgo], this returns the original string even when it
  /// is whitespace-only. Returns [fallback] only for `null`.
  String orIfNullErgo(String fallback) => this ?? fallback;
}
