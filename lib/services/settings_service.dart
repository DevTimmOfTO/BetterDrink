import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/reminder_schedule.dart';
import '../models/reminder_settings.dart';
import 'json_list.dart';

/// Persists [ReminderSettings] to on-device storage via shared_preferences.
class SettingsService {
  SettingsService._();
  static final SettingsService instance = SettingsService._();

  static const _keyInterval = 'settings_interval_minutes';
  static const _keyMessage = 'settings_message';
  static const _keyDailyGoalMl = 'settings_daily_goal_ml';
  static const _keyShowOnLockScreen = 'settings_show_on_lock_screen';
  static const _keySchedule = 'reminder_schedule';
  static const _keyDaysOff = 'reminder_days_off';
  static const _keyHolidays = 'reminder_holidays';

  /// The single active-hours window used before the weekly schedule. Only
  /// read now, to carry it over into [_keySchedule]; left in place so a
  /// downgrade still finds it.
  static const _keyLegacyActiveStart = 'settings_active_start_minutes';
  static const _keyLegacyActiveEnd = 'settings_active_end_minutes';

  /// Loads the settings, carrying a pre-schedule install's single window
  /// over to every weekday and dropping days off that are already over.
  /// [now] is only there for tests.
  Future<ReminderSettings> load({DateTime? now}) async {
    final prefs = await SharedPreferences.getInstance();
    final today = now ?? DateTime.now();
    final defaults = ReminderSettings.defaults;
    return ReminderSettings(
      intervalMinutes: prefs.getInt(_keyInterval) ?? defaults.intervalMinutes,
      schedule: _readSchedule(prefs),
      daysOff: decodeJsonList(prefs.getStringList(_keyDaysOff) ?? const [], DayOff.fromJson)
          .where((d) => !d.isPast(today))
          .toList(),
      holidays: _readHolidays(prefs),
      message: prefs.getString(_keyMessage),
      dailyGoalMl: prefs.getInt(_keyDailyGoalMl) ?? defaults.dailyGoalMl,
      showOnLockScreen:
          prefs.getBool(_keyShowOnLockScreen) ?? defaults.showOnLockScreen,
    );
  }

  Future<void> save(ReminderSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyInterval, settings.intervalMinutes);
    await prefs.setString(_keySchedule, jsonEncode(settings.schedule.toJson()));
    await prefs.setStringList(
      _keyDaysOff,
      [for (final d in settings.daysOff) jsonEncode(d.toJson())],
    );
    await prefs.setString(_keyHolidays, jsonEncode(settings.holidays.toJson()));
    final message = settings.message;
    if (message == null) {
      await prefs.remove(_keyMessage);
    } else {
      await prefs.setString(_keyMessage, message);
    }
    await prefs.setInt(_keyDailyGoalMl, settings.dailyGoalMl);
    await prefs.setBool(_keyShowOnLockScreen, settings.showOnLockScreen);
  }

  /// The stored weekly schedule, or every day on with the legacy window
  /// (or the default one) when none is stored or it's corrupt.
  WeeklySchedule _readSchedule(SharedPreferences prefs) {
    final raw = prefs.getString(_keySchedule);
    if (raw != null) {
      try {
        return WeeklySchedule.fromJson(jsonDecode(raw) as List<dynamic>);
      } catch (_) {
        // Corrupt: fall through to the carried-over window.
      }
    }
    final start = prefs.getInt(_keyLegacyActiveStart) ??
        ReminderSettings.defaultStartMinutes;
    final end =
        prefs.getInt(_keyLegacyActiveEnd) ?? ReminderSettings.defaultEndMinutes;
    return start < end
        ? WeeklySchedule.uniform(start, end)
        : WeeklySchedule.uniform(
            ReminderSettings.defaultStartMinutes,
            ReminderSettings.defaultEndMinutes,
          );
  }

  HolidaySettings _readHolidays(SharedPreferences prefs) {
    final raw = prefs.getString(_keyHolidays);
    if (raw == null) return HolidaySettings.defaults;
    try {
      return HolidaySettings.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return HolidaySettings.defaults;
    }
  }
}
