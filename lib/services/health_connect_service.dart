import 'package:health/health.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/water_entry.dart';

/// Outcome of [HealthConnectService.setEnabled], used by the settings UI to
/// show a specific message when turning sync on doesn't succeed.
enum HealthConnectSyncResult {
  enabled,
  disabled,
  needsHealthConnectInstall,
  permissionDenied,
}

/// Outcome of [HealthConnectService.requestProfileReadPermissions], so the
/// settings UI can tell "Health Connect is missing" and "permission denied"
/// apart from "no data".
enum HealthConnectReadAccess {
  granted,
  needsHealthConnectInstall,
  permissionDenied,
}

/// Wraps the `health` plugin to optionally mirror logged water entries into
/// Google Health Connect as Hydration records. Alcohol isn't synced -- Health
/// Connect has no alcohol data type at all (confirmed against both the
/// official Nutrition record field list and this plugin's data type enum),
/// unlike Apple HealthKit's `numberOfAlcoholicBeverages`.
class HealthConnectService {
  HealthConnectService._();
  static final HealthConnectService instance = HealthConnectService._();

  static const _keyEnabled = 'health_connect_sync_enabled';
  static const _waterTypes = [HealthDataType.WATER];

  /// Weight is the only alcohol-profile field Health Connect can supply:
  /// it has no sex or birth-date record (those exist only in Apple
  /// HealthKit), and height isn't part of the BAC estimate. Every type here
  /// needs a matching READ_* permission in AndroidManifest.xml.
  static const _profileTypes = [HealthDataType.WEIGHT];

  final Health _health = Health();
  bool _configured = false;

  Future<void> _ensureConfigured() async {
    if (_configured) return;
    await _health.configure();
    _configured = true;
  }

  Future<bool> loadEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyEnabled) ?? false;
  }

  Future<void> _saveEnabled(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyEnabled, value);
  }

  /// Checks Health Connect is available (prompting a Play Store
  /// install/update if not) and requests READ access for the profile types.
  Future<HealthConnectReadAccess> requestProfileReadPermissions() async {
    await _ensureConfigured();
    try {
      final status = await _health.getHealthConnectSdkStatus();
      if (status != HealthConnectSdkStatus.sdkAvailable) {
        await _health.installHealthConnect();
        return HealthConnectReadAccess.needsHealthConnectInstall;
      }
      // The plugin needs exactly one permission per type and throws
      // otherwise, so build the list from _profileTypes.
      final granted = await _health.requestAuthorization(
        _profileTypes,
        permissions: List.filled(_profileTypes.length, HealthDataAccess.READ),
      );
      return granted
          ? HealthConnectReadAccess.granted
          : HealthConnectReadAccess.permissionDenied;
    } catch (_) {
      return HealthConnectReadAccess.permissionDenied;
    }
  }

  /// Reads the latest weight from Health Connect in kilograms.
  /// Returns null if not available or on error.
  Future<double?> readWeightKg() async {
    await _ensureConfigured();
    try {
      final now = DateTime.now();
      final oneYearAgo = now.subtract(const Duration(days: 365));
      final data = await _health.getHealthDataFromTypes(
        types: [HealthDataType.WEIGHT],
        startTime: oneYearAgo,
        endTime: now,
        preferredUnits: {HealthDataType.WEIGHT: HealthDataUnit.KILOGRAM},
      );
      if (data.isEmpty) return null;
      
      // Get the most recent data point
      data.sort((a, b) => b.dateFrom.compareTo(a.dateFrom));
      final latest = data.first;
      
      // The value should be a NumericHealthValue
      if (latest.value is NumericHealthValue) {
        return (latest.value as NumericHealthValue).numericValue.toDouble();
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  /// Turning sync on checks Health Connect availability (prompting a Play
  /// Store install/update if it's missing or outdated) and requests WRITE
  /// access for Hydration, only persisting the opt-in once both succeed.
  /// Turning it off just persists false -- it deliberately doesn't call the
  /// plugin's `revokePermissions()`, since that revokes every Health Connect
  /// permission app-wide and requires a full app restart, far more invasive
  /// than switching off this one feature.
  Future<HealthConnectSyncResult> setEnabled(bool value) async {
    if (!value) {
      await _saveEnabled(false);
      return HealthConnectSyncResult.disabled;
    }

    await _ensureConfigured();
    try {
      final status = await _health.getHealthConnectSdkStatus();
      if (status != HealthConnectSdkStatus.sdkAvailable) {
        await _health.installHealthConnect();
        return HealthConnectSyncResult.needsHealthConnectInstall;
      }

      final granted = await _health.requestAuthorization(
        _waterTypes,
        permissions: const [HealthDataAccess.WRITE],
      );
      if (!granted) return HealthConnectSyncResult.permissionDenied;

      await _saveEnabled(true);
      return HealthConnectSyncResult.enabled;
    } catch (_) {
      return HealthConnectSyncResult.permissionDenied;
    }
  }

  /// Writes [entry] to Health Connect as a Hydration record if sync is
  /// enabled. Syncs the poured volume, not this app's credited hydration --
  /// a Hydration record documents liquid actually consumed, and other apps
  /// reading it shouldn't inherit our coffee/tea factors.
  ///
  /// Never throws -- Health Connect being uninstalled or a permission
  /// revoked outside the app must not break logging a drink, so any failure
  /// here is swallowed rather than propagated to the caller.
  Future<void> syncWaterEntry(WaterEntry entry) async {
    if (!await loadEnabled()) return;
    try {
      await _ensureConfigured();
      await _health.writeHealthData(
        value: entry.volumeMl / 1000,
        unit: HealthDataUnit.LITER,
        type: HealthDataType.WATER,
        startTime: entry.timestamp,
        // Health Connect's HydrationRecord requires startTime to be
        // strictly before endTime -- passing the same instant for both
        // makes the write throw, so nudge endTime forward by a second.
        endTime: entry.timestamp.add(const Duration(seconds: 1)),
      );
    } catch (_) {
      // Best-effort sync -- see the doc comment above.
    }
  }
}
