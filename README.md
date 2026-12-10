# ergo_utils

[![pub package](https://img.shields.io/pub/v/ergo_utils.svg)](https://pub.dev/packages/ergo_utils)
[![License: BSD-3-Clause](https://img.shields.io/badge/license-BSD--3--Clause-blue.svg)](https://github.com/ergo-family/ergo_utils/blob/main/LICENSE)

A lightweight, UI-kit-agnostic foundation package for Flutter that eliminates daily boilerplate.

`ergo_utils` imports **only** `package:flutter/widgets.dart` and has **zero runtime dependencies**. It works seamlessly whether your app uses Material, Cupertino, Fluent UI, or a completely custom design system.

---

## Table of Contents

- [Installation](#installation)
- [Quick Start](#quick-start)
- [API Reference](#api-reference)
  - [BuildContext](#buildcontext)
  - [Floating Effects (UI-Kit Agnostic)](#floating-effects-ui-kit-agnostic)
  - [Strings](#strings)
  - [Numbers](#numbers)
  - [Null-Safe Values](#null-safe-values)
  - [Time (Debounce & Throttle)](#time-debounce--throttle)
  - [Spacing](#spacing)
  - [Async & Flow Control](#async--flow-control)
  - [Collections](#collections)
  - [Dates & Times](#dates--times)
  - [Frame Helpers](#frame-helpers)
- [License](#license)

---

## Installation

Add `ergo_utils` to your `pubspec.yaml`:

```yaml
dependencies:
  ergo_utils: ^1.0.0
```

Then import it:

```dart
import 'package:ergo_utils/ergo_utils.dart';
```

---

## Quick Start

```dart
import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter/widgets.dart';

class MyDemoWidget extends StatelessWidget {
  const MyDemoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final ergo = context.ergo;
    String? username;

    return Container(
      padding: ergo.viewPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Screen dimensions
          Text('Screen: ${ergo.screenWidth.toInt()} × ${ergo.screenHeight.toInt()}'),

          // Null-safe string fallback
          Text('User: ${username.orDash}'), // Outputs: "User: —"

          // String casing
          Text('hello world'.ergoTitleCase), // Outputs: "Hello World"

          // Concise spacing
          16.vGapErgo,

          // UI-kit-agnostic snackbar (no Scaffold required)
          GestureDetector(
            onTap: () => ergo.snackBar('Tapped!'),
            child: const Text('Tap me'),
          ),
        ],
      ),
    );
  }
}
```

---

## API Reference

### BuildContext

Access media queries, theme brightness, locale, and focus helpers directly via `context.ergo`.

| Property / Method                             | Description                                            |
| :-------------------------------------------- | :----------------------------------------------------- |
| `screenSize` / `screenWidth` / `screenHeight` | Current screen dimensions (`Size` and `double`).       |
| `viewInsets`                                  | Current keyboard / system view insets (`EdgeInsets`).  |
| `viewPadding` / `padding`                     | Safe-area insets (`EdgeInsets`).                       |
| `devicePixelRatio`                            | Device pixel ratio (`double`).                         |
| `isPortrait` / `isLandscape`                  | Orientation checks (`bool`).                           |
| `platformBrightness` / `brightness`           | Current OS `Brightness`.                               |
| `platformIsDark` / `platformIsLight`          | OS theme mode checks (`bool`).                         |
| `textDirection` / `isRtl` / `isLtr`           | Current `TextDirection` and directional booleans.      |
| `locale`                                      | Current `Locale`.                                      |
| `defaultTextStyle`                            | Nearest `DefaultTextStyle`.                            |
| `unfocus()`                                   | Unfocuses the current `FocusScope`.                    |
| `unfocusAndThen(callback)`                    | Unfocuses the current scope, then executes `callback`. |

---

### Floating Effects (UI-Kit Agnostic)

Display overlays, dialogs, and sheets **without a `Scaffold` or `MaterialApp`**, powered purely by `Overlay` and `showGeneralDialog`.

| Method                              | Description                                                                 |
| :---------------------------------- | :-------------------------------------------------------------------------- |
| `context.ergo.snack(builder)`       | Display a custom floating widget overlay.                                   |
| `context.ergo.snackBar(message)`    | Display a clean text snackbar.                                              |
| `context.ergo.snackError(message)`  | Display a red error snackbar.                                               |
| `context.ergo.dialog<T>(builder)`   | Show a custom dialog and return a typed result `T?`.                        |
| `context.ergo.confirm(builder)`     | Show a confirmation dialog returning `bool`.                                |
| `context.ergo.sheet<T>(builder)`    | Show a slide-up modal bottom sheet.                                         |
| `context.ergo.runWithSnack(action)` | Execute a `Future` and automatically show a snackbar on success or failure. |

---

### Strings

#### Casing

| Getter             | Input           | Output          |
| :----------------- | :-------------- | :-------------- |
| `ergoTitleCase`    | `"hello world"` | `"Hello World"` |
| `ergoCamelCase`    | `"hello_world"` | `"helloWorld"`  |
| `ergoPascalCase`   | `"hello_world"` | `"HelloWorld"`  |
| `ergoSnakeCase`    | `"helloWorld"`  | `"hello_world"` |
| `ergoKebabCase`    | `"helloWorld"`  | `"hello-world"` |
| `ergoConstantCase` | `"helloWorld"`  | `"HELLO_WORLD"` |
| `ergoSentenceCase` | `"helloWorld"`  | `"Hello world"` |

#### Validation

| Getter                  | Description                                                |
| :---------------------- | :--------------------------------------------------------- |
| `ergoIsEmail`           | Validates standard email format.                           |
| `ergoIsUrl`             | Validates URL format.                                      |
| `ergoIsPhone`           | Validates international phone number format.               |
| `ergoIsNumeric`         | Checks if string contains digits only.                     |
| `ergoIsAlphanumeric`    | Checks if string contains letters and digits only.         |
| `ergoIsHexColor`        | Validates hex colors (`#FFF`, `#FFFFFF`, `#FFFFFFFF`).     |
| `ergoIsUuid`            | Validates UUID (v1–v5).                                    |
| `ergoIsIsbn`            | Validates ISBN-10 or ISBN-13 (with checksum verification). |
| `ergoIsCreditCard`      | Validates credit card numbers (Luhn algorithm).            |
| `ergoHasOnlyWhitespace` | Checks if string contains only spaces, tabs, or newlines.  |

#### Formatting

| Method                               | Description / Example                                                           |
| :----------------------------------- | :------------------------------------------------------------------------------ |
| `ergoTruncate(maxLength)`            | Truncates string to `maxLength` with an ellipsis (`…`).                         |
| `ergoTruncateMiddle(maxLength)`      | Truncates from the middle (useful for file paths or hashes).                    |
| `ergoMask(visibleStart, visibleEnd)` | Masks middle characters (e.g., `"1234567890".ergoMask(0, 4)` → `"******7890"`). |
| `ergoInitials([count])`              | Extracts initials (e.g., `"John Doe".ergoInitials()` → `"JD"`).                 |
| `ergoPluralize(count, [plural])`     | Appends `'s'` (or custom plural) when `count != 1`.                             |
| `ergoOrdinal()`                      | Appends English ordinal suffix (e.g., `"1".ergoOrdinal()` → `"1st"`).           |
| `ergoPadLeft(width, [padding])`      | Pads string on the left to reach `width`.                                       |

#### Parsing & Sanitization

| Getter / Method          | Description                                                              |
| :----------------------- | :----------------------------------------------------------------------- |
| `ergoTryInt`             | Safely parses to `int?`.                                                 |
| `ergoTryDouble`          | Safely parses to `double?`.                                              |
| `ergoTryBool`            | Safely parses `'true'`, `'t'`, `'1'` (and false equivalents) to `bool?`. |
| `ergoTryDateTime`        | Safely parses to `DateTime?`.                                            |
| `ergoTryColor`           | Safely parses hex string to an ARGB `int?`.                              |
| `ergoTryUri`             | Safely parses to `Uri?` (rejects unencoded spaces).                      |
| `ergoWords`              | Splits string into a `List<String>` of words.                            |
| `ergoDigitsOnly`         | Strips all non-digit characters.                                         |
| `ergoRemoveWhitespace`   | Strips all whitespace characters.                                        |
| `ergoCollapseWhitespace` | Collapses consecutive whitespace into a single space.                    |

#### Comparison

| Method                            | Description                                            |
| :-------------------------------- | :----------------------------------------------------- |
| `ergoEqualsIgnoreCase(other)`     | Case-insensitive equality check.                       |
| `ergoContainsIgnoreCase(other)`   | Case-insensitive substring check.                      |
| `ergoStartsWithIgnoreCase(other)` | Case-insensitive prefix check.                         |
| `ergoEndsWithIgnoreCase(other)`   | Case-insensitive suffix check.                         |
| `ergoLevenshtein(other)`          | Computes Levenshtein edit distance (`int`).            |
| `ergoSimilarity(other)`           | Computes normalized similarity score (`0.0` to `1.0`). |
| `ergoDiff(other)`                 | Highlights string differences using brackets.          |

#### Encoding & Escaping

| Getter / Method      | Description                                        |
| :------------------- | :------------------------------------------------- |
| `ergoBase64Encode`   | Encodes string to Base64.                          |
| `ergoBase64Decode`   | Decodes Base64 string (returns `null` if invalid). |
| `ergoEscapeHtml()`   | Escapes `&`, `<`, `>`, `"`, and `'`.               |
| `ergoUnescapeHtml()` | Unescapes HTML entities.                           |
| `ergoEscapeRegExp`   | Escapes special regular expression characters.     |
| `ergoEscapeUri`      | Percent-encodes string for safe URI usage.         |

#### Null-Safe String Helpers (`String?`)

| Getter / Method                              | Description                                                |
| :------------------------------------------- | :--------------------------------------------------------- |
| `isBlankErgo` / `isNotBlankErgo`             | `true` if `null`, empty, or whitespace-only (and inverse). |
| `ergoIsNullOrEmpty` / `ergoIsNotNullOrEmpty` | `true` if `null` or `""` (and inverse).                    |
| `orIfBlankErgo(fallback)`                    | Returns `fallback` if string is `null` or blank.           |
| `orIfNullErgo(fallback)`                     | Returns `fallback` if string is `null`.                    |
| `orEmpty`                                    | Returns `""` if `null` or blank.                           |
| `orDash`                                     | Returns `"—"` if `null` or blank.                          |
| `ergoTrimmedOrNull`                          | Trims string, returning `null` if the result is empty.     |

---

### Numbers (`num`)

| Method                      | Description / Example                                               |
| :-------------------------- | :------------------------------------------------------------------ |
| `ergoClamp(min, max)`       | Clamps value between `min` and `max`.                               |
| `ergoIsBetween(min, max)`   | Returns `true` if `min <= value <= max`.                            |
| `ergoRoundTo(places)`       | Rounds to `places` decimal places (`double`).                       |
| `ergoToCommaString()`       | Formats with thousand separators (e.g., `1234567` → `"1,234,567"`). |
| `ergoToPercent([decimals])` | Formats as percentage (e.g., `45.6` → `"45.6%"`).                   |

---

### Null-Safe Values (`T?`)

Kotlin-inspired scope helpers for concise null handling:

```dart
final length = nullableName?.letErgo((name) => name.trim().length) ?? 0;
```

| Getter / Method        | Description                                                   |
| :--------------------- | :------------------------------------------------------------ |
| `letErgo(transform)`   | Transforms the value if non-null; otherwise returns `null`.   |
| `alsoErgo(sideEffect)` | Executes `sideEffect(value)` if non-null and returns `value`. |
| `orElse(fallback)`     | Returns value if non-null, otherwise `fallback`.              |
| `orNull`               | Explicitly types value as nullable (`T?`).                    |
| `isNotNull`            | Convenience getter for `this != null`.                        |

---

### Time (Debounce & Throttle)

Rate-limit callbacks without manual `Timer` management. Both return an `ErgoTimer` instance that can be cancelled via `.cancel()`.

```dart
final debouncedSearch = ergoDebounce(
  () => fetchResults(query),
  const Duration(milliseconds: 300),
);
```

| Function                         | Description                                                         |
| :------------------------------- | :------------------------------------------------------------------ |
| `ergoDebounce(action, duration)` | Delays execution until `duration` has elapsed since the last call.  |
| `ergoThrottle(action, duration)` | Executes immediately, then ignores subsequent calls for `duration`. |

---

### Spacing (`num`)

Replace verbose `SizedBox` widgets with readable numeric extensions:

| Getter        | Equivalent Widget      |
| :------------ | :--------------------- |
| `16.vGapErgo` | `SizedBox(height: 16)` |
| `12.hGapErgo` | `SizedBox(width: 12)`  |

---

### Async & Flow Control

Handle network requests and async logic safely without third-party packages.

| Function / Method                         | Description                                                              |
| :---------------------------------------- | :----------------------------------------------------------------------- |
| `ergoRetry(action, {maxAttempts, delay})` | Retries a failing `Future` up to `maxAttempts` times with a delay.       |
| `future.ergoTimeoutOrNull(duration)`      | Resolves to `null` if the future times out, avoiding `TimeoutException`. |

---

### Collections

Safe lookups, grouping, and index access for `Iterable`, `List`, and `Map`.

| Method                                | Description                                                     |
| :------------------------------------ | :-------------------------------------------------------------- |
| `iterable.ergoFirstWhereOrNull(test)` | Returns the first matching element or `null` (no `StateError`). |
| `iterable.ergoGroupBy(keySelector)`   | Groups elements into a `Map<K, List<T>>`.                       |
| `list.ergoGetOrNull(index)`           | Returns the element at `index` or `null` (no `RangeError`).     |
| `map.ergoGetOrDefault(key, fallback)` | Safely retrieves a map value with a typed fallback.             |

---

### Dates & Times

Human-readable relative formatting and safe calendar comparisons.

| Method                      | Description / Example                                             |
| :-------------------------- | :---------------------------------------------------------------- |
| `date.ergoTimeAgo()`        | Relative time string (e.g., `"Just now"`, `"5m ago"`, `"In 2d"`). |
| `date.ergoIsToday()`        | Returns `true` if the date is today (ignores time).               |
| `date.ergoIsYesterday()`    | Returns `true` if the date was yesterday.                         |
| `date.ergoIsSameDay(other)` | Returns `true` if both dates fall on the same calendar day.       |

---

### Frame Helpers

| Function                   | Description                                                                         |
| :------------------------- | :---------------------------------------------------------------------------------- |
| `ergoAfterFrame(callback)` | Runs a callback after the current UI frame is fully rendered. Safe for `initState`. |

## License

BSD 3-Clause. See the [LICENSE](LICENSE) file for details.
