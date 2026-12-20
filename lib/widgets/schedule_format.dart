import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../l10n/gen/app_localizations.dart';
import '../models/reminder_schedule.dart';
import '../services/public_holidays.dart';

/// Small formatting helpers shared by the schedule, days-off and holiday
/// widgets and the home screen. Dates and weekday names come from `intl`
/// in the app's locale, so they need no translations of their own.

/// `HH:mm` for minutes since midnight.
String formatMinutesOfDay(int minutes) {
  final hour = (minutes ~/ 60).toString().padLeft(2, '0');
  final minute = (minutes % 60).toString().padLeft(2, '0');
  return '$hour:$minute';
}

/// Any date in a week, to look weekday names up by [DateTime.weekday]:
/// 2024-01-01 was a Monday.
DateTime _dateForWeekday(int weekday) => DateTime(2024, 1, weekday);

/// Short weekday name, e.g. "Mon" / "Mo.".
String weekdayShort(BuildContext context, int weekday) =>
    DateFormat.E(_localeName(context)).format(_dateForWeekday(weekday));

/// Full weekday name, e.g. "Monday" / "Montag".
String weekdayLong(BuildContext context, int weekday) =>
    DateFormat.EEEE(_localeName(context)).format(_dateForWeekday(weekday));

/// One-letter weekday, e.g. "M" for the "Also apply to" chips.
String weekdayNarrow(BuildContext context, int weekday) =>
    DateFormat.EEEEE(_localeName(context)).format(_dateForWeekday(weekday));

/// Short date with weekday, e.g. "Mon, Dec 21" / "Mo., 21. Dez.".
String formatShortDate(BuildContext context, DateTime date) =>
    DateFormat.MMMEd(_localeName(context)).format(date);

/// Label for a reminder that isn't today: weekday and time within the
/// coming week ("Mon 09:00"), date and time further out ("Dec 28 09:00"),
/// where a weekday alone would be ambiguous.
String formatUpcomingReminder(BuildContext context, DateTime at, {DateTime? now}) {
  final today = now ?? DateTime.now();
  final daysAway = DateTime(at.year, at.month, at.day)
      .difference(DateTime(today.year, today.month, today.day))
      .inDays;
  final day = daysAway < 7
      ? weekdayShort(context, at.weekday)
      : DateFormat.MMMd(_localeName(context)).format(at);
  return '$day ${formatMinutesOfDay(at.hour * 60 + at.minute)}';
}

/// Weekdays in display order, starting on the locale's first day of the
/// week (Monday in most of Europe, Sunday in the US).
List<int> weekdaysInLocaleOrder(BuildContext context) {
  // 0 = Sunday … 6 = Saturday.
  final first = MaterialLocalizations.of(context).firstDayOfWeekIndex;
  return [for (var i = 0; i < 7; i++) ((first + i - 1) % 7) + 1];
}

/// How many reminders a day with [day]'s window gets at [intervalMinutes]:
/// the first at the window's start, then one per interval before its end.
int remindersPerDay(DaySchedule day, int intervalMinutes) {
  if (!day.enabled || intervalMinutes <= 0) return 0;
  final length = day.endMinutes - day.startMinutes;
  return (length + intervalMinutes - 1) ~/ intervalMinutes;
}

String countryName(AppLocalizations loc, HolidayCountry country) =>
    switch (country) {
      HolidayCountry.germany => loc.countryGermany,
      HolidayCountry.france => loc.countryFrance,
      HolidayCountry.netherlands => loc.countryNetherlands,
    };

String behaviorLabel(AppLocalizations loc, DayOffBehavior behavior) =>
    switch (behavior) {
      DayOffBehavior.noReminders => loc.behaviorNoReminders,
      DayOffBehavior.sundaySchedule => loc.behaviorSundaySchedule,
    };

String _localeName(BuildContext context) =>
    Localizations.maybeLocaleOf(context)?.toLanguageTag() ?? 'en';

/// A tappable read-only field showing a time of day, used for From/Until.
class TimeField extends StatelessWidget {
  const TimeField({
    super.key,
    required this.label,
    required this.minutes,
    required this.onTap,
  });

  final String label;
  final int minutes;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: InputDecorator(
        decoration: InputDecoration(labelText: label),
        child: Text(
          formatMinutesOfDay(minutes),
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}

/// The same, for a calendar date.
class DateField extends StatelessWidget {
  const DateField({
    super.key,
    required this.label,
    required this.date,
    required this.onTap,
  });

  final String label;
  final DateTime date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: const Icon(Icons.calendar_today_rounded, size: 18),
        ),
        child: Text(
          formatShortDate(context, date),
          style: Theme.of(context).textTheme.titleMedium,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}

/// A thin 0-24 h bar with the reminder window highlighted.
class DayWindowBar extends StatelessWidget {
  const DayWindowBar({super.key, required this.day, this.height = 6});

  final DaySchedule day;
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final perMinute = width / (24 * 60);
        return SizedBox(
          height: height,
          width: width,
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(height / 2),
                ),
              ),
              if (day.enabled)
                Positioned(
                  left: day.startMinutes * perMinute,
                  width: (day.endMinutes - day.startMinutes) * perMinute,
                  top: 0,
                  bottom: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      color: colors.primary,
                      borderRadius: BorderRadius.circular(height / 2),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
