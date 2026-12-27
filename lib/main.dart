import 'dart:isolate';
import 'dart:ui';

import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'l10n/gen/app_localizations.dart';
import 'navigation/root_shell.dart';
import 'providers/habits_provider.dart';
import 'providers/hydration_entries_provider.dart';
import 'providers/hydration_provider.dart';
import 'providers/leaderboard_provider.dart';
import 'providers/permissions_provider.dart';
import 'providers/settings_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/onboarding_screen.dart';
import 'services/notification_service.dart';
import 'services/onboarding_rules.dart';
import 'services/onboarding_service.dart';
import 'theme/app_theme.dart';

/// Entry point: sets up notifications before the widget tree exists, since
/// a scheduled reminder can fire before the user ever opens the app.
/// Permissions aren't requested here: the user grants them from a button
/// with the reason next to it (onboarding, home banner, Settings ›
/// Permissions).
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Before anything schedules reminders, which stores the next-reminder
  // time this decision relies on.
  final onboarding = await OnboardingService.instance.start();
  await NotificationService.instance.init();
  runApp(ProviderScope(child: BetterDrinkApp(onboarding: onboarding)));
}

/// Root widget: wires up the user's chosen app style and the tabbed
/// [RootShell], with an introduction in front of it when `main()` decided
/// to show one (first run, "What's new" or "Welcome back").
class BetterDrinkApp extends ConsumerStatefulWidget {
  const BetterDrinkApp({
    super.key,
    this.onboarding = const OnboardingStart(OnboardingFlow.none),
  });

  final OnboardingStart onboarding;

  @override
  ConsumerState<BetterDrinkApp> createState() => _BetterDrinkAppState();
}

class _BetterDrinkAppState extends ConsumerState<BetterDrinkApp>
    with WidgetsBindingObserver {
  final _drinkLoggedPort = ReceivePort();
  late bool _showOnboarding = widget.onboarding.flow != OnboardingFlow.none;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // A stale mapping can survive a hot restart or an engine restart;
    // registering fails while one exists.
    IsolateNameServer.removePortNameMapping(drinkLoggedPortName);
    IsolateNameServer.registerPortWithName(
      _drinkLoggedPort.sendPort,
      drinkLoggedPortName,
    );
    _drinkLoggedPort.listen((_) => _reloadFromDisk());
  }

  @override
  void dispose() {
    IsolateNameServer.removePortNameMapping(drinkLoggedPortName);
    _drinkLoggedPort.close();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Also covers a "Drank it" tap whose message arrived while this isolate
  /// wasn't listening, e.g. because the app was restarted in between.
  ///
  /// Permissions are rechecked too: the user may have changed them in the
  /// system settings, often on a page the app itself opened.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    _reloadFromDisk();
    ref.read(permissionsProvider.notifier).refresh();
    OnboardingService.instance.recordOpened();
  }

  /// Re-reads storage and refreshes everything the notification's "Drank
  /// it" action changes. That action runs in a separate background isolate,
  /// so this isolate's in-memory `shared_preferences` copy and provider
  /// state don't see its drink. Without this, the next drink logged,
  /// edited or deleted in the app would save the stale list and erase it.
  Future<void> _reloadFromDisk() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    await Future.wait([
      ref.read(hydrationEntriesProvider.notifier).reload(),
      ref.read(hydrationProvider.notifier).reload(),
      ref.read(leaderboardProvider.notifier).reload(),
      // On a new day, drops days off that have ended.
      ref.read(settingsProvider.notifier).reload(),
      // On a new day, shows the next tip and brings hidden tip cards back.
      ref.read(habitsProvider.notifier).reload(),
    ]);
  }

  /// Re-localizes the reminder notification (channel description + the
  /// next scheduled reminder's text) when the device or per-app language
  /// changes, since its text would otherwise stay stuck in whatever
  /// language was active when it was last scheduled.
  @override
  void didChangeLocales(List<Locale>? locales) {
    NotificationService.instance.refreshLocale();
  }

  @override
  Widget build(BuildContext context) {
    final themePrefs = ref.watch(themeProvider);
    return DynamicColorBuilder(
      builder: (lightDynamic, darkDynamic) {
        final useDynamic = themePrefs.useDynamicColor;
        return MaterialApp(
          title: 'BetterDrink',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(
            style: themePrefs.style,
            dynamicScheme: useDynamic ? lightDynamic : null,
            fontFamily: themePrefs.fontFamily,
          ),
          darkTheme: AppTheme.dark(
            style: themePrefs.style,
            dynamicScheme: useDynamic ? darkDynamic : null,
            fontFamily: themePrefs.fontFamily,
          ),
          themeMode: themePrefs.themeMode,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: _showOnboarding
              ? OnboardingScreen(
                  flow: widget.onboarding.flow,
                  daysAway: widget.onboarding.daysAway,
                  onDone: () => setState(() => _showOnboarding = false),
                )
              : const RootShell(),
        );
      },
    );
  }
}
