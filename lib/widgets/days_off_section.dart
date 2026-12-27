import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/gen/app_localizations.dart';
import '../models/reminder_schedule.dart';
import '../models/reminder_settings.dart';
import '../providers/settings_provider.dart';
import '../screens/public_holidays_screen.dart';
import '../services/day_plan.dart';
import '../services/public_holidays.dart';
import 'schedule_format.dart';

/// "Days off" in Settings: the Pause button, the active days off, and the
/// public-holiday row. Unlike the rest of the Settings form, everything
/// here applies immediately (see [SettingsNotifier.addDayOff]).
class DaysOffSection extends ConsumerWidget {
  const DaysOffSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final settings = ref.watch(settingsProvider);
    final holidays = settings.holidays;
    final languageCode = Localizations.localeOf(context).languageCode;
    final next = holidays.enabled
        ? upcomingHolidays(DateTime.now(), holidays.country,
                region: holidays.region, count: 1)
            .firstOrNull
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(loc.daysOffTitle, style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            icon: const Icon(Icons.pause_circle_outline_rounded),
            label: Text(loc.pauseRemindersButton),
            onPressed: () async {
              final dayOff = await showModalBottomSheet<DayOff>(
                context: context,
                isScrollControlled: true,
                showDragHandle: true,
                builder: (_) => PauseRemindersSheet(settings: settings),
              );
              if (dayOff != null) {
                await ref.read(settingsProvider.notifier).addDayOff(dayOff);
              }
            },
          ),
        ),
        for (final dayOff in settings.daysOff) ...[
          const SizedBox(height: 8),
          _DayOffTile(
            dayOff: dayOff,
            onRemove: () =>
                ref.read(settingsProvider.notifier).removeDayOff(dayOff.id),
          ),
        ],
        const SizedBox(height: 16),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.flag_outlined),
          title: Text(loc.publicHolidaysTitle),
          subtitle: Text(
            !holidays.enabled
                ? loc.holidaysOff
                : next == null
                    ? countryName(loc, holidays.country)
                    : loc.holidaysNext(
                        formatShortDate(context, next.date),
                        next.nameFor(holidays.country, languageCode),
                      ),
          ),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
            builder: (_) => const PublicHolidaysScreen(),
          )),
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline_rounded,
                size: 18, color: theme.colorScheme.onSurfaceVariant),
            const SizedBox(width: 8),
            Expanded(
              child: Text(loc.daysOffHint, style: theme.textTheme.bodySmall),
            ),
          ],
        ),
      ],
    );
  }
}

class _DayOffTile extends StatelessWidget {
  const _DayOffTile({required this.dayOff, required this.onRemove});

  final DayOff dayOff;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final title = switch (dayOff.kind) {
      DayOffKind.pause => loc.dayOffKindPause,
      DayOffKind.vacation =>
        dayOff.isSingleDay ? loc.dayOffKindSingle : loc.dayOffKindVacation,
    };
    final range = dayOff.isSingleDay
        ? formatShortDate(context, dayOff.start)
        : '${formatShortDate(context, dayOff.start)} – ${formatShortDate(context, dayOff.end)}';
    return Card.filled(
      margin: EdgeInsets.zero,
      color: theme.colorScheme.tertiaryContainer,
      child: ListTile(
        leading: Icon(
          dayOff.kind == DayOffKind.pause
              ? Icons.pause_rounded
              : Icons.luggage_rounded,
          color: theme.colorScheme.onTertiaryContainer,
        ),
        title: Text(title),
        subtitle: Text('$range · ${behaviorLabel(loc, dayOff.behavior)}'),
        trailing: IconButton(
          tooltip: loc.removeTooltip,
          icon: const Icon(Icons.close_rounded),
          onPressed: onRemove,
        ),
      ),
    );
  }
}

enum _PauseMode { today, untilDate, vacation }

/// Asks how long to pause: just today, until a date, or a vacation range
/// (with what should happen on those days). Pops the new [DayOff], or null.
class PauseRemindersSheet extends StatefulWidget {
  const PauseRemindersSheet({super.key, required this.settings, this.now});

  /// For the summary line: when reminders really come back depends on the
  /// weekly schedule, other days off and holidays.
  final ReminderSettings settings;

  /// Only for tests.
  final DateTime? now;

  @override
  State<PauseRemindersSheet> createState() => _PauseRemindersSheetState();
}

class _PauseRemindersSheetState extends State<PauseRemindersSheet> {
  late final DateTime _today = _dateOnly(widget.now ?? DateTime.now());
  _PauseMode _mode = _PauseMode.vacation;
  late DateTime _backOn = _addDays(_today, 1);
  late DateTime _from = _today;
  late DateTime _until = _addDays(_today, 6);
  DayOffBehavior _behavior = DayOffBehavior.noReminders;

  DayOff _build() {
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    return switch (_mode) {
      _PauseMode.today => DayOff(
          id: id,
          start: _today,
          end: _today,
          kind: DayOffKind.pause,
          behavior: DayOffBehavior.noReminders,
        ),
      _PauseMode.untilDate => DayOff(
          id: id,
          start: _today,
          end: _addDays(_backOn, -1),
          kind: DayOffKind.pause,
          behavior: DayOffBehavior.noReminders,
        ),
      _PauseMode.vacation => DayOff(
          id: id,
          start: _from,
          end: _until,
          kind: DayOffKind.vacation,
          behavior: _behavior,
        ),
    };
  }

  /// The first moment after [dayOff] that has reminders, e.g. the Monday
  /// after a vacation that ends on Thursday before two holidays and a
  /// Sunday. Null if nothing within a year has any.
  DateTime? _backAt(DayOff dayOff) {
    final s = widget.settings;
    for (var i = 1; i <= 366; i++) {
      final day = _addDays(dayOff.end, i);
      final window = resolveDay(
        day,
        schedule: s.schedule,
        daysOff: [...s.daysOff, dayOff],
        holidays: s.holidays,
      ).window;
      if (window != null) {
        return DateTime(day.year, day.month, day.day, window.startMinutes ~/ 60,
            window.startMinutes % 60);
      }
    }
    return null;
  }

  Future<DateTime?> _pickDate(DateTime initial, DateTime first) {
    return showDatePicker(
      context: context,
      initialDate: initial.isBefore(first) ? first : initial,
      firstDate: first,
      lastDate: _addDays(_today, 366),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final dayOff = _build();
    final options = {
      _PauseMode.today: (loc.pauseJustToday, loc.pauseJustTodaySubtitle),
      _PauseMode.untilDate: (loc.pauseUntilDate, loc.pauseUntilDateSubtitle),
      _PauseMode.vacation: (loc.pauseVacation, loc.pauseVacationSubtitle),
    };

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(loc.pauseSheetTitle, style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              RadioGroup<_PauseMode>(
                groupValue: _mode,
                onChanged: (m) => setState(() => _mode = m!),
                child: Column(
                  children: [
                    for (final entry in options.entries)
                      RadioListTile<_PauseMode>(
                        contentPadding: EdgeInsets.zero,
                        value: entry.key,
                        title: Text(entry.value.$1),
                        subtitle: Text(entry.value.$2),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              if (_mode == _PauseMode.untilDate)
                DateField(
                  label: loc.pauseBackOnLabel,
                  date: _backOn,
                  onTap: () async {
                    final picked = await _pickDate(_backOn, _addDays(_today, 1));
                    if (picked != null) setState(() => _backOn = picked);
                  },
                ),
              if (_mode == _PauseMode.vacation) ...[
                Row(
                  children: [
                    Expanded(
                      child: DateField(
                        label: loc.fromLabel,
                        date: _from,
                        onTap: () async {
                          final picked = await _pickDate(_from, _today);
                          if (picked == null) return;
                          setState(() {
                            _from = picked;
                            if (_until.isBefore(_from)) _until = _from;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: DateField(
                        label: loc.untilLabel,
                        date: _until,
                        onTap: () async {
                          final picked = await _pickDate(_until, _from);
                          if (picked != null) setState(() => _until = picked);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(loc.onTheseDaysLabel, style: theme.textTheme.titleSmall),
                const SizedBox(height: 8),
                SegmentedButton<DayOffBehavior>(
                  segments: [
                    for (final b in DayOffBehavior.values)
                      ButtonSegment(value: b, label: Text(behaviorLabel(loc, b))),
                  ],
                  selected: {_behavior},
                  onSelectionChanged: (s) => setState(() => _behavior = s.first),
                ),
              ],
              const SizedBox(height: 16),
              Card.filled(
                margin: EdgeInsets.zero,
                color: theme.colorScheme.tertiaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Icon(Icons.luggage_rounded,
                          color: theme.colorScheme.onTertiaryContainer),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          loc.pauseSummary(
                            dayOff.lengthInDays,
                            switch (_backAt(dayOff)) {
                              final at? => '${formatShortDate(context, at)}, '
                                  '${formatMinutesOfDay(at.hour * 60 + at.minute)}',
                              null => formatShortDate(context, _addDays(dayOff.end, 1)),
                            },
                          ),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onTertiaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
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
                    onPressed: () => Navigator.pop(context, dayOff),
                    child: Text(loc.save),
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

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
DateTime _addDays(DateTime d, int days) => DateTime(d.year, d.month, d.day + days);
