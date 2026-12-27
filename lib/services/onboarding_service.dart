import 'package:shared_preferences/shared_preferences.dart';

import 'onboarding_rules.dart';

/// What `main()` shows in front of the app on this start.
class OnboardingStart {
  const OnboardingStart(this.flow, {this.daysAway = 0});

  final OnboardingFlow flow;

  /// Days since the app was last opened, for "Welcome back".
  final int daysAway;
}

/// Remembers which introduction was shown and when the app was last opened.
/// [start] runs in `main()` before anything else touches storage, since
/// opening the app schedules reminders and so stores a next-reminder time.
class OnboardingService {
  OnboardingService._();
  static final OnboardingService instance = OnboardingService._();

  static const _keyOnboardingVersion = 'onboarding_version';
  static const _keyLastOpenedAt = 'app_last_opened_at';

  /// Written by `HydrationService`; see [decideOnboarding].
  static const _keyNextReminderAt = 'hydration_next_reminder_at';

  /// Decides what to show, then records this start as the last one.
  Future<OnboardingStart> start() async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final lastOpenedMs = prefs.getInt(_keyLastOpenedAt);
    final lastOpenedAt = lastOpenedMs == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(lastOpenedMs);
    final flow = decideOnboarding(
      storedOnboardingVersion: prefs.getInt(_keyOnboardingVersion),
      hasNextReminder: prefs.containsKey(_keyNextReminderAt),
      lastOpenedAt: lastOpenedAt,
      now: now,
    );
    // "What's new" is shown once: leaving the app in the middle of it
    // mustn't turn the next start into a first run.
    if (flow == OnboardingFlow.whatsNew) await markDone();
    await prefs.setInt(_keyLastOpenedAt, now.millisecondsSinceEpoch);
    return OnboardingStart(
      flow,
      daysAway: daysAway(lastOpenedAt: lastOpenedAt, now: now),
    );
  }

  /// Called when the app comes back to the foreground, so a long stretch
  /// of daily use without a cold start doesn't look like time away.
  Future<void> recordOpened() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyLastOpenedAt, DateTime.now().millisecondsSinceEpoch);
  }

  /// Called when the introduction is finished or skipped.
  Future<void> markDone() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyOnboardingVersion, currentOnboardingVersion);
  }
}
