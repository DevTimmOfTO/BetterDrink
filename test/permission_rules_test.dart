import 'package:betterdrink/models/app_permissions.dart';
import 'package:betterdrink/services/permission_rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('appPermissionsFrom', () {
    test('Android 10: no exact-alarm permission exists', () {
      final p = appPermissionsFrom(
        sdkInt: 29,
        notificationsEnabled: true,
        canScheduleExact: null,
        unusedAppRestrictions: 'unavailable',
      );
      expect(p.notifications, PermissionState.granted);
      expect(p.exactTiming, PermissionState.notApplicable);
      expect(p.keepRunning, PermissionState.notApplicable);
      expect(p.remindersBlocked, isFalse);
      expect(p.anyMissing, isFalse);
    });

    test('Android 14 fresh install: nothing granted yet', () {
      final p = appPermissionsFrom(
        sdkInt: 34,
        notificationsEnabled: false,
        canScheduleExact: false,
        unusedAppRestrictions: 'enabled',
      );
      expect(p.notifications, PermissionState.denied);
      expect(p.exactTiming, PermissionState.denied);
      expect(p.keepRunning, PermissionState.denied);
      expect(p.remindersBlocked, isTrue);
      expect(p.anyMissing, isTrue);
    });

    test('only "keep running" missing: no banner, but Settings shows it', () {
      final p = appPermissionsFrom(
        sdkInt: 34,
        notificationsEnabled: true,
        canScheduleExact: true,
        unusedAppRestrictions: 'enabled',
      );
      expect(p.remindersBlocked, isFalse);
      expect(p.anyMissing, isTrue);
    });

    test('everything granted', () {
      final p = appPermissionsFrom(
        sdkInt: 35,
        notificationsEnabled: true,
        canScheduleExact: true,
        unusedAppRestrictions: 'disabled',
      );
      expect(p.notifications, PermissionState.granted);
      expect(p.exactTiming, PermissionState.granted);
      expect(p.keepRunning, PermissionState.granted);
    });

    test('unknown answers never report a problem', () {
      final p = appPermissionsFrom(
        sdkInt: 34,
        notificationsEnabled: null,
        canScheduleExact: null,
        unusedAppRestrictions: null,
      );
      expect(p.notifications, PermissionState.granted);
      expect(p.exactTiming, PermissionState.granted);
      expect(p.keepRunning, PermissionState.notApplicable);
      expect(p.remindersBlocked, isFalse);
    });

    test('notifications switched off in settings below Android 13', () {
      final p = appPermissionsFrom(
        sdkInt: 30,
        notificationsEnabled: false,
        canScheduleExact: null,
        unusedAppRestrictions: 'enabled',
      );
      expect(p.remindersBlocked, isTrue);
    });
  });

  group('notificationRequestOpensSettings', () {
    test('below Android 13 there is no dialog, only settings', () {
      expect(
        notificationRequestOpensSettings(sdkInt: 32, deniedRequests: 0),
        isTrue,
      );
    });

    test('Android 13+ shows the dialog until it was denied twice', () {
      expect(
        notificationRequestOpensSettings(sdkInt: 33, deniedRequests: 0),
        isFalse,
      );
      expect(
        notificationRequestOpensSettings(sdkInt: 34, deniedRequests: 1),
        isFalse,
      );
      expect(
        notificationRequestOpensSettings(sdkInt: 34, deniedRequests: 2),
        isTrue,
      );
    });
  });
}
