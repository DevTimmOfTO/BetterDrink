import 'package:betterdrink/services/reminder_scheduler.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const activeStart = 8 * 60; // 08:00
  const activeEnd = 22 * 60; // 22:00

  test('keeps the reminder when it lands inside the active window', () {
    final from = DateTime(2026, 1, 1, 10, 0);
    final next = computeNextReminder(
      from: from,
      intervalMinutes: 45,
      activeStartMinutes: activeStart,
      activeEndMinutes: activeEnd,
    );
    expect(next, DateTime(2026, 1, 1, 10, 45));
  });

  test('pushes a late-night reminder to the next active window start', () {
    // 21:30 + 60 minutes = 22:30, which is past the 22:00 cutoff.
    final from = DateTime(2026, 1, 1, 21, 30);
    final next = computeNextReminder(
      from: from,
      intervalMinutes: 60,
      activeStartMinutes: activeStart,
      activeEndMinutes: activeEnd,
    );
    expect(next, DateTime(2026, 1, 2, 8, 0));
  });

  test('pushes an early-morning reminder up to the active window start', () {
    // Simulates the app being opened at 3am after being closed overnight.
    final from = DateTime(2026, 1, 1, 3, 0);
    final next = computeNextReminder(
      from: from,
      intervalMinutes: 30,
      activeStartMinutes: activeStart,
      activeEndMinutes: activeEnd,
    );
    expect(next, DateTime(2026, 1, 1, 8, 0));
  });

  test('treats the active end boundary as exclusive', () {
    final from = DateTime(2026, 1, 1, 21, 0);
    final next = computeNextReminder(
      from: from,
      intervalMinutes: 60,
      activeStartMinutes: activeStart,
      activeEndMinutes: activeEnd,
    );
    expect(next, DateTime(2026, 1, 2, 8, 0));
  });

  test('computeReminderBatch chains occurrences and returns the requested count', () {
    final from = DateTime(2026, 1, 1, 10, 0);
    final batch = computeReminderBatch(
      from: from,
      intervalMinutes: 60,
      activeStartMinutes: activeStart,
      activeEndMinutes: activeEnd,
      count: 5,
    );
    expect(batch, [
      DateTime(2026, 1, 1, 11, 0),
      DateTime(2026, 1, 1, 12, 0),
      DateTime(2026, 1, 1, 13, 0),
      DateTime(2026, 1, 1, 14, 0),
      DateTime(2026, 1, 1, 15, 0),
    ]);
  });

  test('computeReminderBatch keeps chaining across the active-window gap', () {
    // Last occurrence before the cutoff is 21:00; the next one should
    // jump to the following day's window start rather than stopping.
    final from = DateTime(2026, 1, 1, 20, 0);
    final batch = computeReminderBatch(
      from: from,
      intervalMinutes: 60,
      activeStartMinutes: activeStart,
      activeEndMinutes: activeEnd,
      count: 3,
    );
    expect(batch, [
      DateTime(2026, 1, 1, 21, 0),
      DateTime(2026, 1, 2, 8, 0),
      DateTime(2026, 1, 2, 9, 0),
    ]);
  });

  group('per-day windows', () {
    // 2026-12-18 is a Friday, 2026-12-21 the following Monday.
    test('keeps a reminder inside the day\'s window', () {
      final next = nextAllowedReminder(
        from: DateTime(2026, 12, 18, 10, 0),
        intervalMinutes: 60,
        windowFor: _workdays,
      );
      expect(next, DateTime(2026, 12, 18, 11, 0));
    });

    test('skips the weekend: Friday evening rolls over to Monday', () {
      final next = nextAllowedReminder(
        from: DateTime(2026, 12, 18, 16, 30),
        intervalMinutes: 60,
        windowFor: _workdays,
      );
      expect(next, DateTime(2026, 12, 21, 9, 0));
    });

    test('moves an early reminder to the window start of the same day', () {
      final next = nextAllowedReminder(
        from: DateTime(2026, 12, 21, 6, 0),
        intervalMinutes: 30,
        windowFor: _workdays,
      );
      expect(next, DateTime(2026, 12, 21, 9, 0));
    });

    test('uses each day\'s own window', () {
      // Monday ends at 12:00, Tuesday starts at 14:00.
      DayWindow? windowFor(DateTime d) => switch (d.weekday) {
            DateTime.monday => const DayWindow(8 * 60, 12 * 60),
            DateTime.tuesday => const DayWindow(14 * 60, 18 * 60),
            _ => null,
          };
      final next = nextAllowedReminder(
        from: DateTime(2026, 12, 21, 11, 30),
        intervalMinutes: 60,
        windowFor: windowFor,
      );
      expect(next, DateTime(2026, 12, 22, 14, 0));
    });

    test('returns null when no day has reminders', () {
      final next = nextAllowedReminder(
        from: DateTime(2026, 12, 18, 10, 0),
        intervalMinutes: 60,
        windowFor: (_) => null,
      );
      expect(next, isNull);
    });

    test('finds the first reminder after a long break', () {
      // Off until 2027-01-04 (a Monday), e.g. a vacation.
      DayWindow? windowFor(DateTime d) =>
          d.isBefore(DateTime(2027, 1, 4)) ? null : _workdays(d);
      final next = nextAllowedReminder(
        from: DateTime(2026, 12, 18, 10, 0),
        intervalMinutes: 60,
        windowFor: windowFor,
      );
      expect(next, DateTime(2027, 1, 4, 9, 0));
    });

    test('a window starting at midnight takes the reminder at 00:00', () {
      final next = nextAllowedReminder(
        from: DateTime(2026, 12, 18, 23, 30),
        intervalMinutes: 60,
        windowFor: (_) => const DayWindow(0, 2 * 60),
      );
      expect(next, DateTime(2026, 12, 19, 0, 30));
    });

    test('batch stops early instead of failing when reminders run out', () {
      // Only Friday 2026-12-18 has reminders, 16:00-17:00.
      DayWindow? windowFor(DateTime d) => d.year == 2026 && d.month == 12 && d.day == 18
          ? const DayWindow(16 * 60, 17 * 60)
          : null;
      final batch = computeReminderBatchFor(
        from: DateTime(2026, 12, 18, 15, 0),
        intervalMinutes: 20,
        windowFor: windowFor,
        count: 24,
      );
      expect(batch, [
        DateTime(2026, 12, 18, 16, 0),
        DateTime(2026, 12, 18, 16, 20),
        DateTime(2026, 12, 18, 16, 40),
      ]);
    });

    test('batch is empty when nothing is allowed', () {
      final batch = computeReminderBatchFor(
        from: DateTime(2026, 12, 18, 10, 0),
        intervalMinutes: 60,
        windowFor: (_) => null,
        count: 24,
      );
      expect(batch, isEmpty);
    });
  });

  group('reminderBatchKeepingNext', () {
    test('starts with the stored time and chains the rest off it', () {
      // Friday 2026-12-18 16:30, workdays 09:00-17:00, every 60 min.
      final batch = reminderBatchKeepingNext(
        next: DateTime(2026, 12, 18, 16, 30),
        intervalMinutes: 60,
        windowFor: _workdays,
        count: 3,
      );
      expect(batch, [
        DateTime(2026, 12, 18, 16, 30),
        DateTime(2026, 12, 21, 9, 0), // weekend skipped
        DateTime(2026, 12, 21, 10, 0),
      ]);
    });

    test('keeps the stored time even when nothing follows it', () {
      final batch = reminderBatchKeepingNext(
        next: DateTime(2026, 12, 18, 10, 0),
        intervalMinutes: 60,
        windowFor: (_) => null,
        count: 24,
      );
      expect(batch, [DateTime(2026, 12, 18, 10, 0)]);
    });

    test('returns nothing for a count of zero', () {
      expect(
        reminderBatchKeepingNext(
          next: DateTime(2026, 12, 18, 10, 0),
          intervalMinutes: 60,
          windowFor: _workdays,
          count: 0,
        ),
        isEmpty,
      );
    });
  });
}

/// Weekday rules for the per-day tests: Mon-Fri 09:00-17:00, weekend off.
DayWindow? _workdays(DateTime date) =>
    date.weekday <= DateTime.friday ? const DayWindow(9 * 60, 17 * 60) : null;
