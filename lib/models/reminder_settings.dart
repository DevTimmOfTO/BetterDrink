import 'reminder_schedule.dart';

/// User-configurable hydration reminder settings, persisted via
/// [SettingsService].
class ReminderSettings {
  ReminderSettings({
    required this.intervalMinutes,
    required this.schedule,
    this.daysOff = const [],
    this.holidays = HolidaySettings.defaults,
    this.message,
    required this.dailyGoalMl,
    this.showOnLockScreen = true,
  });

  /// Default window for every day: 08:00-22:00.
  static const int defaultStartMinutes = 8 * 60;
  static const int defaultEndMinutes = 22 * 60;

  /// The placeholder `SettingsNotifier` returns before storage has loaded.
  /// A single instance, so callers can tell it apart from loaded settings
  /// with `identical`.
  static final ReminderSettings defaults = ReminderSettings(
    intervalMinutes: 60,
    schedule: WeeklySchedule.uniform(defaultStartMinutes, defaultEndMinutes),
    dailyGoalMl: 2000,
  );

  /// Sane bounds for a daily hydration goal, in millilitres — below
  /// [minDailyGoalMl] or above [maxDailyGoalMl] isn't a realistic target
  /// and is most likely a typo or leftover test value.
  static const int minDailyGoalMl = 500;
  static const int maxDailyGoalMl = 10000;

  /// How often a reminder should fire, in minutes.
  final int intervalMinutes;

  /// Per weekday: whether reminders come, and in which window.
  final WeeklySchedule schedule;

  /// Vacations, pauses and single days off, which override [schedule].
  /// Past ones are dropped when settings load.
  final List<DayOff> daysOff;

  /// Whether and how public holidays override [schedule].
  final HolidaySettings holidays;

  /// Custom body text for the reminder notification. Null means the user
  /// hasn't set one, so the localized default is used instead.
  final String? message;

  /// Daily hydration goal, in millilitres, used to track goal-hit
  /// achievements.
  final int dailyGoalMl;

  /// Whether reminders appear on a secure lock screen. When false, the
  /// reminder (message and "Drank it" action) only shows once the phone is
  /// unlocked -- see `NotificationService`.
  final bool showOnLockScreen;

  ReminderSettings copyWith({
    int? intervalMinutes,
    WeeklySchedule? schedule,
    List<DayOff>? daysOff,
    HolidaySettings? holidays,
    String? message,
    int? dailyGoalMl,
    bool? showOnLockScreen,
  }) {
    return ReminderSettings(
      intervalMinutes: intervalMinutes ?? this.intervalMinutes,
      schedule: schedule ?? this.schedule,
      daysOff: daysOff ?? this.daysOff,
      holidays: holidays ?? this.holidays,
      message: message ?? this.message,
      dailyGoalMl: dailyGoalMl ?? this.dailyGoalMl,
      showOnLockScreen: showOnLockScreen ?? this.showOnLockScreen,
    );
  }
}
