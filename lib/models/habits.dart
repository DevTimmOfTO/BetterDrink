/// A drink the user can choose to cut down on, each with tips on the tab
/// where it's tracked (coffee is logged on the Hydration tab).
enum HabitDrink { alcohol, sugar, coffee }

/// What the user wants to do about a [HabitDrink].
enum HabitGoal {
  none,
  less,
  stop;

  /// Unknown or missing names fall back to [none].
  static HabitGoal fromName(String? name) => HabitGoal.values.firstWhere(
    (goal) => goal.name == name,
    orElse: () => HabitGoal.none,
  );
}

/// The answer for one drink, plus the bookkeeping for its tip card.
class HabitChoice {
  const HabitChoice({this.goal = HabitGoal.none, this.since, this.tipHiddenOn});

  final HabitGoal goal;

  /// `YYYY-MM-DD` of the day [goal] was chosen; tips count from there.
  final String? since;

  /// `YYYY-MM-DD` of the day the tip card was hidden, if any.
  final String? tipHiddenOn;

  static const empty = HabitChoice();
}

/// The answers for all three drinks.
class Habits {
  const Habits(this._choices);

  final Map<HabitDrink, HabitChoice> _choices;

  /// Everything on [HabitGoal.none]; also the placeholder before loading.
  static const empty = Habits({});

  HabitChoice of(HabitDrink drink) => _choices[drink] ?? HabitChoice.empty;

  Habits withChoice(HabitDrink drink, HabitChoice choice) =>
      Habits({..._choices, drink: choice});

  bool get anyChosen =>
      HabitDrink.values.any((drink) => of(drink).goal != HabitGoal.none);
}
