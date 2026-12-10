import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // A fixed point in time for all tests: 2026-12-10 12:00:00
  final mockNow = DateTime(2026, 12, 10, 12, 0, 0);

  group('ergoTimeAgo', () {
    test('handles "Just now"', () {
      final date = mockNow.subtract(const Duration(seconds: 30));
      expect(date.ergoTimeAgo(relativeTo: mockNow), 'Just now');
    });

    test('handles minutes', () {
      final date = mockNow.subtract(const Duration(minutes: 5));
      expect(date.ergoTimeAgo(relativeTo: mockNow), '5m ago');
    });

    test('handles hours', () {
      final date = mockNow.subtract(const Duration(hours: 3));
      expect(date.ergoTimeAgo(relativeTo: mockNow), '3h ago');
    });

    test('handles days', () {
      final date = mockNow.subtract(const Duration(days: 2));
      expect(date.ergoTimeAgo(relativeTo: mockNow), '2d ago');
    });

    test('handles weeks', () {
      final date = mockNow.subtract(const Duration(days: 14));
      expect(date.ergoTimeAgo(relativeTo: mockNow), '2w ago');
    });

    test('handles months', () {
      final date = mockNow.subtract(const Duration(days: 60));
      expect(date.ergoTimeAgo(relativeTo: mockNow), '2mo ago');
    });

    test('handles years', () {
      final date = mockNow.subtract(const Duration(days: 400));
      expect(date.ergoTimeAgo(relativeTo: mockNow), '1y ago');
    });

    test('handles future dates', () {
      final date = mockNow.add(const Duration(minutes: 5));
      expect(date.ergoTimeAgo(relativeTo: mockNow), 'In 5m');

      final futureDays = mockNow.add(const Duration(days: 2));
      expect(futureDays.ergoTimeAgo(relativeTo: mockNow), 'In 2d');
    });
  });

  group('ergoIsToday', () {
    test('returns true for the same day, ignoring time', () {
      final morning = DateTime(2026, 12, 10, 8, 0, 0);
      final evening = DateTime(2026, 12, 10, 23, 59, 59);
      expect(morning.ergoIsToday(relativeTo: mockNow), isTrue);
      expect(evening.ergoIsToday(relativeTo: mockNow), isTrue);
    });

    test('returns false for yesterday and tomorrow', () {
      final yesterday = DateTime(2026, 12, 9, 23, 59, 59);
      final tomorrow = DateTime(2026, 12, 11, 0, 0, 1);
      expect(yesterday.ergoIsToday(relativeTo: mockNow), isFalse);
      expect(tomorrow.ergoIsToday(relativeTo: mockNow), isFalse);
    });
  });

  group('ergoIsYesterday', () {
    test('returns true for the previous day', () {
      final yesterday = DateTime(2026, 12, 9, 15, 0, 0);
      expect(yesterday.ergoIsYesterday(relativeTo: mockNow), isTrue);
    });

    test('returns false for today', () {
      expect(mockNow.ergoIsYesterday(relativeTo: mockNow), isFalse);
    });
  });

  group('ergoIsSameDay', () {
    test('returns true for same calendar day', () {
      final date1 = DateTime(2026, 12, 10, 1, 0, 0);
      final date2 = DateTime(2026, 12, 10, 22, 0, 0);
      expect(date1.ergoIsSameDay(date2), isTrue);
    });

    test('returns false for different calendar days', () {
      final date1 = DateTime(2026, 12, 10);
      final date2 = DateTime(2026, 12, 11);
      expect(date1.ergoIsSameDay(date2), isFalse);
    });
  });
}
