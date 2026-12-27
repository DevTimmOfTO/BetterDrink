/// State of one thing reminders depend on.
enum PermissionState {
  granted,
  denied,

  /// Doesn't exist on this Android version (e.g. exact-alarm permission
  /// below Android 12), so there's nothing to show or fix.
  notApplicable,
}

/// Everything reminders need from Android, as last checked by
/// `PermissionService.check`.
class AppPermissions {
  const AppPermissions({
    required this.notifications,
    required this.exactTiming,
    required this.keepRunning,
  });

  /// Whether the app may show notifications at all. Denied means reminders
  /// are scheduled but never appear.
  final PermissionState notifications;

  /// Whether reminders may use exact alarms (Android 12+). Denied means
  /// they're scheduled inexactly and Android may deliver them late.
  final PermissionState exactTiming;

  /// Granted when Android won't pause the app after months without use
  /// (hibernation is off for it); denied when it may. Optional: the app
  /// reschedules its reminders when it's opened again.
  final PermissionState keepRunning;

  /// Reminders can't reach the user at all: the home banner's condition.
  bool get remindersBlocked => notifications == PermissionState.denied;

  /// Anything the Settings › Permissions section can fix.
  bool get anyMissing => [
    notifications,
    exactTiming,
    keepRunning,
  ].contains(PermissionState.denied);
}
