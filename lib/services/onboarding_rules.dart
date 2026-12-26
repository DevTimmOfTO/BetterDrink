/// Pure decisions behind `OnboardingService`, kept free of storage so they
/// can be unit-tested.
library;

/// Bumped when there's something new to show people who already finished
/// an earlier introduction ("What's new"). Stored as `onboarding_version`
/// once the introduction is finished or skipped, or once "What's new" was
/// shown.
const int currentOnboardingVersion = 1;

/// How long the app must have gone unopened before "Welcome back".
const Duration welcomeBackAfter = Duration(days: 30);

/// Which introduction to show when the app starts.
enum OnboardingFlow { none, firstRun, whatsNew, welcomeBack }

/// Decides which introduction to show on this start, from what storage held
/// before anything was written on this start:
///
/// - [storedOnboardingVersion]: `onboarding_version`, null if no
///   introduction was ever finished.
/// - [hasNextReminder]: whether a next-reminder time is stored. Every 1.3
///   user who opened the app has one.
/// - [lastOpenedAt]: `app_last_opened_at`, written on every start since
///   1.4, so null means the app never ran 1.4 before.
///
/// Rules, in order:
/// 1. No version, a stored reminder, never opened in 1.4: an update from
///   1.3, so "What's new".
/// 2. No version otherwise: first run. This includes a 1.4 user who left
///   the introduction halfway, even if a step already scheduled reminders.
/// 3. An older version: "What's new".
/// 4. Last opened [welcomeBackAfter] or longer ago: "Welcome back". A last
///   start in the future (the clock was set back) never counts as away.
OnboardingFlow decideOnboarding({
  required int? storedOnboardingVersion,
  required bool hasNextReminder,
  required DateTime? lastOpenedAt,
  required DateTime now,
}) {
  if (storedOnboardingVersion == null) {
    return hasNextReminder && lastOpenedAt == null
        ? OnboardingFlow.whatsNew
        : OnboardingFlow.firstRun;
  }
  if (storedOnboardingVersion < currentOnboardingVersion) {
    return OnboardingFlow.whatsNew;
  }
  if (lastOpenedAt != null &&
      !lastOpenedAt.isAfter(now) &&
      now.difference(lastOpenedAt) >= welcomeBackAfter) {
    return OnboardingFlow.welcomeBack;
  }
  return OnboardingFlow.none;
}

/// Whole days between [lastOpenedAt] and [now], for "You were away for N
/// days". Never negative.
int daysAway({required DateTime? lastOpenedAt, required DateTime now}) {
  if (lastOpenedAt == null || lastOpenedAt.isAfter(now)) return 0;
  return now.difference(lastOpenedAt).inDays;
}
