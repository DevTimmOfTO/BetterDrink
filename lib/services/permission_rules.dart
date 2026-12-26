/// Pure decisions behind `PermissionService`, kept free of plugins and
/// storage so they can be unit-tested.
library;

import '../models/app_permissions.dart';

/// First Android version (13) with a runtime notification permission.
const int notificationPermissionSdk = 33;

/// First Android version (12) where exact alarms need a permission.
const int exactAlarmPermissionSdk = 31;

/// After this many denied requests Android stops showing the notification
/// permission dialog, so the app opens the system settings page instead.
const int notificationDenialsBeforeSettings = 2;

/// Turns the raw platform answers into [AppPermissions].
///
/// [notificationsEnabled] and [canScheduleExact] are the plugin's answers
/// (null when it couldn't tell); [unusedAppRestrictions] is the native
/// channel's "enabled" / "disabled" / "unavailable".
AppPermissions appPermissionsFrom({
  required int sdkInt,
  required bool? notificationsEnabled,
  required bool? canScheduleExact,
  required String? unusedAppRestrictions,
}) {
  return AppPermissions(
    // Below Android 13 notifications are on unless the user turned them off
    // in the system settings, which areNotificationsEnabled also reports.
    notifications: notificationsEnabled == false
        ? PermissionState.denied
        : PermissionState.granted,
    exactTiming: sdkInt < exactAlarmPermissionSdk
        ? PermissionState.notApplicable
        : canScheduleExact == false
        ? PermissionState.denied
        : PermissionState.granted,
    keepRunning: switch (unusedAppRestrictions) {
      'disabled' => PermissionState.granted,
      'enabled' => PermissionState.denied,
      _ => PermissionState.notApplicable,
    },
  );
}

/// Whether asking for notifications should open the system settings page
/// instead of Android's permission dialog: always below Android 13 (there
/// is no dialog, only the settings switch), and on 13+ once the dialog has
/// been denied often enough that Android no longer shows it.
bool notificationRequestOpensSettings({
  required int sdkInt,
  required int deniedRequests,
}) {
  if (sdkInt < notificationPermissionSdk) return true;
  return deniedRequests >= notificationDenialsBeforeSettings;
}
