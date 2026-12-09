/// Extensions for transforming strings between common casing conventions.
extension ErgoStringCaseX on String {
  /// Converts this string to Title Case.
  ///
  /// Splits on whitespace, hyphens, underscores, and camelCase boundaries.
  /// The first letter of each word is uppercased, and the rest are lowercased.
  ///
  /// ```dart
  /// 'hello world'.ergoTitleCase; // 'Hello World'
  /// 'hello_world'.ergoTitleCase; // 'Hello World'
  /// ```
  String get ergoTitleCase {
    return _words.map((word) => _capitalize(word)).join(' ');
  }

  /// Converts this string to camelCase.
  ///
  /// The first word is lowercased, and subsequent words are capitalized.
  ///
  /// ```dart
  /// 'hello_world'.ergoCamelCase; // 'helloWorld'
  /// 'Hello World'.ergoCamelCase; // 'helloWorld'
  /// ```
  String get ergoCamelCase {
    final words = _words;
    if (words.isEmpty) return '';
    final first = words.first.toLowerCase();
    final rest = words.skip(1).map(_capitalize).join();
    return '$first$rest';
  }

  /// Converts this string to PascalCase (also known as UpperCamelCase).
  ///
  /// Every word is capitalized and joined without spaces.
  ///
  /// ```dart
  /// 'hello_world'.ergoPascalCase; // 'HelloWorld'
  /// ```
  String get ergoPascalCase {
    return _words.map(_capitalize).join();
  }

  /// Converts this string to snake_case.
  ///
  /// Words are lowercased and joined with underscores.
  ///
  /// ```dart
  /// 'helloWorld'.ergoSnakeCase; // 'hello_world'
  /// 'Hello World'.ergoSnakeCase; // 'hello_world'
  /// ```
  String get ergoSnakeCase {
    return _words.map((word) => word.toLowerCase()).join('_');
  }

  /// Converts this string to kebab-case.
  ///
  /// Words are lowercased and joined with hyphens.
  ///
  /// ```dart
  /// 'helloWorld'.ergoKebabCase; // 'hello-world'
  /// ```
  String get ergoKebabCase {
    return _words.map((word) => word.toLowerCase()).join('-');
  }

  /// Converts this string to CONSTANT_CASE (also known as SCREAMING_SNAKE_CASE).
  ///
  /// Words are uppercased and joined with underscores.
  ///
  /// ```dart
  /// 'helloWorld'.ergoConstantCase; // 'HELLO_WORLD'
  /// ```
  String get ergoConstantCase {
    return _words.map((word) => word.toUpperCase()).join('_');
  }

  /// Converts this string to Sentence case.
  ///
  /// The first word is capitalized, and subsequent words are lowercased.
  ///
  /// ```dart
  /// 'helloWorld'.ergoSentenceCase; // 'Hello world'
  /// ```
  String get ergoSentenceCase {
    final words = _words;
    if (words.isEmpty) return '';
    final first = _capitalize(words.first);
    final rest = words.skip(1).map((w) => w.toLowerCase()).join(' ');
    return '$first $rest'.trim();
  }

  // ---------------------------------------------------------------------------
  // Internal helpers
  // ---------------------------------------------------------------------------

  /// Splits the string into a list of words based on:
  /// - Whitespace
  /// - Underscores
  /// - Hyphens
  /// - camelCase boundaries (lowercase to uppercase)
  /// - Acronym boundaries (UPPERCASE to Uppercase + lowercase, e.g., XMLParser -> XML, Parser)
  /// - Number boundaries (Letter to Number, Number to Letter)
  List<String> get _words {
    if (isEmpty) return [];

    // Insert a space between lower-to-upper transitions (camelCase)
    final camelSplit = replaceAllMapped(
      RegExp(r'([a-z0-9])([A-Z])'),
      (m) => '${m[1]} ${m[2]}',
    );

    // Insert a space between acronym-to-word transitions (e.g., XMLParser -> XML Parser)
    final acronymSplit = camelSplit.replaceAllMapped(
      RegExp(r'([A-Z])([A-Z][a-z])'),
      (m) => '${m[1]} ${m[2]}',
    );

    // Insert a space between letter-to-number and number-to-letter transitions
    final numberSplit = acronymSplit.replaceAllMapped(
      RegExp(r'([a-zA-Z])([0-9])|([0-9])([a-zA-Z])'),
      (m) => '${m[1] ?? m[3]} ${m[2] ?? m[4]}',
    );

    // Split by whitespace, underscores, and hyphens
    return numberSplit
        .split(RegExp(r'[\s_-]+'))
        .where((word) => word.isNotEmpty)
        .toList();
  }

  /// Capitalizes the first letter of a word and lowercases the rest.
  String _capitalize(String word) {
    if (word.isEmpty) return '';
    if (word.length == 1) return word.toUpperCase();
    return word[0].toUpperCase() + word.substring(1).toLowerCase();
  }
}
