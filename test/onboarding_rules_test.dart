import 'package:betterdrink/services/onboarding_rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('isFirstRun', () {
    test('fresh install', () {
      expect(
        isFirstRun(storedOnboardingVersion: null, hasNextReminder: false),
        isTrue,
      );
    });

    test('update from 1.3: reminders were already scheduled', () {
      expect(
        isFirstRun(storedOnboardingVersion: null, hasNextReminder: true),
        isFalse,
      );
    });

    test('introduction already finished or skipped', () {
      expect(
        isFirstRun(
          storedOnboardingVersion: currentOnboardingVersion,
          hasNextReminder: false,
        ),
        isFalse,
      );
      expect(
        isFirstRun(
          storedOnboardingVersion: currentOnboardingVersion,
          hasNextReminder: true,
        ),
        isFalse,
      );
    });
  });
}
