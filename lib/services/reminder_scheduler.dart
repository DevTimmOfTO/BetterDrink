/// Pure reminder-time math. Nothing here reads storage or the clock: the
/// caller passes the current time and a [WindowForDay] that says when
/// reminders are allowed on a given date (see `day_plan.dart`, which builds
/// one from the weekly schedule, days off and public holidays).
library;

/// The `[startMinutes, endMinutes)` window (minutes since midnight) in
/// which reminders may fire on one day. Must stay on that day:
/// `startMinutes < endMinutes`.
class DayWindow {
  const DayWindow(this.startMinutes, this.endMinutes);

  final int startMinutes;
  final int endMinutes;
}

/// Returns the reminder window for the calendar day of [date], or null when
/// no reminders should fire that day.
typedef WindowForDay = DayWindow? Function(DateTime date);

/// How far ahead [nextAllowedReminder] looks for a day with reminders. A
/// year covers any vacation; past that, nothing is scheduled at all.
const int maxDaysAhead = 366;

/// Adds [intervalMinutes] to [from], then moves the result to the next
/// moment reminders are allowed: unchanged if it's inside its day's window,
/// the window's start if it's before it, otherwise the start of the next
/// day that has a window. Returns null when no day within [maxDaysAhead]
/// has one (e.g. every weekday is switched off).
DateTime? nextAllowedReminder({
  required DateTime from,
  required int intervalMinutes,
  required WindowForDay windowFor,
}) {
  var candidate = from.add(Duration(minutes: intervalMinutes));
  for (var i = 0; i <= maxDaysAhead; i++) {
    final window = windowFor(candidate);
    if (window != null) {
      final minutes = candidate.hour * 60 + candidate.minute;
      if (minutes < window.startMinutes) {
        return _atMinutesOfDay(candidate, window.startMinutes);
      }
      if (minutes < window.endMinutes) return candidate;
    }
    // Midnight of the next calendar day. Built from the date rather than
    // by adding 24 hours, so a daylight-saving switch can't skip or repeat
    // a day.
    candidate = DateTime(candidate.year, candidate.month, candidate.day + 1);
  }
  return null;
}

/// Computes up to [count] reminder times, each chained off the previous one
/// via [nextAllowedReminder]. Scheduling all of them with the OS up front
/// (rather than just the next one) means the reminder series keeps firing
/// on its own even if a given notification is missed or dismissed without
/// the app being reopened -- see GitHub issue #8. Shorter than [count]
/// (possibly empty) when the schedule runs out of allowed days.
List<DateTime> computeReminderBatchFor({
  required DateTime from,
  required int intervalMinutes,
  required WindowForDay windowFor,
  required int count,
}) {
  final times = <DateTime>[];
  var current = from;
  for (var i = 0; i < count; i++) {
    final next = nextAllowedReminder(
      from: current,
      intervalMinutes: intervalMinutes,
      windowFor: windowFor,
    );
    if (next == null) break;
    times.add(next);
    current = next;
  }
  return times;
}

/// The batch to re-register on app start when a reminder is already
/// stored for [next]: [next] itself, then up to `count - 1` more chained
/// off it, so the countdown the user sees doesn't move.
///
/// Re-registering is needed because Android can drop the app's alarms
/// while the plugin's own saved list (and the stored next time) survive:
/// after a backup is restored to a new phone, and when Android 12+
/// hibernates an unused app. The saved list can't tell the two cases
/// apart from "all fine", so the app simply registers the batch again.
List<DateTime> reminderBatchKeepingNext({
  required DateTime next,
  required int intervalMinutes,
  required WindowForDay windowFor,
  required int count,
}) {
  if (count <= 0) return const [];
  return [
    next,
    ...computeReminderBatchFor(
      from: next,
      intervalMinutes: intervalMinutes,
      windowFor: windowFor,
      count: count - 1,
    ),
  ];
}

/// [nextAllowedReminder] with the same `[activeStartMinutes,
/// activeEndMinutes)` window on every day -- the app's behaviour before the
/// weekly schedule existed. Assumes `activeStartMinutes < activeEndMinutes`.
DateTime computeNextReminder({
  required DateTime from,
  required int intervalMinutes,
  required int activeStartMinutes,
  required int activeEndMinutes,
}) {
  return nextAllowedReminder(
    from: from,
    intervalMinutes: intervalMinutes,
    windowFor: (_) => DayWindow(activeStartMinutes, activeEndMinutes),
  )!;
}

/// [computeReminderBatchFor] with the same window on every day.
List<DateTime> computeReminderBatch({
  required DateTime from,
  required int intervalMinutes,
  required int activeStartMinutes,
  required int activeEndMinutes,
  required int count,
}) {
  return computeReminderBatchFor(
    from: from,
    intervalMinutes: intervalMinutes,
    windowFor: (_) => DayWindow(activeStartMinutes, activeEndMinutes),
    count: count,
  );
}

DateTime _atMinutesOfDay(DateTime day, int minutesOfDay) {
  return DateTime(
    day.year,
    day.month,
    day.day,
    minutesOfDay ~/ 60,
    minutesOfDay % 60,
  );
}
