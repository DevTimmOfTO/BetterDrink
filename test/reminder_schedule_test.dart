import 'package:betterdrink/models/reminder_schedule.dart';
import 'package:betterdrink/services/public_holidays.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('WeeklySchedule', () {
    final uniform = WeeklySchedule.uniform(8 * 60, 22 * 60);

    test('maps DateTime.weekday to its day', () {
      final schedule = uniform.withDay(
        DateTime.sunday,
        const DaySchedule(enabled: false, startMinutes: 480, endMinutes: 1320),
      );
      expect(schedule.forWeekday(DateTime.sunday).enabled, isFalse);
      expect(schedule.forWeekday(DateTime.monday).enabled, isTrue);
    });

    test('presets switch days and keep their windows', () {
      final workdays = uniform.applyPreset(SchedulePreset.workdays);
      expect([for (var d = 1; d <= 7; d++) workdays.forWeekday(d).enabled],
          [true, true, true, true, true, false, false]);
      expect(workdays.forWeekday(DateTime.saturday).startMinutes, 8 * 60);
      expect(workdays.matchingPreset, SchedulePreset.workdays);
      expect(uniform.matchingPreset, SchedulePreset.everyDay);
    });

    test('a custom pattern matches no preset', () {
      final custom = uniform.withDay(
        DateTime.wednesday,
        const DaySchedule(enabled: false, startMinutes: 480, endMinutes: 1320),
      );
      expect(custom.matchingPreset, isNull);
    });

    test('survives a JSON round trip', () {
      final schedule = uniform.applyPreset(SchedulePreset.weekend).withDay(
            DateTime.monday,
            const DaySchedule(enabled: true, startMinutes: 9 * 60, endMinutes: 17 * 60),
          );
      expect(WeeklySchedule.fromJson(schedule.toJson()), schedule);
    });

    test('rejects malformed JSON instead of loading a broken schedule', () {
      final json = uniform.toJson();
      expect(() => WeeklySchedule.fromJson(json.sublist(0, 6)), throwsArgumentError);
      json[0] = {'enabled': true, 'start': 600, 'end': 600};
      expect(() => WeeklySchedule.fromJson(json), throwsFormatException);
    });
  });

  group('DayOff', () {
    final vacation = DayOff(
      id: '1',
      start: DateTime(2026, 12, 21, 15, 30),
      end: DateTime(2027, 1, 3),
      kind: DayOffKind.vacation,
      behavior: DayOffBehavior.noReminders,
    );

    test('stores calendar days and covers both ends', () {
      expect(vacation.start, DateTime(2026, 12, 21));
      expect(vacation.covers(DateTime(2026, 12, 21, 0, 1)), isTrue);
      expect(vacation.covers(DateTime(2027, 1, 3, 23, 59)), isTrue);
      expect(vacation.covers(DateTime(2027, 1, 4)), isFalse);
      expect(vacation.covers(DateTime(2026, 12, 20)), isFalse);
    });

    test('counts days by date, across the new year', () {
      expect(vacation.lengthInDays, 14);
    });

    test('is past only once its last day is over', () {
      expect(vacation.isPast(DateTime(2027, 1, 3, 23)), isFalse);
      expect(vacation.isPast(DateTime(2027, 1, 4)), isTrue);
    });

    test('survives a JSON round trip', () {
      final copy = DayOff.fromJson(vacation.toJson());
      expect(copy.start, vacation.start);
      expect(copy.end, vacation.end);
      expect(copy.kind, vacation.kind);
      expect(copy.behavior, vacation.behavior);
    });

    test('must not end before it starts', () {
      expect(
        () => DayOff(
          id: '2',
          start: DateTime(2027, 1, 2),
          end: DateTime(2027, 1, 1),
          kind: DayOffKind.pause,
          behavior: DayOffBehavior.noReminders,
        ),
        throwsArgumentError,
      );
    });
  });

  group('HolidaySettings', () {
    test('survives a JSON round trip', () {
      const settings = HolidaySettings(
        enabled: true,
        country: HolidayCountry.germany,
        region: 'BY',
        behavior: DayOffBehavior.sundaySchedule,
      );
      final copy = HolidaySettings.fromJson(settings.toJson());
      expect(copy.enabled, isTrue);
      expect(copy.region, 'BY');
      expect(copy.behavior, DayOffBehavior.sundaySchedule);
    });

    test('drops a region the country does not have', () {
      final copy = HolidaySettings.fromJson({
        'enabled': true,
        'country': 'netherlands',
        'region': 'BY',
        'behavior': 'noReminders',
      });
      expect(copy.region, isNull);
    });
  });
}
