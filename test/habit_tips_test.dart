import 'package:betterdrink/l10n/gen/app_localizations.dart';
import 'package:betterdrink/models/habits.dart';
import 'package:betterdrink/services/habit_tips.dart';
import 'package:betterdrink/widgets/habit_tip_card.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('tipIndexFor', () {
    test('first tip on the day the answer was chosen, then one per day', () {
      for (var i = 0; i < 4; i++) {
        expect(
          tipIndexFor(
            since: '2027-01-10',
            today: DateTime(2027, 1, 10 + i, 23, 59),
            count: 10,
          ),
          i,
        );
      }
    });

    test('wraps around after the last tip', () {
      expect(
        tipIndexFor(
          since: '2027-01-10',
          today: DateTime(2027, 1, 20),
          count: 10,
        ),
        0,
      );
      expect(
        tipIndexFor(
          since: '2027-01-10',
          today: DateTime(2027, 1, 23),
          count: 10,
        ),
        3,
      );
    });

    test('a daylight-saving change does not skip or repeat a tip', () {
      // Clocks go forward in most of Europe on 2027-03-28.
      expect(
        tipIndexFor(
          since: '2027-03-27',
          today: DateTime(2027, 3, 28, 0, 30),
          count: 10,
        ),
        1,
      );
      expect(
        tipIndexFor(
          since: '2027-03-27',
          today: DateTime(2027, 3, 29, 0, 30),
          count: 10,
        ),
        2,
      );
    });

    test('a start in the future shows the first tip', () {
      expect(
        tipIndexFor(
          since: '2027-06-01',
          today: DateTime(2027, 1, 1),
          count: 10,
        ),
        0,
      );
    });

    test('a missing or unreadable start still gives a valid, daily tip', () {
      final a = tipIndexFor(
        since: null,
        today: DateTime(2027, 1, 1),
        count: 10,
      );
      final b = tipIndexFor(
        since: 'garbage',
        today: DateTime(2027, 1, 2),
        count: 10,
      );
      expect(a, inInclusiveRange(0, 9));
      expect(b, (a + 1) % 10);
    });
  });

  group('showsTipCard', () {
    final today = DateTime(2027, 1, 12, 15);

    test('hidden while the answer is "No"', () {
      expect(showsTipCard(HabitChoice.empty, today: today), isFalse);
    });

    test('shown for "Drink less" and "Stop"', () {
      for (final goal in [HabitGoal.less, HabitGoal.stop]) {
        expect(
          showsTipCard(
            HabitChoice(goal: goal, since: '2027-01-10'),
            today: today,
          ),
          isTrue,
        );
      }
    });

    test('hidden for the rest of the day, back the next day', () {
      const choice = HabitChoice(
        goal: HabitGoal.less,
        since: '2027-01-10',
        tipHiddenOn: '2027-01-12',
      );
      expect(showsTipCard(choice, today: today), isFalse);
      expect(showsTipCard(choice, today: DateTime(2027, 1, 13, 0, 1)), isTrue);
    });
  });

  group('choose', () {
    final today = DateTime(2027, 1, 12);

    test('a new answer starts the tips today and shows the card again', () {
      const current = HabitChoice(
        goal: HabitGoal.less,
        since: '2026-12-01',
        tipHiddenOn: '2027-01-12',
      );
      final next = choose(current, HabitGoal.stop, today);
      expect(next.goal, HabitGoal.stop);
      expect(next.since, '2027-01-12');
      expect(next.tipHiddenOn, isNull);
    });

    test('the same answer keeps the place in the tips', () {
      const current = HabitChoice(goal: HabitGoal.less, since: '2026-12-01');
      expect(choose(current, HabitGoal.less, today), same(current));
    });

    test('"No" clears everything', () {
      const current = HabitChoice(goal: HabitGoal.stop, since: '2026-12-01');
      final next = choose(current, HabitGoal.none, today);
      expect(next.goal, HabitGoal.none);
      expect(next.since, isNull);
    });
  });

  test('HabitGoal.fromName falls back to none', () {
    expect(HabitGoal.fromName('stop'), HabitGoal.stop);
    expect(HabitGoal.fromName(null), HabitGoal.none);
    expect(HabitGoal.fromName('quit'), HabitGoal.none);
  });

  test('every tip list has 10 distinct tips in every language', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final loc = lookupAppLocalizations(locale);
      for (final drink in HabitDrink.values) {
        expect(habitTips(loc, drink, HabitGoal.none), isEmpty);
        for (final goal in [HabitGoal.less, HabitGoal.stop]) {
          final tips = habitTips(loc, drink, goal);
          final where = '$locale ${drink.name} ${goal.name}';
          expect(tips, hasLength(10), reason: where);
          expect(tips.toSet(), hasLength(10), reason: where);
          expect(tips.every((t) => t.trim().isNotEmpty), isTrue, reason: where);
        }
      }
    }
  });
}
