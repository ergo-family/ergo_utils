## 1.2.0

- Added `ergoFormatCompact()` for compact number formatting (`12500` → `"12.5K"`, `1500000` → `"1.5M"`).
- Added `ergoFormatBytes()` for byte-size formatting (`1536` → `"1.5 KB"`). Supports both binary (1024) and decimal (1000) units.
- Added `ergoToSha256()` for pure-Dart SHA-256 hashing (zero dependencies).
- Added `ergoIsValidIp` for IPv4 and IPv6 address validation.
- Fixed a bug in IPv4 validation where leading or trailing whitespace was incorrectly accepted (`" 192.168.1.1"` returned `true`).
- Updated `ergoTryUri` test to correctly assert percent-encoded paths (implementation behavior is unchanged).

## 1.1.0

- Added Async helpers: `ergoRetry` and `Future.ergoTimeoutOrNull`.
- Added Collections helpers: `ergoFirstWhereOrNull`, `ergoGroupBy`, `ergoGetOrNull`, and `ergoGetOrDefault`.
- Added Date helpers: `ergoTimeAgo`, `ergoIsToday`, `ergoIsYesterday`, `ergoIsSameDay`.
- Added Widget helpers: `ergoAfterFrame`.
- Fixed pub.dev URL validation by making the GitHub repository public.

## 1.0.0

- Initial release of `ergo_utils`.
- Added `context.ergo` accessor for native `BuildContext` helpers (media query, text direction, focus).
- Added native, UI-kit agnostic UI effects: `snackBar`, `snackError`, `dialog`, `confirm`, and `sheet`.
- Added complete string utilities:
  - Casing: `ergoTitleCase`, `ergoCamelCase`, `ergoPascalCase`, `ergoSnakeCase`, `ergoKebabCase`, `ergoConstantCase`, `ergoSentenceCase`.
  - Validation: `ergoIsEmail`, `ergoIsUrl`, `ergoIsPhone`, `ergoIsNumeric`, `ergoIsAlphanumeric`, `ergoIsHexColor`, `ergoIsUuid`, `ergoIsIsbn`, `ergoIsCreditCard`, `ergoHasOnlyWhitespace`.
  - Formatting: `ergoTruncate`, `ergoTruncateMiddle`, `ergoMask`, `ergoInitials`, `ergoPluralize`, `ergoOrdinal`, `ergoPadLeft`.
  - Conversion: `ergoTryInt`, `ergoTryDouble`, `ergoTryBool`, `ergoTryDateTime`, `ergoTryColor`, `ergoTryUri`, `ergoWords`, `ergoDigitsOnly`, `ergoRemoveWhitespace`, `ergoCollapseWhitespace`.
  - Comparison: `ergoEqualsIgnoreCase`, `ergoContainsIgnoreCase`, `ergoStartsWithIgnoreCase`, `ergoEndsWithIgnoreCase`, `ergoLevenshtein`, `ergoSimilarity`, `ergoDiff`.
  - Encoding: `ergoBase64Encode`, `ergoBase64Decode`, `ergoEscapeHtml`, `ergoUnescapeHtml`, `ergoEscapeRegExp`, `ergoEscapeUri`.
  - Null-safety: `isBlankErgo`, `isNotBlankErgo`, `ergoIsNullOrEmpty`, `ergoIsNotNullOrEmpty`, `orIfBlankErgo`, `orIfNullErgo`, `orEmpty`, `orDash`, `ergoTrimmedOrNull`.
- Added numeric helpers: `ergoClamp`, `ergoIsBetween`, `ergoRoundTo`, `ergoToCommaString`, `ergoToPercent`.
- Added nullable value helpers: `letErgo`, `orElse`, `orNull`, `isNotNull`, `alsoErgo`.
- Added time helpers: `ergoDebounce`, `ergoThrottle` with cancellable `ErgoTimer`.
- Added unscaled spacing helpers: `vGapErgo`, `hGapErgo`.
- Zero runtime dependencies. Strictly imports `flutter/widgets` (no Material or Cupertino).
