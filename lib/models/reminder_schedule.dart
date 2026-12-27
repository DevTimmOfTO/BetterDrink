import '../services/date_key.dart';
import '../services/public_holidays.dart';

/// One weekday's reminder rule: whether reminders come at all, and the
/// `[startMinutes, endMinutes)` window (minutes since midnight) they're
/// allowed in. Like the old single active-hours window, it must stay on
/// one day: `startMinutes < endMinutes`.
class DaySchedule {
  const DaySchedule({
    required this.enabled,
    required this.startMinutes,
    required this.endMinutes,
  });

  final bool enabled;
  final int startMinutes;
  final int endMinutes;

  DaySchedule copyWith({bool? enabled, int? startMinutes, int? endMinutes}) {
    return DaySchedule(
      enabled: enabled ?? this.enabled,
      startMinutes: startMinutes ?? this.startMinutes,
      endMinutes: endMinutes ?? this.endMinutes,
    );
  }

  Map<String, dynamic> toJson() => {
        'enabled': enabled,
        'start': startMinutes,
        'end': endMinutes,
      };

  /// Throws on anything malformed, including a window that isn't a valid
  /// same-day range, so callers can fall back to a default.
  factory DaySchedule.fromJson(Map<String, dynamic> json) {
    final start = json['start'] as int;
    final end = json['end'] as int;
    if (start < 0 || end > 24 * 60 || start >= end) {
      throw const FormatException('Invalid day window');
    }
    return DaySchedule(
      enabled: json['enabled'] as bool,
      startMinutes: start,
      endMinutes: end,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is DaySchedule &&
      other.enabled == enabled &&
      other.startMinutes == startMinutes &&
      other.endMinutes == endMinutes;

  @override
  int get hashCode => Object.hash(enabled, startMinutes, endMinutes);
}

/// Which preset a [WeeklySchedule] matches, if any; drives the preset chips
/// in Settings.
enum SchedulePreset { everyDay, workdays, weekend }

/// The reminder rule for each day of the week. [days] always has 7 entries,
/// Monday first, so a [DateTime.weekday] (1 = Monday … 7 = Sunday) maps to
/// `days[weekday - 1]`.
class WeeklySchedule {
  WeeklySchedule(List<DaySchedule> days) : days = List.unmodifiable(days) {
    if (days.length != 7) {
      throw ArgumentError.value(days.length, 'days', 'must have 7 entries');
    }
  }

  /// Every day on, with the same window. Also how a pre-schedule install's
  /// single active-hours window is carried over.
  factory WeeklySchedule.uniform(int startMinutes, int endMinutes) {
    return WeeklySchedule(List.filled(
      7,
      DaySchedule(enabled: true, startMinutes: startMinutes, endMinutes: endMinutes),
    ));
  }

  final List<DaySchedule> days;

  DaySchedule forWeekday(int weekday) => days[weekday - 1];

  WeeklySchedule withDay(int weekday, DaySchedule day) {
    final updated = [...days];
    updated[weekday - 1] = day;
    return WeeklySchedule(updated);
  }

  /// Turns days on or off to match [preset], keeping each day's window.
  WeeklySchedule applyPreset(SchedulePreset preset) {
    return WeeklySchedule([
      for (var weekday = 1; weekday <= 7; weekday++)
        days[weekday - 1].copyWith(enabled: _presetEnables(preset, weekday)),
    ]);
  }

  /// The preset whose on/off pattern matches this schedule, or null for a
  /// custom pattern. Windows don't matter here, only which days are on.
  SchedulePreset? get matchingPreset {
    for (final preset in SchedulePreset.values) {
      final matches = [
        for (var weekday = 1; weekday <= 7; weekday++)
          days[weekday - 1].enabled == _presetEnables(preset, weekday),
      ].every((m) => m);
      if (matches) return preset;
    }
    return null;
  }

  static bool _presetEnables(SchedulePreset preset, int weekday) {
    final isWeekend = weekday >= DateTime.saturday;
    return switch (preset) {
      SchedulePreset.everyDay => true,
      SchedulePreset.workdays => !isWeekend,
      SchedulePreset.weekend => isWeekend,
    };
  }

  List<Map<String, dynamic>> toJson() => [for (final d in days) d.toJson()];

  /// Throws on anything malformed; [SettingsService] falls back to the
  /// carried-over single window then.
  factory WeeklySchedule.fromJson(List<dynamic> json) {
    return WeeklySchedule([
      for (final d in json) DaySchedule.fromJson(d as Map<String, dynamic>),
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (other is! WeeklySchedule) return false;
    for (var i = 0; i < 7; i++) {
      if (days[i] != other.days[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hashAll(days);
}

/// What happens on a day off or a public holiday.
enum DayOffBehavior {
  /// No reminders that day.
  noReminders,

  /// Reminders follow Sunday's rule from the weekly schedule, the way shops
  /// and public transport treat holidays "like a Sunday".
  sundaySchedule,
}

/// How a [DayOff] was created, which decides its label in the UI.
enum DayOffKind {
  /// "Just today" or "until a date": always means no reminders.
  pause,

  /// A vacation range, or a single day off when [DayOff.start] equals
  /// [DayOff.end].
  vacation,
}

/// A date range taken out of the weekly schedule. [start] and [end] are
/// calendar days (time of day ignored), both inclusive.
class DayOff {
  DayOff({
    required this.id,
    required DateTime start,
    required DateTime end,
    required this.kind,
    required this.behavior,
  })  : start = _dateOnly(start),
        end = _dateOnly(end) {
    if (this.end.isBefore(this.start)) {
      throw ArgumentError('A day off must not end before it starts');
    }
  }

  final String id;
  final DateTime start;
  final DateTime end;
  final DayOffKind kind;
  final DayOffBehavior behavior;

  bool get isSingleDay => start == end;

  bool covers(DateTime date) {
    final day = _dateOnly(date);
    return !day.isBefore(start) && !day.isAfter(end);
  }

  /// Whether the whole range lies before [today], so it can be dropped.
  bool isPast(DateTime today) => end.isBefore(_dateOnly(today));

  /// Number of calendar days in the range, counted by date so a
  /// daylight-saving switch inside it doesn't change the result.
  int get lengthInDays {
    var count = 0;
    for (var d = start; !d.isAfter(end); d = DateTime(d.year, d.month, d.day + 1)) {
      count++;
    }
    return count;
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'start': dateKey(start),
        'end': dateKey(end),
        'kind': kind.name,
        'behavior': behavior.name,
      };

  factory DayOff.fromJson(Map<String, dynamic> json) {
    return DayOff(
      id: json['id'] as String,
      start: DateTime.parse(json['start'] as String),
      end: DateTime.parse(json['end'] as String),
      kind: DayOffKind.values.byName(json['kind'] as String),
      behavior: DayOffBehavior.values.byName(json['behavior'] as String),
    );
  }
}

/// Whether public holidays skip or change reminders, and for which country
/// and region (see [HolidayCountry.regions]).
class HolidaySettings {
  const HolidaySettings({
    required this.enabled,
    required this.country,
    this.region,
    required this.behavior,
  });

  static const HolidaySettings defaults = HolidaySettings(
    enabled: false,
    country: HolidayCountry.germany,
    behavior: DayOffBehavior.noReminders,
  );

  final bool enabled;
  final HolidayCountry country;

  /// Region code within [country] (e.g. `BY` for Bavaria), or null if the
  /// country has no regional holidays or none was picked yet.
  final String? region;
  final DayOffBehavior behavior;

  HolidaySettings copyWith({
    bool? enabled,
    HolidayCountry? country,
    String? region,
    bool clearRegion = false,
    DayOffBehavior? behavior,
  }) {
    return HolidaySettings(
      enabled: enabled ?? this.enabled,
      country: country ?? this.country,
      region: clearRegion ? null : (region ?? this.region),
      behavior: behavior ?? this.behavior,
    );
  }

  Map<String, dynamic> toJson() => {
        'enabled': enabled,
        'country': country.name,
        'region': region,
        'behavior': behavior.name,
      };

  factory HolidaySettings.fromJson(Map<String, dynamic> json) {
    final country = HolidayCountry.values.byName(json['country'] as String);
    final region = json['region'] as String?;
    return HolidaySettings(
      enabled: json['enabled'] as bool,
      country: country,
      // Drop a region the country doesn't know (e.g. after a code rename).
      region: country.regions.contains(region) ? region : null,
      behavior: DayOffBehavior.values.byName(json['behavior'] as String),
    );
  }
}

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
