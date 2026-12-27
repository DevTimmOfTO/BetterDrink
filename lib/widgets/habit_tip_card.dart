import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/gen/app_localizations.dart';
import '../models/habits.dart';
import '../providers/habits_provider.dart';
import '../services/habit_tips.dart';
import 'alcohol_help_sheet.dart';

/// The tips for [drink] and [goal], in the order they're shown from the day
/// the answer was chosen. The first alcohol "Stop" tip is the safety one.
List<String> habitTips(
  AppLocalizations loc,
  HabitDrink drink,
  HabitGoal goal,
) => switch ((drink, goal)) {
  (_, HabitGoal.none) => const [],
  (HabitDrink.alcohol, HabitGoal.less) => [
    loc.tipAlcoholLess1,
    loc.tipAlcoholLess2,
    loc.tipAlcoholLess3,
    loc.tipAlcoholLess4,
    loc.tipAlcoholLess5,
    loc.tipAlcoholLess6,
    loc.tipAlcoholLess7,
    loc.tipAlcoholLess8,
    loc.tipAlcoholLess9,
    loc.tipAlcoholLess10,
  ],
  (HabitDrink.alcohol, HabitGoal.stop) => [
    loc.tipAlcoholStop1,
    loc.tipAlcoholStop2,
    loc.tipAlcoholStop3,
    loc.tipAlcoholStop4,
    loc.tipAlcoholStop5,
    loc.tipAlcoholStop6,
    loc.tipAlcoholStop7,
    loc.tipAlcoholStop8,
    loc.tipAlcoholStop9,
    loc.tipAlcoholStop10,
  ],
  (HabitDrink.sugar, HabitGoal.less) => [
    loc.tipSugarLess1,
    loc.tipSugarLess2,
    loc.tipSugarLess3,
    loc.tipSugarLess4,
    loc.tipSugarLess5,
    loc.tipSugarLess6,
    loc.tipSugarLess7,
    loc.tipSugarLess8,
    loc.tipSugarLess9,
    loc.tipSugarLess10,
  ],
  (HabitDrink.sugar, HabitGoal.stop) => [
    loc.tipSugarStop1,
    loc.tipSugarStop2,
    loc.tipSugarStop3,
    loc.tipSugarStop4,
    loc.tipSugarStop5,
    loc.tipSugarStop6,
    loc.tipSugarStop7,
    loc.tipSugarStop8,
    loc.tipSugarStop9,
    loc.tipSugarStop10,
  ],
  (HabitDrink.coffee, HabitGoal.less) => [
    loc.tipCoffeeLess1,
    loc.tipCoffeeLess2,
    loc.tipCoffeeLess3,
    loc.tipCoffeeLess4,
    loc.tipCoffeeLess5,
    loc.tipCoffeeLess6,
    loc.tipCoffeeLess7,
    loc.tipCoffeeLess8,
    loc.tipCoffeeLess9,
    loc.tipCoffeeLess10,
  ],
  (HabitDrink.coffee, HabitGoal.stop) => [
    loc.tipCoffeeStop1,
    loc.tipCoffeeStop2,
    loc.tipCoffeeStop3,
    loc.tipCoffeeStop4,
    loc.tipCoffeeStop5,
    loc.tipCoffeeStop6,
    loc.tipCoffeeStop7,
    loc.tipCoffeeStop8,
    loc.tipCoffeeStop9,
    loc.tipCoffeeStop10,
  ],
};

/// "Tip of the day" for [drink], on the tab where it's tracked. Shown while
/// the Habits answer isn't "No", until hidden for the day. For alcohol
/// "Stop" it always carries the warning about stopping suddenly and a way
/// to the help sheet.
class HabitTipCard extends ConsumerWidget {
  const HabitTipCard({super.key, required this.drink, this.bottomGap = 16});

  final HabitDrink drink;

  /// Space below the card, only taken while it's shown.
  final double bottomGap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final choice = ref.watch(habitsProvider).of(drink);
    final today = DateTime.now();
    if (!showsTipCard(choice, today: today)) return const SizedBox.shrink();

    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final tips = habitTips(loc, drink, choice.goal);
    final tip =
        tips[tipIndexFor(
          since: choice.since,
          today: today,
          count: tips.length,
        )];
    final alcoholStop =
        drink == HabitDrink.alcohol && choice.goal == HabitGoal.stop;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomGap),
      child: Card(
        margin: EdgeInsets.zero,
        color: colors.secondaryContainer,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 4, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.lightbulb_rounded,
                    size: 20,
                    color: colors.onSecondaryContainer,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      loc.tipOfTheDayTitle,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colors.onSecondaryContainer,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    color: colors.onSecondaryContainer,
                    tooltip: loc.tipHideToday,
                    onPressed: () => ref
                        .read(habitsProvider.notifier)
                        .hideTipForToday(drink),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Text(
                  tip,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSecondaryContainer,
                  ),
                ),
              ),
              if (alcoholStop) ...[
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Text(
                    loc.habitAlcoholStopWarning,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSecondaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton.icon(
                    onPressed: () => showAlcoholHelpSheet(context),
                    style: TextButton.styleFrom(
                      foregroundColor: colors.onSecondaryContainer,
                    ),
                    icon: const Icon(Icons.support_rounded),
                    label: Text(loc.tipGetHelp),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
