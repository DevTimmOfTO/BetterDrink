import '../models/reminder_schedule.dart';
import 'public_holidays.dart';
import 'reminder_scheduler.dart';

/// Why a day has the reminder window it has.
enum DayPlanReason {
  /// The weekly schedule has this weekday on.
  scheduled,

  /// The weekly schedule has this weekday off.
  weekdayOff,

  /// A [DayOff] covers this day.
  dayOff,

  /// It's a public holiday and holidays are enabled.
  holiday,
}

/// The resolved reminder rule for one calendar day.
class DayPlan {
  const DayPlan({
    required this.window,
    required this.reason,
    this.dayOff,
    this.holiday,
  });

  /// Null when no reminders fire that day.
  final DayWindow? window;
  final DayPlanReason reason;

  /// Set when [reason] is [DayPlanReason.dayOff].
  final DayOff? dayOff;

  /// Set when [reason] is [DayPlanReason.holiday].
  final PublicHoliday? holiday;
}

/// Decides the reminder rule for [date]. Order: a day off first, then a
/// public holiday (if enabled), then the weekly schedule. A day off or
/// holiday either removes reminders or swaps in Sunday's rule (see
/// [DayOffBehavior]).
DayPlan resolveDay(
  DateTime date, {
  required WeeklySchedule schedule,
  required List<DayOff> daysOff,
  required HolidaySettings holidays,
}) {
  DayWindow? windowOf(DaySchedule day) =>
      day.enabled ? DayWindow(day.startMinutes, day.endMinutes) : null;

  DayWindow? windowFor(DayOffBehavior behavior) => switch (behavior) {
        DayOffBehavior.noReminders => null,
        DayOffBehavior.sundaySchedule =>
          windowOf(schedule.forWeekday(DateTime.sunday)),
      };

  for (final dayOff in daysOff) {
    if (dayOff.covers(date)) {
      return DayPlan(
        window: windowFor(dayOff.behavior),
        reason: DayPlanReason.dayOff,
        dayOff: dayOff,
      );
    }
  }

  if (holidays.enabled) {
    final holiday = holidayOn(date, holidays.country, region: holidays.region);
    if (holiday != null) {
      return DayPlan(
        window: windowFor(holidays.behavior),
        reason: DayPlanReason.holiday,
        holiday: holiday,
      );
    }
  }

  final day = schedule.forWeekday(date.weekday);
  return DayPlan(
    window: windowOf(day),
    reason: day.enabled ? DayPlanReason.scheduled : DayPlanReason.weekdayOff,
  );
}

/// [resolveDay] as a [WindowForDay] for the scheduler.
WindowForDay windowResolver({
  required WeeklySchedule schedule,
  required List<DayOff> daysOff,
  required HolidaySettings holidays,
}) {
  return (date) => resolveDay(
        date,
        schedule: schedule,
        daysOff: daysOff,
        holidays: holidays,
      ).window;
}
