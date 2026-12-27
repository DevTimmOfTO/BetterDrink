import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/gen/app_localizations.dart';
import '../models/reminder_schedule.dart';
import '../providers/settings_provider.dart';
import '../services/public_holidays.dart';
import '../widgets/schedule_format.dart';

/// Public-holiday settings: on/off, country and region, what happens on a
/// holiday, and a preview of the next holidays. Every change applies
/// immediately. The dates come from `public_holidays.dart`, worked out on
/// the device.
class PublicHolidaysScreen extends ConsumerWidget {
  const PublicHolidaysScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final holidays = ref.watch(settingsProvider).holidays;
    final languageCode = Localizations.localeOf(context).languageCode;
    final country = holidays.country;
    final upcoming = upcomingHolidays(
      DateTime.now(),
      country,
      region: holidays.region,
      count: 5,
    );

    void update(HolidaySettings updated) =>
        ref.read(settingsProvider.notifier).updateHolidays(updated);

    return Scaffold(
      appBar: AppBar(title: Text(loc.publicHolidaysTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Card(
              margin: EdgeInsets.zero,
              child: SwitchListTile(
                title: Text(loc.holidaysSkipToggle),
                value: holidays.enabled,
                onChanged: (v) => update(holidays.copyWith(enabled: v)),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DropdownButtonFormField<HolidayCountry>(
                      initialValue: country,
                      decoration: InputDecoration(labelText: loc.holidaysCountryLabel),
                      items: [
                        for (final c in HolidayCountry.values)
                          DropdownMenuItem(value: c, child: Text(countryName(loc, c))),
                      ],
                      onChanged: holidays.enabled
                          ? (c) => update(holidays.copyWith(country: c, clearRegion: true))
                          : null,
                    ),
                    if (country.regions.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String?>(
                        // Rebuild when the country changes, so the field
                        // picks up the cleared region.
                        key: ValueKey(country),
                        initialValue: holidays.region,
                        isExpanded: true,
                        decoration: InputDecoration(labelText: loc.holidaysRegionLabel),
                        items: [
                          DropdownMenuItem(value: null, child: Text(loc.holidaysRegionNone)),
                          for (final entry in country.regionNames.entries)
                            DropdownMenuItem(value: entry.key, child: Text(entry.value)),
                        ],
                        onChanged: holidays.enabled
                            ? (r) => update(r == null
                                ? holidays.copyWith(clearRegion: true)
                                : holidays.copyWith(region: r))
                            : null,
                      ),
                    ],
                    const SizedBox(height: 16),
                    Text(loc.onHolidaysLabel, style: theme.textTheme.titleSmall),
                    const SizedBox(height: 8),
                    SegmentedButton<DayOffBehavior>(
                      segments: [
                        for (final b in DayOffBehavior.values)
                          ButtonSegment(value: b, label: Text(behaviorLabel(loc, b))),
                      ],
                      selected: {holidays.behavior},
                      onSelectionChanged: holidays.enabled
                          ? (s) => update(holidays.copyWith(behavior: s.first))
                          : null,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(loc.nextHolidaysTitle, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 4),
                    for (final h in upcoming)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: _DateBadge(date: h.date),
                        title: Text(h.nameFor(country, languageCode)),
                        subtitle: Text(formatShortDate(context, h.date)),
                        trailing: h.regionalOnly
                            ? Chip(
                                label: Text(loc.holidayRegionalBadge),
                                visualDensity: VisualDensity.compact,
                              )
                            : null,
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lock_outline_rounded,
                    size: 18, color: theme.colorScheme.onSurfaceVariant),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(loc.holidaysOfflineNote, style: theme.textTheme.bodySmall),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DateBadge extends StatelessWidget {
  const _DateBadge({required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(weekdayShort(context, date.weekday),
              style: text.labelSmall?.copyWith(color: colors.onPrimaryContainer)),
          Text('${date.day}',
              style: text.titleMedium?.copyWith(
                  color: colors.onPrimaryContainer, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
