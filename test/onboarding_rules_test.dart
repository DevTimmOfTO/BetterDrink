import 'package:betterdrink/services/onboarding_rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2027, 3, 1, 9, 12);

  OnboardingFlow decide({
    int? version,
    bool hasNextReminder = false,
    DateTime? lastOpenedAt,
  }) {
    return decideOnboarding(
      storedOnboardingVersion: version,
      hasNextReminder: hasNextReminder,
      lastOpenedAt: lastOpenedAt,
      now: now,
    );
  }

  group('decideOnboarding', () {
    test('fresh install: first run', () {
      expect(decide(), OnboardingFlow.firstRun);
    });

    test('update from 1.3: reminders scheduled, never opened in 1.4', () {
      expect(decide(hasNextReminder: true), OnboardingFlow.whatsNew);
    });

    test('1.3 user who never opened the app gets the first run', () {
      expect(decide(hasNextReminder: false), OnboardingFlow.firstRun);
    });

    test('introduction left halfway: shown again, even with reminders', () {
      final yesterday = now.subtract(const Duration(days: 1));
      expect(
        decide(hasNextReminder: true, lastOpenedAt: yesterday),
        OnboardingFlow.firstRun,
      );
      expect(decide(lastOpenedAt: yesterday), OnboardingFlow.firstRun);
    });

    test('an older introduction version gets "What\'s new"', () {
      expect(
        decide(
          version: currentOnboardingVersion - 1,
          hasNextReminder: true,
          lastOpenedAt: now,
        ),
        OnboardingFlow.whatsNew,
      );
    });

    test('opened recently: nothing', () {
      expect(
        decide(
          version: currentOnboardingVersion,
          hasNextReminder: true,
          lastOpenedAt: now.subtract(const Duration(days: 29, hours: 23)),
        ),
        OnboardingFlow.none,
      );
    });

    test('away for exactly 30 days or more: welcome back', () {
      for (final days in [30, 94, 400]) {
        expect(
          decide(
            version: currentOnboardingVersion,
            hasNextReminder: true,
            lastOpenedAt: now.subtract(Duration(days: days)),
          ),
          OnboardingFlow.welcomeBack,
          reason: '$days days',
        );
      }
    });

    test('finished introduction but no last-opened time: nothing', () {
      expect(decide(version: currentOnboardingVersion), OnboardingFlow.none);
    });

    test('clock set back: a last start in the future is not "away"', () {
      expect(
        decide(
          version: currentOnboardingVersion,
          lastOpenedAt: now.add(const Duration(days: 60)),
        ),
        OnboardingFlow.none,
      );
    });
  });

  group('daysAway', () {
    test('whole days', () {
      expect(
        daysAway(
          lastOpenedAt: now.subtract(const Duration(days: 94, hours: 5)),
          now: now,
        ),
        94,
      );
    });

    test('never negative, zero when unknown', () {
      expect(
        daysAway(lastOpenedAt: now.add(const Duration(days: 3)), now: now),
        0,
      );
      expect(daysAway(lastOpenedAt: null, now: now), 0);
    });
  });
}
