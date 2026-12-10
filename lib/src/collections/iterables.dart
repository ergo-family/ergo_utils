/// Extensions on [Iterable] for safe lookups and transformations.
extension ErgoIterableX<T> on Iterable<T> {
  /// Returns the first element that satisfies the given [test], or `null` if
  /// no element matches.
  ///
  /// Replaces the verbose `firstWhere(..., orElse: () => null)` which requires
  /// the iterable to be nullable.
  ///
  /// ```dart
  /// final user = users.ergoFirstWhereOrNull((u) => u.id == 5);
  /// if (user != null) { ... }
  /// ```
  T? ergoFirstWhereOrNull(bool Function(T element) test) {
    for (final element in this) {
      if (test(element)) return element;
    }
    return null;
  }

  /// Groups elements into a [Map] based on the [keySelector].
  ///
  /// ```dart
  /// final users = [User(role: 'admin'), User(role: 'user')];
  /// final grouped = users.ergoGroupBy((u) => u.role);
  /// // {'admin': [User], 'user': [User]}
  /// ```
  Map<K, List<T>> ergoGroupBy<K>(K Function(T element) keySelector) {
    final map = <K, List<T>>{};
    for (final element in this) {
      final key = keySelector(element);
      (map[key] ??= []).add(element);
    }
    return map;
  }
}

/// Extensions on [List] for safe index lookups.
extension ErgoListX<T> on List<T> {
  /// Returns the element at [index], or `null` if the index is out of bounds.
  ///
  /// Safely avoids the [RangeError] thrown by the `[]` operator.
  ///
  /// ```dart
  /// final item = myList.ergoGetOrNull(5);
  /// ```
  T? ergoGetOrNull(int index) {
    if (index < 0 || index >= length) return null;
    return this[index];
  }
}
