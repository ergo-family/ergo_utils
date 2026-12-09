/// Extensions on nullable values (`T?`) for functional-style transformations
/// and safe fallbacks.
///
/// These avoid the verbose `if (x != null)` boilerplate without relying on
/// `package:dartx`, which introduces naming collisions.
extension ErgoNullableX<T> on T? {
  /// Transforms this value if it is non-null, otherwise returns `null`.
  ///
  /// This is the Ergo equivalent of Kotlin's `let` or Swift's optional
  /// chaining. It is named `letErgo` to avoid a collision with `dartx.let`,
  /// which operates on non-nullable values.
  ///
  /// ```dart
  /// final nameLength = user?.name.letErgo((n) => n.length);
  /// ```
  R? letErgo<R>(R Function(T value) transform) {
    final value = this;
    return value != null ? transform(value) : null;
  }

  /// Returns this value if it is non-null, otherwise returns [fallback].
  ///
  /// A readable alternative to the `??` operator when chaining. The `??`
  /// operator is fine for simple cases, but `orElse` reads better in long
  /// pipelines.
  ///
  /// ```dart
  /// final displayName = user.nickname.orElse('Anonymous');
  /// ```
  T orElse(T fallback) {
    return this ?? fallback;
  }

  /// Returns this value, coerced to nullable.
  ///
  /// Useful for explicitly declaring intent when a non-nullable value is
  /// assigned to a nullable variable or returned from a function. Mostly
  /// a semantic clarity helper.
  T? get orNull => this;

  /// Whether this value is not `null`.
  ///
  /// Convenience over `value != null`, which reads awkwardly in boolean
  /// chains.
  bool get isNotNull => this != null;

  /// Executes [sideEffect] on this value if it is non-null, then returns
  /// the original value.
  ///
  /// Useful for injecting side effects (like analytics logging) into a
  /// pipeline without breaking the chain. Named `alsoErgo` to avoid a
  /// collision with `dartx.also`.
  ///
  /// ```dart
  /// final user = fetchUser()
  ///     ?.alsoErgo((u) => analytics.identify(u.id));
  /// ```
  T? alsoErgo(void Function(T value) sideEffect) {
    final value = this;
    if (value != null) {
      sideEffect(value);
    }
    return value;
  }
}
