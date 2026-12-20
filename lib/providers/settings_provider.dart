import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/reminder_schedule.dart';
import '../models/reminder_settings.dart';
import '../services/notification_service.dart';
import '../services/settings_service.dart';
import 'hydration_provider.dart';

/// Holds the current [ReminderSettings], keeping persistence and the
/// notification schedule in sync whenever they change.
class SettingsNotifier extends Notifier<ReminderSettings> {
  @override
  ReminderSettings build() {
    _load();
    return ReminderSettings.defaults;
  }

  Future<void> _load() async {
    state = await SettingsService.instance.load();
  }

  /// Re-runs [_load], e.g. after the app comes back to the foreground on a
  /// new day, so days off that ended are dropped.
  Future<void> reload() => _load();

  /// Persists [settings], reschedules the reminders so the change takes
  /// effect right away, and refreshes the home screen's countdown, which
  /// otherwise keeps showing the old next-reminder time.
  Future<void> update(ReminderSettings settings) async {
    state = settings;
    await SettingsService.instance.save(settings);
    await NotificationService.instance.rescheduleFromNow();
    await ref.read(hydrationProvider.notifier).reload();
  }

  /// Adds [dayOff] and applies it immediately. Days off and holidays apply
  /// on their own rather than through the Settings form's Save button,
  /// since they're actions ("pause now"), not form fields.
  Future<void> addDayOff(DayOff dayOff) {
    final updated = [...state.daysOff, dayOff]
      ..sort((a, b) => a.start.compareTo(b.start));
    return update(state.copyWith(daysOff: updated));
  }

  Future<void> removeDayOff(String id) {
    return update(state.copyWith(
      daysOff: state.daysOff.where((d) => d.id != id).toList(),
    ));
  }

  Future<void> updateHolidays(HolidaySettings holidays) {
    return update(state.copyWith(holidays: holidays));
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, ReminderSettings>(
  SettingsNotifier.new,
);
