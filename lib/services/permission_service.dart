import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_permissions.dart';
import 'permission_rules.dart';

/// What [PermissionService.requestNotifications] did.
enum NotificationRequestResult {
  granted,
  denied,

  /// Opened the system settings page; the outcome arrives on resume.
  openedSettings,
}

/// Checks and requests what reminders need from Android: notifications,
/// exact timing, and not being paused after months without use. Asking
/// happens from a button with the reason next to it (onboarding, Settings,
/// home banner), never unprompted.
///
/// Notification and exact-alarm state come from flutter_local_notifications;
/// the Android version, the unused-app-restrictions status and the
/// notification settings page come from `MainActivity` over [_channel].
class PermissionService {
  PermissionService._();
  static final PermissionService instance = PermissionService._();

  static const _channel = MethodChannel('dev.timmofto.betterdrink/permissions');

  /// How often the notification dialog was denied in a row; see
  /// [notificationRequestOpensSettings].
  static const _keyNotificationDenials = 'permission_notification_denials';

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      FlutterLocalNotificationsPlugin()
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();

  int? _sdkInt;

  Future<int> _sdk() async =>
      _sdkInt ??= await _channel.invokeMethod<int>('sdkInt') ?? 0;

  /// Current state of everything. Never throws: a check that fails counts
  /// as granted (or not applicable), so a platform hiccup can't put up a
  /// false "reminders can't reach you" banner.
  Future<AppPermissions> check() async {
    final sdkInt = await _guard(_sdk(), 0);
    final android = _android;
    return appPermissionsFrom(
      sdkInt: sdkInt,
      notificationsEnabled: await _guard(
        android?.areNotificationsEnabled(),
        null,
      ),
      canScheduleExact: await _guard(
        android?.canScheduleExactNotifications(),
        null,
      ),
      unusedAppRestrictions: await _guard(
        _channel.invokeMethod<String>('unusedAppRestrictionsStatus'),
        null,
      ),
    );
  }

  /// Shows Android's notification dialog, or the app's notification
  /// settings page where the dialog can't help (see
  /// [notificationRequestOpensSettings]). After opening settings the result
  /// is only known once the user comes back, so the caller rechecks on
  /// resume.
  Future<NotificationRequestResult> requestNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final denials = prefs.getInt(_keyNotificationDenials) ?? 0;
    if (notificationRequestOpensSettings(
      // If the version can't be read, assume 13+ and try the dialog.
      sdkInt: await _guard(_sdk(), notificationPermissionSdk),
      deniedRequests: denials,
    )) {
      await openNotificationSettings();
      return NotificationRequestResult.openedSettings;
    }
    final granted = await _android?.requestNotificationsPermission() ?? false;
    await prefs.setInt(_keyNotificationDenials, granted ? 0 : denials + 1);
    return granted
        ? NotificationRequestResult.granted
        : NotificationRequestResult.denied;
  }

  /// Opens the app's notification settings page.
  Future<void> openNotificationSettings() async {
    await _guard(_channel.invokeMethod<bool>('openNotificationSettings'), null);
  }

  /// Opens Android's "Alarms & reminders" page for the app (Android 12+).
  /// The result is only known after the user comes back.
  Future<void> requestExactTiming() async {
    await _guard(_android?.requestExactAlarmsPermission(), null);
  }

  /// Opens the page where the user can stop Android from pausing the app
  /// when it's unused (Android 11+ and some older devices).
  Future<void> openKeepRunningSettings() async {
    await _guard(
      _channel.invokeMethod<bool>('openUnusedAppRestrictionsSettings'),
      null,
    );
  }

  static Future<T> _guard<T>(Future<T>? future, T fallback) async {
    if (future == null) return fallback;
    try {
      return await future;
    } catch (_) {
      return fallback;
    }
  }
}
