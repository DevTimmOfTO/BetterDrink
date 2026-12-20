import 'dart:convert';

import 'package:betterdrink/models/reminder_schedule.dart';
import 'package:betterdrink/models/reminder_settings.dart';
import 'package:betterdrink/services/settings_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('carries a pre-schedule active-hours window over to every day', () async {
    SharedPreferences.setMockInitialValues({
      'flutter.settings_active_start_minutes': 7 * 60,
      'flutter.settings_active_end_minutes': 21 * 60,
    });
    final settings = await SettingsService.instance.load();
    expect(settings.schedule, WeeklySchedule.uniform(7 * 60, 21 * 60));
    expect(settings.daysOff, isEmpty);
    expect(settings.holidays.enabled, isFalse);
  });

  test('uses the default window on a fresh install', () async {
    SharedPreferences.setMockInitialValues({});
    final settings = await SettingsService.instance.load();
    expect(
      settings.schedule,
      WeeklySchedule.uniform(
        ReminderSettings.defaultStartMinutes,
        ReminderSettings.defaultEndMinutes,
      ),
    );
  });

  test('a corrupt schedule falls back to the carried-over window', () async {
    SharedPreferences.setMockInitialValues({
      'flutter.reminder_schedule': '[{"broken": true}]',
      'flutter.settings_active_start_minutes': 9 * 60,
      'flutter.settings_active_end_minutes': 18 * 60,
    });
    final settings = await SettingsService.instance.load();
    expect(settings.schedule, WeeklySchedule.uniform(9 * 60, 18 * 60));
  });

  test('saves and loads schedule, days off and holidays; drops past days off', () async {
    SharedPreferences.setMockInitialValues({});
    DayOff dayOff(String id, DateTime start, DateTime end) => DayOff(
          id: id,
          start: start,
          end: end,
          kind: DayOffKind.vacation,
          behavior: DayOffBehavior.noReminders,
        );
    final saved = ReminderSettings(
      intervalMinutes: 45,
      schedule: WeeklySchedule.uniform(9 * 60, 17 * 60)
          .applyPreset(SchedulePreset.workdays),
      daysOff: [
        dayOff('past', DateTime(2026, 12, 1), DateTime(2026, 12, 5)),
        dayOff('current', DateTime(2026, 12, 18), DateTime(2026, 12, 22)),
      ],
      holidays: HolidaySettings.defaults.copyWith(enabled: true, region: 'BY'),
      dailyGoalMl: 2500,
    );
    await SettingsService.instance.save(saved);

    final loaded = await SettingsService.instance.load(now: DateTime(2026, 12, 20));
    expect(loaded.intervalMinutes, 45);
    expect(loaded.schedule, saved.schedule);
    expect(loaded.daysOff.map((d) => d.id), ['current']);
    expect(loaded.holidays.enabled, isTrue);
    expect(loaded.holidays.region, 'BY');

    final prefs = await SharedPreferences.getInstance();
    expect(jsonDecode(prefs.getString('reminder_schedule')!), isA<List<dynamic>>());
  });
}
