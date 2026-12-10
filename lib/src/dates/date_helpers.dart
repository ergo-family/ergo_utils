/// Extensions on [DateTime] for human-readable formatting and safe comparisons.
extension ErgoDateX on DateTime {
  /// Converts this timestamp into a relative, human-readable string.
  ///
  /// Automatically handles both past ("5m ago") and future ("In 5m") dates.
  /// No `intl` dependency required.
  ///
  /// You can pass a [relativeTo] date for testing purposes. Defaults to `DateTime.now()`.
  ///
  /// ```dart
  /// DateTime.now().subtract(Duration(minutes: 5)).ergoTimeAgo(); // "5m ago"
  /// DateTime.now().add(Duration(days: 2)).ergoTimeAgo(); // "In 2d"
  /// ```
  String ergoTimeAgo({DateTime? relativeTo}) {
    final now = relativeTo ?? DateTime.now();
    final difference = now.difference(this);
    final isFuture = difference.isNegative;
    final duration = difference.abs();

    String result;
    if (duration.inSeconds < 60) {
      result = 'Just now';
      // If it's basically "now", don't prepend "In"
      if (isFuture && duration.inSeconds > 0) return 'In a moment';
      if (!isFuture) return result;
    } else if (duration.inMinutes < 60) {
      result = '${duration.inMinutes}m';
    } else if (duration.inHours < 24) {
      result = '${duration.inHours}h';
    } else if (duration.inDays < 7) {
      result = '${duration.inDays}d';
    } else if (duration.inDays < 30) {
      result = '${(duration.inDays / 7).floor()}w';
    } else if (duration.inDays < 365) {
      result = '${(duration.inDays / 30).floor()}mo';
    } else {
      result = '${(duration.inDays / 365).floor()}y';
    }

    return isFuture ? 'In $result' : '$result ago';
  }

  /// Returns `true` if this date is on the same calendar day as [relativeTo] (defaults to today).
  ///
  /// Ignores hours, minutes, seconds, and timezones.
  bool ergoIsToday({DateTime? relativeTo}) {
    final now = relativeTo ?? DateTime.now();
    return ergoIsSameDay(now);
  }

  /// Returns `true` if this date is exactly one calendar day before [relativeTo].
  bool ergoIsYesterday({DateTime? relativeTo}) {
    final now = relativeTo ?? DateTime.now();
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    return ergoIsSameDay(yesterday);
  }

  /// Returns `true` if this date falls on the exact same calendar day as [other].
  bool ergoIsSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }
}
