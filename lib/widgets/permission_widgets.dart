import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/gen/app_localizations.dart';
import '../models/app_permissions.dart';
import '../providers/health_connect_provider.dart';
import '../providers/permissions_provider.dart';
import '../services/permission_service.dart';

/// Asks for the notification permission. If the dialog was denied, offers
/// the system settings page in a snack bar, since Android may not show the
/// dialog again (e.g. after denials in an older version of the app).
Future<void> requestNotificationPermission(
  BuildContext context,
  WidgetRef ref,
) async {
  final loc = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final notifier = ref.read(permissionsProvider.notifier);
  final result = await notifier.requestNotifications();
  if (result != NotificationRequestResult.denied) return;
  messenger.showSnackBar(
    SnackBar(
      content: Text(loc.permissionNotificationsStillOff),
      action: SnackBarAction(
        label: loc.permissionOpenSettings,
        onPressed: notifier.openNotificationSettings,
      ),
    ),
  );
}

/// Home banner shown while reminders can't reach the user at all
/// (notifications off). Not a pop-up: the app stays usable.
class RemindersBlockedBanner extends ConsumerWidget {
  const RemindersBlockedBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final permissions = ref.watch(permissionsProvider);
    if (permissions == null || !permissions.remindersBlocked) {
      return const SizedBox.shrink();
    }
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final onContainer = theme.colorScheme.onErrorContainer;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Card(
        margin: EdgeInsets.zero,
        color: theme.colorScheme.errorContainer,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
          child: Row(
            children: [
              Icon(Icons.notifications_off_rounded, color: onContainer),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loc.homeRemindersBlockedTitle,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: onContainer,
                      ),
                    ),
                    Text(
                      loc.homeRemindersBlockedBody,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: onContainer,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => requestNotificationPermission(context, ref),
                style: TextButton.styleFrom(foregroundColor: onContainer),
                child: Text(loc.homeRemindersBlockedFix),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Body of Settings › Permissions: the state of everything reminders need,
/// each with a way to fix it, plus whether Health Connect sync is on.
/// Rows that don't exist on the running Android version are left out.
class PermissionsSectionBody extends ConsumerWidget {
  const PermissionsSectionBody({super.key, this.inOnboarding = false});

  /// Onboarding brings its own explanation and leaves Health Connect for
  /// later, so both are left out there.
  final bool inOnboarding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = AppLocalizations.of(context)!;
    final permissions = ref.watch(permissionsProvider);
    final healthConnectOn = ref.watch(healthConnectProvider);
    final notifier = ref.read(permissionsProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!inOnboarding) ...[
          Text(
            loc.permissionsDescription,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
        ],
        if (permissions == null)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: LinearProgressIndicator(),
          )
        else ...[
          _PermissionRow(
            state: permissions.notifications,
            title: loc.permissionNotificationsTitle,
            description: loc.permissionNotificationsDescription,
            grantedLabel: loc.permissionStatusAllowed,
            deniedLabel: loc.permissionStatusOff,
            actionLabel: loc.permissionAllow,
            onAction: () => requestNotificationPermission(context, ref),
          ),
          _PermissionRow(
            state: permissions.exactTiming,
            title: loc.permissionExactTimingTitle,
            description: loc.permissionExactTimingDescription,
            grantedLabel: loc.permissionStatusAllowed,
            deniedLabel: loc.permissionStatusOff,
            actionLabel: loc.permissionAllow,
            onAction: notifier.requestExactTiming,
          ),
          _PermissionRow(
            state: permissions.keepRunning,
            title: loc.permissionKeepRunningTitle,
            description: loc.permissionKeepRunningDescription,
            grantedLabel: loc.permissionStatusNeverPaused,
            deniedLabel: loc.permissionStatusMayBePaused,
            actionLabel: loc.permissionOpenSettings,
            onAction: notifier.openKeepRunningSettings,
          ),
        ],
        if (!inOnboarding)
          _PermissionRow(
            state: healthConnectOn
                ? PermissionState.granted
                : PermissionState.denied,
            title: loc.healthConnectTitle,
            description: loc.permissionHealthConnectDescription,
            grantedLabel: loc.permissionStatusOn,
            deniedLabel: loc.permissionStatusOff,
            // Optional, and switched in its own section: no warning look.
            neutralWhenDenied: true,
          ),
      ],
    );
  }
}

class _PermissionRow extends StatelessWidget {
  const _PermissionRow({
    required this.state,
    required this.title,
    required this.description,
    required this.grantedLabel,
    required this.deniedLabel,
    this.actionLabel,
    this.onAction,
    this.neutralWhenDenied = false,
  });

  final PermissionState state;
  final String title;
  final String description;
  final String grantedLabel;
  final String deniedLabel;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool neutralWhenDenied;

  @override
  Widget build(BuildContext context) {
    if (state == PermissionState.notApplicable) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final granted = state == PermissionState.granted;
    final warn = !granted && !neutralWhenDenied;
    final statusColor = granted
        ? theme.colorScheme.primary
        : warn
        ? theme.colorScheme.error
        : theme.colorScheme.onSurfaceVariant;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleSmall),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      granted
                          ? Icons.check_circle_rounded
                          : warn
                          ? Icons.error_rounded
                          : Icons.remove_circle_outline_rounded,
                      size: 16,
                      color: statusColor,
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        granted ? grantedLabel : deniedLabel,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: statusColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (warn && actionLabel != null && onAction != null) ...[
            const SizedBox(width: 12),
            FilledButton.tonal(onPressed: onAction, child: Text(actionLabel!)),
          ],
        ],
      ),
    );
  }
}
