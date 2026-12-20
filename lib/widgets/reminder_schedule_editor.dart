import 'package:flutter/material.dart';

import '../l10n/gen/app_localizations.dart';
import '../models/reminder_schedule.dart';
import 'schedule_format.dart';

/// The weekly reminder schedule in Settings: preset chips, then one row per
/// weekday with its window, a 0-24 h bar and an on/off switch. Tapping a
/// row opens [_DayScheduleSheet]. Stateless: the Settings form owns the
/// [schedule] and saves it with the rest of the form.
class ReminderScheduleEditor extends StatelessWidget {
  const ReminderScheduleEditor({
    super.key,
    required this.schedule,
    required this.intervalMinutes,
    required this.onChanged,
  });

  final WeeklySchedule schedule;

  /// The interval currently typed into the form, for the reminder counts.
  final int intervalMinutes;
  final ValueChanged<WeeklySchedule> onChanged;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final preset = schedule.matchingPreset;
    final presets = {
      SchedulePreset.everyDay: loc.schedulePresetEveryDay,
      SchedulePreset.workdays: loc.schedulePresetWorkdays,
      SchedulePreset.weekend: loc.schedulePresetWeekend,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(loc.scheduleTitle, style: theme.textTheme.titleSmall),
        const SizedBox(height: 4),
        Text(loc.scheduleDescription, style: theme.textTheme.bodySmall),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final entry in presets.entries)
              ChoiceChip(
                label: Text(entry.value),
                selected: preset == entry.key,
                onSelected: (_) => onChanged(schedule.applyPreset(entry.key)),
              ),
          ],
        ),
        const SizedBox(height: 8),
        for (final weekday in weekdaysInLocaleOrder(context))
          _DayRow(
            weekday: weekday,
            day: schedule.forWeekday(weekday),
            intervalMinutes: intervalMinutes,
            onToggle: (enabled) => onChanged(schedule.withDay(
              weekday,
              schedule.forWeekday(weekday).copyWith(enabled: enabled),
            )),
            onTap: () => _editDay(context, weekday),
          ),
      ],
    );
  }

  Future<void> _editDay(BuildContext context, int weekday) async {
    final result = await showModalBottomSheet<_DayEditResult>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _DayScheduleSheet(
        weekday: weekday,
        initial: schedule.forWeekday(weekday),
        intervalMinutes: intervalMinutes,
      ),
    );
    if (result == null) return;
    var updated = schedule;
    for (final d in result.weekdays) {
      updated = updated.withDay(d, result.day);
    }
    onChanged(updated);
  }
}

class _DayRow extends StatelessWidget {
  const _DayRow({
    required this.weekday,
    required this.day,
    required this.intervalMinutes,
    required this.onToggle,
    required this.onTap,
  });

  final int weekday;
  final DaySchedule day;
  final int intervalMinutes;
  final ValueChanged<bool> onToggle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            SizedBox(
              width: 48,
              child: Text(
                weekdayShort(context, weekday),
                style: theme.textTheme.titleSmall
                    ?.copyWith(color: day.enabled ? null : muted),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(children: [
                      TextSpan(
                        text: day.enabled
                            ? '${formatMinutesOfDay(day.startMinutes)} – '
                                '${formatMinutesOfDay(day.endMinutes)}'
                            : loc.scheduleNoReminders,
                        style: day.enabled
                            ? theme.textTheme.bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600)
                            : theme.textTheme.bodyMedium?.copyWith(color: muted),
                      ),
                      if (day.enabled)
                        TextSpan(
                          text: '  ·  ${loc.scheduleRemindersPerDay(remindersPerDay(day, intervalMinutes))}',
                          style: theme.textTheme.bodySmall?.copyWith(color: muted),
                        ),
                    ]),
                  ),
                  const SizedBox(height: 6),
                  DayWindowBar(day: day),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Switch(value: day.enabled, onChanged: onToggle),
          ],
        ),
      ),
    );
  }
}

class _DayEditResult {
  const _DayEditResult(this.day, this.weekdays);

  final DaySchedule day;
  final Set<int> weekdays;
}

/// Edits one weekday: on/off, From/Until (fields plus a 15-minute range
/// slider), and which other weekdays get the same rule.
class _DayScheduleSheet extends StatefulWidget {
  const _DayScheduleSheet({
    required this.weekday,
    required this.initial,
    required this.intervalMinutes,
  });

  final int weekday;
  final DaySchedule initial;
  final int intervalMinutes;

  @override
  State<_DayScheduleSheet> createState() => _DayScheduleSheetState();
}

class _DayScheduleSheetState extends State<_DayScheduleSheet> {
  static const _sliderStep = 15;
  static const _lastMinute = 23 * 60 + 59;

  late DaySchedule _day = widget.initial;
  late final Set<int> _weekdays = {widget.weekday};

  bool get _valid => _day.startMinutes < _day.endMinutes;

  Future<void> _pickTime(bool isStart) async {
    final current = isStart ? _day.startMinutes : _day.endMinutes;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current ~/ 60, minute: current % 60),
    );
    if (picked == null) return;
    final minutes = picked.hour * 60 + picked.minute;
    setState(() {
      _day = isStart
          ? _day.copyWith(startMinutes: minutes)
          : _day.copyWith(endMinutes: minutes);
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final start = _day.startMinutes.toDouble();
    final end = _day.endMinutes.toDouble().clamp(0.0, 24.0 * 60);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          24, 0, 24, 16 + MediaQuery.viewInsetsOf(context).bottom),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      weekdayLong(context, widget.weekday),
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                  Switch(
                    value: _day.enabled,
                    onChanged: (v) => setState(() => _day = _day.copyWith(enabled: v)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TimeField(
                      label: loc.fromLabel,
                      minutes: _day.startMinutes,
                      onTap: () => _pickTime(true),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TimeField(
                      label: loc.untilLabel,
                      minutes: _day.endMinutes,
                      onTap: () => _pickTime(false),
                    ),
                  ),
                ],
              ),
              if (!_valid) ...[
                const SizedBox(height: 8),
                Text(
                  loc.errorActiveWindowOrder,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.colorScheme.error),
                ),
              ],
              const SizedBox(height: 8),
              RangeSlider(
                min: 0,
                max: 24.0 * 60,
                divisions: 24 * 60 ~/ _sliderStep,
                values: RangeValues(
                  start.clamp(0, end),
                  end.clamp(start, 24.0 * 60),
                ),
                labels: RangeLabels(
                  formatMinutesOfDay(_day.startMinutes),
                  formatMinutesOfDay(_day.endMinutes),
                ),
                onChanged: _day.enabled
                    ? (values) {
                        final s = values.start.round();
                        // 24:00 can't be stored as a time of day; stop at 23:59.
                        final e = values.end.round().clamp(0, _lastMinute);
                        if (s >= e) return;
                        setState(() => _day = _day.copyWith(startMinutes: s, endMinutes: e));
                      }
                    : null,
              ),
              const SizedBox(height: 12),
              Text(loc.scheduleAlsoApplyTo, style: theme.textTheme.titleSmall),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final d in weekdaysInLocaleOrder(context))
                    FilterChip(
                      label: Text(weekdayShort(context, d)),
                      selected: _weekdays.contains(d),
                      showCheckmark: false,
                      // The edited day always stays selected; a no-op
                      // instead of null keeps it looking selected rather
                      // than disabled.
                      onSelected: (selected) => setState(() {
                        if (d == widget.weekday) return;
                        selected ? _weekdays.add(d) : _weekdays.remove(d);
                      }),
                    ),
                ],
              ),
              if (_day.enabled && _valid) ...[
                const SizedBox(height: 16),
                Row(
                  children: [
                    Icon(Icons.notifications_none_rounded,
                        size: 18, color: theme.colorScheme.onSurfaceVariant),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        loc.schedulePreview(
                          remindersPerDay(_day, widget.intervalMinutes),
                          widget.intervalMinutes,
                        ),
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(loc.cancel),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: _valid
                        ? () => Navigator.pop(context, _DayEditResult(_day, _weekdays))
                        : null,
                    child: Text(loc.done),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
