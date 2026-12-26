import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/app_permissions.dart';
import '../services/notification_service.dart';
import '../services/permission_service.dart';

/// What reminders need from Android, rechecked whenever the app comes back
/// to the foreground (`BetterDrinkApp` calls [refresh] on resume), since
/// every one of these can change in the system settings. Null until the
/// first check finishes.
class PermissionsNotifier extends Notifier<AppPermissions?> {
  @override
  AppPermissions? build() {
    _load();
    return null;
  }

  // Separate from [refresh], which reads [state]: that throws until build()
  // has returned.
  Future<void> _load() async {
    state = await PermissionService.instance.check();
  }

  Future<void> refresh() async {
    final previous = state;
    final current = await PermissionService.instance.check();
    state = current;
    // Reminders scheduled while exact alarms weren't allowed are inexact;
    // register them again so they use exact timing from now on.
    if (previous != null &&
        previous.exactTiming == PermissionState.denied &&
        current.exactTiming == PermissionState.granted) {
      await NotificationService.instance.ensureScheduled();
    }
  }

  Future<NotificationRequestResult> requestNotifications() async {
    final result = await PermissionService.instance.requestNotifications();
    await refresh();
    return result;
  }

  /// Opens a system page; the result arrives through [refresh] on resume.
  Future<void> openNotificationSettings() =>
      PermissionService.instance.openNotificationSettings();

  /// Opens a system page; the result arrives through [refresh] on resume.
  Future<void> requestExactTiming() =>
      PermissionService.instance.requestExactTiming();

  /// Opens a system page; the result arrives through [refresh] on resume.
  Future<void> openKeepRunningSettings() =>
      PermissionService.instance.openKeepRunningSettings();
}

final permissionsProvider =
    NotifierProvider<PermissionsNotifier, AppPermissions?>(
      PermissionsNotifier.new,
    );
