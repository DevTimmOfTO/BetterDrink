import 'package:betterdrink/models/reminder_schedule.dart';
import 'package:betterdrink/services/day_plan.dart';
import 'package:betterdrink/services/public_holidays.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Mon-Fri 09:00-17:00, Saturday off, Sunday 10:00-14:00.
  final schedule = WeeklySchedule([
    for (var weekday = 1; weekday <= 5; weekday++)
      const DaySchedule(enabled: true, startMinutes: 9 * 60, endMinutes: 17 * 60),
    const DaySchedule(enabled: false, startMinutes: 9 * 60, endMinutes: 17 * 60),
    const DaySchedule(enabled: true, startMinutes: 10 * 60, endMinutes: 14 * 60),
  ]);
  const holidaysOn = HolidaySettings(
    enabled: true,
    country: HolidayCountry.germany,
    region: 'BY',
    behavior: DayOffBehavior.noReminders,
  );

  DayPlan plan(
    DateTime date, {
    List<DayOff> daysOff = const [],
    HolidaySettings holidays = HolidaySettings.defaults,
  }) =>
      resolveDay(date, schedule: schedule, daysOff: daysOff, holidays: holidays);

  DayOff vacation(DateTime start, DateTime end,
          {DayOffBehavior behavior = DayOffBehavior.noReminders}) =>
      DayOff(id: 'v', start: start, end: end, kind: DayOffKind.vacation, behavior: behavior);

  test('an ordinary workday follows the weekly schedule', () {
    final p = plan(DateTime(2026, 12, 21)); // Monday
    expect(p.reason, DayPlanReason.scheduled);
    expect(p.window?.startMinutes, 9 * 60);
    expect(p.window?.endMinutes, 17 * 60);
  });

  test('a weekday switched off has no window', () {
    final p = plan(DateTime(2026, 12, 19)); // Saturday
    expect(p.reason, DayPlanReason.weekdayOff);
    expect(p.window, isNull);
  });

  test('holidays are ignored while disabled', () {
    final p = plan(DateTime(2027, 1, 6)); // Epiphany, a Wednesday
    expect(p.reason, DayPlanReason.scheduled);
  });

  test('an enabled holiday removes reminders', () {
    final p = plan(DateTime(2027, 1, 6), holidays: holidaysOn);
    expect(p.reason, DayPlanReason.holiday);
    expect(p.holiday?.localName, 'Heilige Drei Könige');
    expect(p.window, isNull);
  });

  test('a holiday "like a Sunday" uses Sunday\'s window', () {
    final p = plan(
      DateTime(2027, 1, 6),
      holidays: holidaysOn.copyWith(behavior: DayOffBehavior.sundaySchedule),
    );
    expect(p.window?.startMinutes, 10 * 60);
    expect(p.window?.endMinutes, 14 * 60);
  });

  test('a day off wins over a holiday and covers both ends of its range', () {
    final daysOff = [
      vacation(DateTime(2027, 1, 4), DateTime(2027, 1, 6),
          behavior: DayOffBehavior.sundaySchedule),
    ];
    for (final day in [4, 5, 6]) {
      final p = plan(DateTime(2027, 1, day, 15), daysOff: daysOff, holidays: holidaysOn);
      expect(p.reason, DayPlanReason.dayOff, reason: 'day $day');
      expect(p.window?.startMinutes, 10 * 60);
    }
    expect(plan(DateTime(2027, 1, 7), daysOff: daysOff).reason, DayPlanReason.scheduled);
  });

  test('windowResolver feeds the same result to the scheduler', () {
    final windowFor = windowResolver(
      schedule: schedule,
      daysOff: const [],
      holidays: holidaysOn,
    );
    expect(windowFor(DateTime(2027, 1, 6)), isNull);
    expect(windowFor(DateTime(2027, 1, 7))?.startMinutes, 9 * 60);
  });
}
