/// Pure decisions behind `OnboardingService`, kept free of storage so they
/// can be unit-tested.
library;

/// Bumped when the introduction changes enough to show it again. Stored as
/// `onboarding_version` once the introduction is finished or skipped.
const int currentOnboardingVersion = 1;

/// Whether to show the first-run introduction: only on a real first start.
///
/// Someone updating from 1.3 has no [storedOnboardingVersion] either, but
/// every 1.3 user who opened the app has a stored next-reminder time
/// ([hasNextReminder]), so they don't get the full introduction.
bool isFirstRun({
  required int? storedOnboardingVersion,
  required bool hasNextReminder,
}) {
  return storedOnboardingVersion == null && !hasNextReminder;
}
