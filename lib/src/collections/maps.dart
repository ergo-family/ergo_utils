/// Extensions on [Map] for safe lookups.
extension ErgoMapX<K, V> on Map<K, V> {
  /// Returns the value for [key] if it exists, otherwise returns [fallback].
  ///
  /// Cleaner than `map[key] ?? fallback` when [V] is non-nullable.
  ///
  /// ```dart
  /// final score = scores.ergoGetOrDefault('player1', 0);
  /// ```
  V ergoGetOrDefault(K key, V fallback) {
    return this[key] ?? fallback;
  }
}
