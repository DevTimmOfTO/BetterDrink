import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/habits.dart';
import '../services/date_key.dart';
import '../services/habit_tips.dart';
import '../services/habits_service.dart';

/// The Habits answers, which drive the "Tip of the day" cards. Changes
/// apply immediately, like the appearance options.
class HabitsNotifier extends Notifier<Habits> {
  @override
  Habits build() {
    _load();
    return Habits.empty;
  }

  Future<void> _load() async {
    state = await HabitsService.instance.load();
  }

  /// Re-reads storage. Also gives the tip cards a new state to rebuild
  /// from, so a new day shows the next tip (`BetterDrinkApp` calls this on
  /// resume).
  Future<void> reload() => _load();

  Future<void> setGoal(HabitDrink drink, HabitGoal goal) async {
    final current = state.of(drink);
    final next = choose(current, goal, DateTime.now());
    if (identical(next, current)) return;
    state = state.withChoice(drink, next);
    await HabitsService.instance.save(drink, next);
  }

  /// Hides [drink]'s tip card until tomorrow.
  Future<void> hideTipForToday(HabitDrink drink) async {
    final current = state.of(drink);
    final next = HabitChoice(
      goal: current.goal,
      since: current.since,
      tipHiddenOn: dateKey(DateTime.now()),
    );
    state = state.withChoice(drink, next);
    await HabitsService.instance.save(drink, next);
  }
}

final habitsProvider = NotifierProvider<HabitsNotifier, Habits>(
  HabitsNotifier.new,
);
