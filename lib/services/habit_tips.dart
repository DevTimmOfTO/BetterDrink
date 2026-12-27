/// Pure rules behind the "Tip of the day" cards, kept free of storage and
/// Flutter so they can be unit-tested.
library;

import '../models/habits.dart';
import 'date_key.dart';

/// Which of [count] tips to show on [today].
///
/// Tips run in order from [since] (the `YYYY-MM-DD` day the answer was
/// chosen), one per day, wrapping around. So the first tip of each list is
/// the one shown on the first day; the alcohol "Stop" list puts its safety
/// tip there. A missing or unreadable [since] falls back to counting from
/// 1970, and a [since] in the future (the clock was set back) shows the
/// first tip.
int tipIndexFor({
  required String? since,
  required DateTime today,
  required int count,
}) {
  assert(count > 0);
  final start = since == null ? null : DateTime.tryParse(since);
  // UTC dates, so a daylight-saving change can't make a day 23 hours long.
  final day = DateTime.utc(today.year, today.month, today.day);
  final from = start == null
      ? DateTime.utc(1970)
      : DateTime.utc(start.year, start.month, start.day);
  final days = day.difference(from).inDays;
  if (days < 0) return 0;
  return days % count;
}

/// Whether the tip card for [choice] shows on [today]: the user picked
/// something other than "No" and didn't hide the card today.
bool showsTipCard(HabitChoice choice, {required DateTime today}) {
  return choice.goal != HabitGoal.none && choice.tipHiddenOn != dateKey(today);
}

/// The choice after the user answers [goal] on [today]. A new answer
/// restarts the tips from the first one (so switching to "Stop" begins
/// with its safety tip) and shows the card again; the same answer changes
/// nothing.
HabitChoice choose(HabitChoice current, HabitGoal goal, DateTime today) {
  if (goal == current.goal) return current;
  if (goal == HabitGoal.none) return HabitChoice.empty;
  return HabitChoice(goal: goal, since: dateKey(today));
}
