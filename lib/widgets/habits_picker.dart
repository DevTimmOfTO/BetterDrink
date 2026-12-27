import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/gen/app_localizations.dart';
import '../models/habits.dart';
import '../providers/habits_provider.dart';

String habitDrinkName(AppLocalizations loc, HabitDrink drink) =>
    switch (drink) {
      HabitDrink.alcohol => loc.habitDrinkAlcohol,
      HabitDrink.sugar => loc.habitDrinkSugar,
      HabitDrink.coffee => loc.habitDrinkCoffee,
    };

String habitGoalName(AppLocalizations loc, HabitGoal goal) => switch (goal) {
  HabitGoal.none => loc.habitGoalNone,
  HabitGoal.less => loc.habitGoalLess,
  HabitGoal.stop => loc.habitGoalStop,
};

IconData habitDrinkIcon(HabitDrink drink) => switch (drink) {
  HabitDrink.alcohol => Icons.wine_bar_rounded,
  HabitDrink.sugar => Icons.local_drink_rounded,
  HabitDrink.coffee => Icons.coffee_rounded,
};

/// No / Drink less / Stop for alcohol, sugary drinks and coffee, saved
/// immediately. Shared by the introduction's Habits step and Settings ›
/// Habits. "Stop" brings a safety note for alcohol and coffee.
class HabitsPicker extends ConsumerWidget {
  const HabitsPicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final habits = ref.watch(habitsProvider);
    final notifier = ref.read(habitsProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final drink in HabitDrink.values) ...[
          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 8),
            child: Row(
              children: [
                Icon(
                  habitDrinkIcon(drink),
                  size: 20,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  habitDrinkName(loc, drink),
                  style: theme.textTheme.titleSmall,
                ),
              ],
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<HabitGoal>(
              showSelectedIcon: false,
              segments: [
                for (final goal in HabitGoal.values)
                  ButtonSegment(
                    value: goal,
                    label: Text(habitGoalName(loc, goal)),
                  ),
              ],
              selected: {habits.of(drink).goal},
              onSelectionChanged: (selection) =>
                  notifier.setGoal(drink, selection.first),
            ),
          ),
          if (_stopNote(loc, drink, habits.of(drink).goal) case final note?)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    size: 16,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      note,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }

  String? _stopNote(AppLocalizations loc, HabitDrink drink, HabitGoal goal) {
    if (goal != HabitGoal.stop) return null;
    return switch (drink) {
      HabitDrink.alcohol => loc.habitAlcoholStopWarning,
      HabitDrink.coffee => loc.habitCoffeeStopNote,
      HabitDrink.sugar => null,
    };
  }
}
