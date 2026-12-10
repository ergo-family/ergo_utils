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
