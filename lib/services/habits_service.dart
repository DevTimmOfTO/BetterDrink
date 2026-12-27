import 'package:shared_preferences/shared_preferences.dart';

import '../models/habits.dart';

/// Persists the Habits answers (onboarding step and Settings › Habits) and
/// the bookkeeping of their tip cards. Three keys per drink, named after
/// [HabitDrink]: `habit_<drink>` (the [HabitGoal] name), `habit_<drink>_since`
/// and `habit_<drink>_tip_hidden_on` (both `YYYY-MM-DD`).
class HabitsService {
  HabitsService._();
  static final HabitsService instance = HabitsService._();

  static String _keyGoal(HabitDrink drink) => 'habit_${drink.name}';
  static String _keySince(HabitDrink drink) => 'habit_${drink.name}_since';
  static String _keyTipHiddenOn(HabitDrink drink) =>
      'habit_${drink.name}_tip_hidden_on';

  Future<Habits> load() async {
    final prefs = await SharedPreferences.getInstance();
    var habits = Habits.empty;
    for (final drink in HabitDrink.values) {
      habits = habits.withChoice(
        drink,
        HabitChoice(
          goal: HabitGoal.fromName(prefs.getString(_keyGoal(drink))),
          since: prefs.getString(_keySince(drink)),
          tipHiddenOn: prefs.getString(_keyTipHiddenOn(drink)),
        ),
      );
    }
    return habits;
  }

  Future<void> save(HabitDrink drink, HabitChoice choice) async {
    final prefs = await SharedPreferences.getInstance();
    if (choice.goal == HabitGoal.none) {
      await prefs.remove(_keyGoal(drink));
    } else {
      await prefs.setString(_keyGoal(drink), choice.goal.name);
    }
    await _setOrRemove(prefs, _keySince(drink), choice.since);
    await _setOrRemove(prefs, _keyTipHiddenOn(drink), choice.tipHiddenOn);
  }

  Future<void> _setOrRemove(
    SharedPreferences prefs,
    String key,
    String? value,
  ) async {
    if (value == null) {
      await prefs.remove(key);
    } else {
      await prefs.setString(key, value);
    }
  }
}
