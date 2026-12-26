import 'package:shared_preferences/shared_preferences.dart';

import 'onboarding_rules.dart';

/// Remembers whether the introduction was shown. Read in `main()` before
/// anything else touches storage, since opening the app schedules
/// reminders and so stores a next-reminder time.
class OnboardingService {
  OnboardingService._();
  static final OnboardingService instance = OnboardingService._();

  static const _keyOnboardingVersion = 'onboarding_version';

  /// Written by `HydrationService`; see [isFirstRun].
  static const _keyNextReminderAt = 'hydration_next_reminder_at';

  Future<bool> shouldShowFirstRun() async {
    final prefs = await SharedPreferences.getInstance();
    return isFirstRun(
      storedOnboardingVersion: prefs.getInt(_keyOnboardingVersion),
      hasNextReminder: prefs.containsKey(_keyNextReminderAt),
    );
  }

  /// Called when the introduction is finished or skipped.
  Future<void> markDone() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyOnboardingVersion, currentOnboardingVersion);
  }
}
