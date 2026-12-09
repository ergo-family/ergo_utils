/// Extensions for comparing, diffing, and measuring similarity between strings.
extension ErgoStringCompareX on String {
  /// Whether this string equals [other], ignoring case.
  ///
  /// ```dart
  /// 'Hello'.ergoEqualsIgnoreCase('hello'); // true
  /// ```
  bool ergoEqualsIgnoreCase(String other) {
    return toLowerCase() == other.toLowerCase();
  }

  /// Whether this string contains [other], ignoring case.
  ///
  /// ```dart
  /// 'Hello World'.ergoContainsIgnoreCase('WORLD'); // true
  /// ```
  bool ergoContainsIgnoreCase(String other) {
    return toLowerCase().contains(other.toLowerCase());
  }

  /// Whether this string starts with [other], ignoring case.
  ///
  /// ```dart
  /// 'Hello World'.ergoStartsWithIgnoreCase('hello'); // true
  /// ```
  bool ergoStartsWithIgnoreCase(String other) {
    return toLowerCase().startsWith(other.toLowerCase());
  }

  /// Whether this string ends with [other], ignoring case.
  ///
  /// ```dart
  /// 'Hello World'.ergoEndsWithIgnoreCase('WORLD'); // true
  /// ```
  bool ergoEndsWithIgnoreCase(String other) {
    return toLowerCase().endsWith(other.toLowerCase());
  }

  /// Calculates the Levenshtein distance between this string and [other].
  ///
  /// The Levenshtein distance is the minimum number of single-character
  /// edits (insertions, deletions, or substitutions) required to change
  /// one string into the other.
  ///
  /// Returns `0` if the strings are identical.
  ///
  /// ```dart
  /// 'kitten'.ergoLevenshtein('sitting'); // 3
  /// ```
  int ergoLevenshtein(String other) {
    if (this == other) return 0;
    if (isEmpty) return other.length;
    if (other.isEmpty) return length;

    // Use a 1D array (current row) to save memory (O(min(n,m)) space)
    var previousRow = List<int>.generate(other.length + 1, (i) => i);

    for (var i = 0; i < length; i++) {
      final currentRow = List<int>.filled(other.length + 1, 0);
      currentRow[0] = i + 1;

      for (var j = 0; j < other.length; j++) {
        final cost = this[i] == other[j] ? 0 : 1;
        currentRow[j + 1] = _min(
          currentRow[j] + 1, // Deletion
          previousRow[j + 1] + 1, // Insertion
          previousRow[j] + cost, // Substitution
        );
      }
      previousRow = currentRow;
    }

    return previousRow[other.length];
  }

  /// Calculates a normalized similarity score between `0.0` and `1.0`.
  ///
  /// `1.0` means the strings are identical (or both empty), and `0.0` means
  /// they share no characters in the same positions (maximum edit distance).
  ///
  /// Useful for fuzzy search, auto-suggest, and typo detection.
  ///
  /// ```dart
  /// 'kitten'.ergoSimilarity('sitting'); // ~0.57
  /// 'hello'.ergoSimilarity('hello');    // 1.0
  /// ```
  double ergoSimilarity(String other) {
    if (this == other) return 1.0;
    if (isEmpty && other.isEmpty) return 1.0;

    final maxLength = length > other.length ? length : other.length;
    if (maxLength == 0) return 1.0;

    final distance = ergoLevenshtein(other);
    return 1.0 - (distance / maxLength);
  }

  /// Returns a string showing the differences between this string and [other].
  ///
  /// Characters in [other] that differ from this string are wrapped in
  /// brackets `[ ]`. This is a simple positional diff, not a smart
  /// word-level or line-level diff.
  ///
  /// ```dart
  /// 'Hello World'.ergoDiff('Hello there');
  /// // 'Hello [t][h][e][r][e]'
  /// ```
  String ergoDiff(String other) {
    final buffer = StringBuffer();
    final maxLength = length > other.length ? length : other.length;

    for (var i = 0; i < maxLength; i++) {
      if (i < length && i < other.length) {
        if (this[i] == other[i]) {
          buffer.write(this[i]);
        } else {
          buffer.write('[${other[i]}]');
        }
      } else if (i < other.length) {
        // extra characters in other
        buffer.write('[${other[i]}]');
      } else {
        // missing characters from other (present in this)
        buffer.write('[ ]');
      }
    }

    return buffer.toString();
  }

  // ---------------------------------------------------------------------------
  // Internal helpers
  // ---------------------------------------------------------------------------

  int _min(int a, int b, int c) {
    final min = a < b ? a : b;
    return min < c ? min : c;
  }
}
