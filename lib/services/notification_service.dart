import 'dart:io';
import 'dart:ui';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../l10n/gen/app_localizations.dart';
import '../models/reminder_settings.dart';
import 'day_plan.dart';
import 'hydration_service.dart';
import 'reminder_scheduler.dart';
import 'settings_service.dart';

/// Resolves the device's language to localized notification text. Uses
/// [Platform.localeName] rather than a [BuildContext] since this runs both
/// from the main isolate (before the widget tree exists, at app startup)
/// and from the background notification-response isolate, neither of
/// which has a Flutter widget tree to look a locale up from.
Future<AppLocalizations> _loadNotificationLocalizations() {
  final languageCode = Platform.localeName.split(RegExp('[_-]')).first;
  final supported = AppLocalizations.supportedLocales
      .map((l) => l.languageCode)
      .contains(languageCode);
  return AppLocalizations.delegate.load(Locale(supported ? languageCode : 'en'));
}

const String reminderChannelId = 'hydration_reminders';
const String reminderChannelName = 'Hydration reminders';
const int reminderNotificationId = 1;

/// How many upcoming reminders get scheduled with the OS at once, using
/// consecutive ids starting at [reminderNotificationId]. Scheduling a whole
/// batch instead of just the next occurrence means the series keeps firing
/// on its own if one notification is missed or swiped away, since the app
/// doesn't need to run again to queue up the next one (GitHub issue #8).
const int reminderBatchSize = 24;

/// Action id for the "Drank it" button shown on the reminder notification.
const String drankActionId = 'drank_action';

/// Amount logged when a drink is confirmed from the notification itself,
/// since the tray has no room for a custom-amount picker.
const int _quickConfirmMl = 250;

bool _tzReady = false;

Future<void> _ensureTimezone() async {
  if (_tzReady) return;
  tzdata.initializeTimeZones();
  try {
    final local = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(local.identifier));
  } catch (_) {
    tz.setLocalLocation(tz.UTC);
  }
  _tzReady = true;
}

/// Wraps `flutter_local_notifications` + `timezone` to schedule and
/// respond to hydration reminders. See [rescheduleFromNow] and
/// [ensureScheduled] for the ahead-of-time batching strategy that keeps
/// reminders firing without the app needing to be reopened.
class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  /// Sets up the timezone database, the notification plugin, and the
  /// reminder channel. Must run before `runApp`, since a reminder can fire
  /// — and needs a working plugin/channel to do so — while the app isn't
  /// running.
  Future<void> init() async {
    await _ensureTimezone();

    const initSettings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    );

    await _plugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: handleNotificationResponse,
      onDidReceiveBackgroundNotificationResponse: notificationBackgroundHandler,
    );

    await _createChannel();
  }

  Future<void> _createChannel() async {
    final loc = await _loadNotificationLocalizations();
    final channel = AndroidNotificationChannel(
      reminderChannelId,
      reminderChannelName,
      description: loc.notificationChannelDescription,
      importance: Importance.high,
    );
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  /// Re-localizes the notification channel description and re-schedules
  /// the next reminder in the current locale. A reminder's text is baked
  /// in at schedule time rather than resolved when it fires, so without
  /// this an already-scheduled reminder stays in whatever language was
  /// active the last time it was (re)scheduled -- call this whenever the
  /// app's locale changes (e.g. from [WidgetsBindingObserver.didChangeLocales]).
  Future<void> refreshLocale() async {
    await _createChannel();
    await rescheduleFromNow();
  }

  /// Requests both the notification-post permission and the exact-alarm
  /// permission — reminders rely on exact scheduling, which Android gates
  /// separately from ordinary notification permission.
  Future<void> requestPermissions() async {
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await android?.requestNotificationsPermission();
    await android?.requestExactAlarmsPermission();
  }

  /// Cancels every notification in the reminder id pool, not just the next
  /// one -- the whole batch scheduled by [rescheduleFromNow] needs clearing
  /// before a fresh batch is scheduled, otherwise stale future occurrences
  /// from the previous settings/interval would keep firing alongside it.
  Future<void> cancelReminder() async {
    for (var i = 0; i < reminderBatchSize; i++) {
      await _plugin.cancel(id: reminderNotificationId + i);
    }
  }

  /// Recomputes a batch of upcoming reminders from now using the saved
  /// settings (weekly schedule, days off, public holidays), schedules all
  /// of them with the OS, and persists the earliest one so the UI can show
  /// it. Scheduling ahead like this (rather than just the single next
  /// reminder) is what keeps the series going even if the app isn't
  /// reopened for days after one gets missed or dismissed -- see GitHub
  /// issue #8. Returns null, with every reminder cancelled, when no day in
  /// the next year has reminders (e.g. every weekday is switched off).
  Future<DateTime?> rescheduleFromNow() async {
    final settings = await SettingsService.instance.load();
    final times = computeReminderBatchFor(
      from: DateTime.now(),
      intervalMinutes: settings.intervalMinutes,
      windowFor: _windowFor(settings),
      count: reminderBatchSize,
    );
    if (times.isEmpty) {
      await cancelReminder();
      await HydrationService.instance.clearNextReminderAt();
      return null;
    }
    await _scheduleBatch(
      times,
      settings.message,
      showOnLockScreen: settings.showOnLockScreen,
    );
    await HydrationService.instance.saveNextReminderAt(times.first);
    return times.first;
  }

  /// Reuses a still-future stored reminder time instead of resetting the
  /// countdown every time the app is opened; falls back to rescheduling
  /// when nothing is stored yet or the stored time has already passed.
  ///
  /// A stored time doesn't prove Android still has the alarms: a restored
  /// backup or Android 12+ hibernation drops them while storage survives.
  /// So the batch is registered again from the stored time on every start
  /// (see [reminderBatchKeepingNext]); re-registering replaces existing
  /// alarms with the same ids, so it's harmless when nothing was lost.
  Future<DateTime?> ensureScheduled() async {
    final stored = await HydrationService.instance.loadNextReminderAt();
    if (stored == null || !stored.isAfter(DateTime.now())) {
      return rescheduleFromNow();
    }
    final settings = await SettingsService.instance.load();
    final times = reminderBatchKeepingNext(
      next: stored,
      intervalMinutes: settings.intervalMinutes,
      windowFor: _windowFor(settings),
      count: reminderBatchSize,
    );
    await _scheduleBatch(
      times,
      settings.message,
      showOnLockScreen: settings.showOnLockScreen,
    );
    return stored;
  }

  WindowForDay _windowFor(ReminderSettings settings) => windowResolver(
        schedule: settings.schedule,
        daysOff: settings.daysOff,
        holidays: settings.holidays,
      );

  /// Exact timing when Android allows it, otherwise inexact: since Android
  /// 14, exact alarms aren't granted on fresh installs, and the plugin
  /// throws for an exact schedule without that permission. Inexact
  /// reminders can come a few minutes late, but they always come.
  /// `canScheduleExactNotifications` is null below Android 12, where exact
  /// alarms need no permission.
  Future<AndroidScheduleMode> _scheduleMode() async {
    try {
      final canExact = await _plugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.canScheduleExactNotifications();
      return canExact == false
          ? AndroidScheduleMode.inexactAllowWhileIdle
          : AndroidScheduleMode.exactAllowWhileIdle;
    } catch (_) {
      return AndroidScheduleMode.inexactAllowWhileIdle;
    }
  }

  /// Schedules one OS notification per entry in [times], using consecutive
  /// ids starting at [reminderNotificationId] (see [reminderBatchSize]).
  /// Cancels any previously scheduled batch first, since ids get reused.
  ///
  /// Lock-screen visibility: `private` shows the full reminder only if the
  /// user lets Android show sensitive notification content on the lock
  /// screen; otherwise Android shows just the app name and "Contents
  /// hidden", without the custom message or the "Drank it" action. With
  /// [showOnLockScreen] off it's `secret`: nothing appears on a secure lock
  /// screen until the phone is unlocked. (The plugin doesn't support a
  /// custom public version or requiring unlock for the action alone.)
  Future<void> _scheduleBatch(
    List<DateTime> times,
    String? message, {
    required bool showOnLockScreen,
  }) async {
    await _ensureTimezone();
    await cancelReminder();
    final loc = await _loadNotificationLocalizations();
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        reminderChannelId,
        reminderChannelName,
        channelDescription: loc.notificationChannelDescription,
        importance: Importance.high,
        priority: Priority.high,
        visibility: showOnLockScreen
            ? NotificationVisibility.private
            : NotificationVisibility.secret,
        actions: [
          AndroidNotificationAction(
            drankActionId,
            loc.notificationActionLabel,
            showsUserInterface: false,
          ),
        ],
      ),
    );
    Future<void> scheduleAll(AndroidScheduleMode mode) async {
      for (var i = 0; i < times.length; i++) {
        await _plugin.zonedSchedule(
          id: reminderNotificationId + i,
          title: loc.notificationTitle,
          body: message ?? loc.notificationDefaultMessage,
          scheduledDate: tz.TZDateTime.from(times[i], tz.local),
          notificationDetails: details,
          androidScheduleMode: mode,
        );
      }
    }

    final mode = await _scheduleMode();
    try {
      await scheduleAll(mode);
    } catch (_) {
      // The permission can be revoked between the check and the schedule
      // call; inexact needs none, so retry with it. Same ids, so anything
      // scheduled before the failure is replaced.
      if (mode == AndroidScheduleMode.inexactAllowWhileIdle) rethrow;
      await scheduleAll(AndroidScheduleMode.inexactAllowWhileIdle);
    }
  }
}

/// Name the main isolate registers a port under (see `BetterDrinkApp`), so
/// a drink logged by [handleNotificationResponse] in the background isolate
/// can tell a running app to re-read storage and refresh its screens.
const String drinkLoggedPortName = 'betterdrink_drink_logged';

/// Confirms a drink and reschedules the next reminder. Shared by the
/// foreground callback and the background isolate entry point below so
/// tapping "Drank it" behaves identically either way.
///
/// The "Drank it" action doesn't open the app, so the plugin always runs
/// this in its own background isolate, even while the app is open. That
/// isolate is kept around between taps, and each isolate has its own
/// in-memory copy of `shared_preferences`. Without the reload below, a
/// second tap would append to a drink list that's missing everything the
/// app logged since the first tap, and overwrite those entries on disk.
Future<void> handleNotificationResponse(NotificationResponse response) async {
  if (response.actionId != drankActionId) return;
  final prefs = await SharedPreferences.getInstance();
  await prefs.reload();
  await HydrationService.instance.logDrink(_quickConfirmMl);
  await NotificationService.instance.rescheduleFromNow();
  IsolateNameServer.lookupPortByName(drinkLoggedPortName)?.send(null);
}

/// Background-isolate entry point fired when the "Drank it" action is
/// tapped. Must stay annotated with `@pragma('vm:entry-point')` so it
/// survives tree-shaking as a native callback target; delegates to
/// [handleNotificationResponse] so foreground and background taps behave
/// identically, and awaits it so the work is one chain whose errors
/// surface here instead of as an unawaited future.
@pragma('vm:entry-point')
Future<void> notificationBackgroundHandler(NotificationResponse response) async {
  await handleNotificationResponse(response);
}
