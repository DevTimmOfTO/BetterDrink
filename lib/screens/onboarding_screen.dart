import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../l10n/gen/app_localizations.dart';
import '../models/app_permissions.dart';
import '../models/reminder_schedule.dart';
import '../models/reminder_settings.dart';
import '../models/theme_preferences.dart';
import '../providers/hydration_provider.dart';
import '../providers/permissions_provider.dart';
import '../providers/settings_provider.dart';
import '../providers/theme_provider.dart';
import '../services/onboarding_service.dart';
import '../theme/app_theme.dart';
import '../widgets/appearance_options.dart';
import '../widgets/permission_widgets.dart';
import '../widgets/reminder_schedule_editor.dart';
import '../widgets/schedule_format.dart';

enum _Step { welcome, look, goal, reminders, permissions, done }

/// Daily-goal presets offered as chips, in ml.
const _goalPresetsMl = [1500, 2000, 2500, 3000];
const _goalStepMl = 250;

/// Interval presets offered as chips, in minutes.
const _intervalPresets = [30, 45, 60, 90, 120];

/// The introduction: shown on the very first start (`main()` decides) and
/// from Settings › "Show introduction again". Every step is optional;
/// Skip keeps what's already saved and marks the introduction as done.
///
/// The look applies immediately through [themeProvider], so the following
/// steps already use it. The daily goal and the reminder schedule are saved
/// through [settingsProvider] when the user continues past their step,
/// which also reschedules the reminders, so the Done step can show the
/// real first reminder.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key, required this.onDone});

  /// Called after the introduction was finished or skipped.
  final VoidCallback onDone;

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageController = PageController();
  int _page = 0;
  bool _busy = false;

  late int _goalMl;
  late WeeklySchedule _schedule;
  late int _intervalMinutes;
  bool _settingsInitialized = false;

  _Step get _step => _Step.values[_page];

  @override
  void initState() {
    super.initState();
    _syncFromSettings(ReminderSettings.defaults);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _syncFromSettings(ReminderSettings settings) {
    _goalMl = settings.dailyGoalMl;
    _schedule = settings.schedule;
    _intervalMinutes = settings.intervalMinutes;
  }

  Future<void> _saveStep() async {
    final settings = ref.read(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    switch (_step) {
      case _Step.goal when _goalMl != settings.dailyGoalMl:
        await notifier.update(settings.copyWith(dailyGoalMl: _goalMl));
      case _Step.reminders
          when _schedule != settings.schedule ||
              _intervalMinutes != settings.intervalMinutes:
        await notifier.update(
          settings.copyWith(
            schedule: _schedule,
            intervalMinutes: _intervalMinutes,
          ),
        );
      default:
        break;
    }
  }

  Future<void> _next() async {
    setState(() => _busy = true);
    try {
      await _saveStep();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    if (!mounted) return;
    _goTo(_page + 1);
  }

  void _back() => _goTo(_page - 1);

  void _goTo(int page) {
    setState(() => _page = page);
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _finish() async {
    setState(() => _busy = true);
    await OnboardingService.instance.markDone();
    if (mounted) widget.onDone();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final settings = ref.watch(settingsProvider);
    // Same placeholder check as the Settings screen: don't seed the form
    // from the synchronous placeholder before storage has loaded.
    if (!_settingsInitialized &&
        !identical(settings, ReminderSettings.defaults)) {
      _syncFromSettings(settings);
      _settingsInitialized = true;
    }

    final pages = <Widget>[
      const _WelcomePage(),
      const _LookPage(),
      _GoalPage(
        goalMl: _goalMl,
        onChanged: (ml) => setState(() => _goalMl = ml),
      ),
      _RemindersPage(
        schedule: _schedule,
        intervalMinutes: _intervalMinutes,
        onScheduleChanged: (s) => setState(() => _schedule = s),
        onIntervalChanged: (m) => setState(() => _intervalMinutes = m),
      ),
      const _PermissionsPage(),
      const _DonePage(),
    ];

    return PopScope(
      // System back goes one step back instead of leaving the app.
      canPop: _page == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_busy) _back();
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              SizedBox(
                height: 48,
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: _step == _Step.done
                      ? null
                      : TextButton(
                          onPressed: _busy ? null : _finish,
                          child: Text(loc.onboardingSkip),
                        ),
                ),
              ),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  // Only the buttons move between steps, so each step's
                  // choices are saved on the way.
                  physics: const NeverScrollableScrollPhysics(),
                  children: pages,
                ),
              ),
              _PageDots(count: pages.length, current: _page),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
                child: _buildButtons(loc),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButtons(AppLocalizations loc) {
    Widget wide(String label, VoidCallback onPressed) => SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: _busy ? null : onPressed,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Text(label),
        ),
      ),
    );

    return switch (_step) {
      _Step.welcome => wide(loc.onboardingGetStarted, _next),
      _Step.done => wide(loc.onboardingStart, _finish),
      _ => Row(
        children: [
          TextButton(
            onPressed: _busy ? null : _back,
            child: Text(loc.onboardingBack),
          ),
          const Spacer(),
          FilledButton(
            onPressed: _busy ? null : _next,
            child: Text(loc.onboardingContinue),
          ),
        ],
      ),
    };
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots({required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ExcludeSemantics(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < count; i++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: i == current ? 20 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: i == current ? colors.primary : colors.outlineVariant,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
        ],
      ),
    );
  }
}

/// Scrollable page body with a title, an optional subtitle and a footer
/// note, shared by every step.
class _StepPage extends StatelessWidget {
  const _StepPage({
    required this.title,
    this.subtitle,
    required this.children,
    this.footer,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;
  final String? footer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
      children: [
        Text(title, style: theme.textTheme.headlineSmall),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(
            subtitle!,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        const SizedBox(height: 24),
        ...children,
        if (footer != null) ...[
          const SizedBox(height: 24),
          Text(
            footer!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}

class _WelcomePage extends StatelessWidget {
  const _WelcomePage();

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    Widget feature(IconData icon, String title, String body) => ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: colors.primaryContainer,
        foregroundColor: colors.onPrimaryContainer,
        child: Icon(icon),
      ),
      title: Text(title),
      subtitle: Text(body),
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
      children: [
        Center(
          child: CircleAvatar(
            radius: 44,
            backgroundColor: colors.primaryContainer,
            child: Icon(
              Icons.water_drop_rounded,
              size: 48,
              color: colors.onPrimaryContainer,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          loc.onboardingWelcomeTitle,
          style: theme.textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          loc.onboardingWelcomeSubtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        feature(
          Icons.notifications_active_rounded,
          loc.onboardingFeatureRemindersTitle,
          loc.onboardingFeatureRemindersBody,
        ),
        feature(
          Icons.insights_rounded,
          loc.onboardingFeatureTrackTitle,
          loc.onboardingFeatureTrackBody,
        ),
        feature(
          Icons.lock_rounded,
          loc.onboardingFeaturePrivateTitle,
          loc.onboardingFeaturePrivateBody,
        ),
        const SizedBox(height: 16),
        Text(
          loc.onboardingTakesAMinute,
          style: theme.textTheme.labelLarge?.copyWith(
            color: colors.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _LookPage extends StatelessWidget {
  const _LookPage();

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return _StepPage(
      title: loc.onboardingLookTitle,
      subtitle: loc.onboardingLookSubtitle,
      footer: loc.onboardingLookFooter,
      children: [
        Text(loc.appStyleTitle, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        Row(
          children: [
            for (final style in AppStyle.values) ...[
              if (style != AppStyle.values.first) const SizedBox(width: 12),
              Expanded(child: _StylePreview(style: style)),
            ],
          ],
        ),
        const SizedBox(height: 20),
        const AppearanceOptions(showStylePicker: false),
      ],
    );
  }
}

String _styleName(AppLocalizations loc, AppStyle style) => switch (style) {
  AppStyle.material => loc.appStyleMaterial,
  AppStyle.cupertino => loc.appStyleCupertino,
  AppStyle.glassDeck => loc.appStyleGlassDeck,
};

/// A tappable miniature of [style]: a card and a button drawn with that
/// style's theme in the current brightness and font.
class _StylePreview extends ConsumerWidget {
  const _StylePreview({required this.style});

  final AppStyle style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = AppLocalizations.of(context)!;
    final prefs = ref.watch(themeProvider);
    final current = Theme.of(context);
    final selected = prefs.style == style;
    final previewTheme = AppTheme.build(
      style,
      current.brightness,
      fontFamily: prefs.fontFamily,
    );

    return Semantics(
      button: true,
      selected: selected,
      label: _styleName(loc, style),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => ref
            .read(themeProvider.notifier)
            .update(prefs.copyWith(style: style)),
        child: ExcludeSemantics(
          child: Column(
            children: [
              Container(
                height: 104,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: selected
                        ? current.colorScheme.primary
                        : current.colorScheme.outlineVariant,
                    width: selected ? 3 : 1,
                  ),
                ),
                child: IgnorePointer(
                  child: Theme(
                    data: previewTheme,
                    child: Builder(
                      builder: (context) {
                        final theme = Theme.of(context);
                        return ColoredBox(
                          color: theme.scaffoldBackgroundColor,
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Card(
                                  margin: EdgeInsets.zero,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 6,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.water_drop_rounded,
                                          size: 14,
                                          color: theme.colorScheme.primary,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          '250 ${loc.mlUnit}',
                                          style: theme.textTheme.labelSmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 28,
                                  child: FilledButton(
                                    onPressed: () {},
                                    style: FilledButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                      ),
                                      minimumSize: Size.zero,
                                    ),
                                    child: const Icon(Icons.add, size: 16),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _styleName(loc, style),
                style: current.textTheme.labelMedium?.copyWith(
                  fontWeight: selected ? FontWeight.bold : null,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GoalPage extends StatelessWidget {
  const _GoalPage({required this.goalMl, required this.onChanged});

  final int goalMl;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final litres = NumberFormat.decimalPattern(locale);
    final ml = NumberFormat.decimalPattern(locale);

    void change(int value) => onChanged(
      value.clamp(
        ReminderSettings.minDailyGoalMl,
        ReminderSettings.maxDailyGoalMl,
      ),
    );

    return _StepPage(
      title: loc.onboardingGoalTitle,
      subtitle: loc.onboardingGoalSubtitle,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton.filledTonal(
              onPressed: goalMl > ReminderSettings.minDailyGoalMl
                  ? () => change(goalMl - _goalStepMl)
                  : null,
              tooltip: '−$_goalStepMl ${loc.mlUnit}',
              icon: const Icon(Icons.remove_rounded),
            ),
            Expanded(
              child: Text(
                '${ml.format(goalMl)} ${loc.mlUnit}',
                style: theme.textTheme.displaySmall,
                textAlign: TextAlign.center,
              ),
            ),
            IconButton.filledTonal(
              onPressed: goalMl < ReminderSettings.maxDailyGoalMl
                  ? () => change(goalMl + _goalStepMl)
                  : null,
              tooltip: '+$_goalStepMl ${loc.mlUnit}',
              icon: const Icon(Icons.add_rounded),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          loc.onboardingGoalGlasses((goalMl / 250).round()),
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final preset in _goalPresetsMl)
              ChoiceChip(
                label: Text('${litres.format(preset / 1000)} l'),
                selected: goalMl == preset,
                onSelected: (_) => change(preset),
              ),
          ],
        ),
        const SizedBox(height: 24),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    loc.onboardingGoalNote,
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _RemindersPage extends StatelessWidget {
  const _RemindersPage({
    required this.schedule,
    required this.intervalMinutes,
    required this.onScheduleChanged,
    required this.onIntervalChanged,
  });

  final WeeklySchedule schedule;
  final int intervalMinutes;
  final ValueChanged<WeeklySchedule> onScheduleChanged;
  final ValueChanged<int> onIntervalChanged;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    // Keep an interval typed in Settings visible as its own chip.
    final intervals = {..._intervalPresets, intervalMinutes}.toList()..sort();

    return _StepPage(
      title: loc.onboardingRemindersTitle,
      footer: loc.onboardingRemindersFooter,
      children: [
        Text(loc.onboardingIntervalTitle, style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final minutes in intervals)
              ChoiceChip(
                label: Text('$minutes ${loc.minutesUnit}'),
                selected: intervalMinutes == minutes,
                onSelected: (_) => onIntervalChanged(minutes),
              ),
          ],
        ),
        const SizedBox(height: 24),
        ReminderScheduleEditor(
          schedule: schedule,
          intervalMinutes: intervalMinutes,
          onChanged: onScheduleChanged,
        ),
      ],
    );
  }
}

class _PermissionsPage extends StatelessWidget {
  const _PermissionsPage();

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return _StepPage(
      title: loc.onboardingPermissionsTitle,
      subtitle: loc.onboardingPermissionsSubtitle,
      footer: loc.onboardingPermissionsFooter,
      children: const [PermissionsSectionBody(inOnboarding: true)],
    );
  }
}

class _DonePage extends ConsumerWidget {
  const _DonePage();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final settings = ref.watch(settingsProvider);
    final look = ref.watch(themeProvider);
    final nextReminder = ref.watch(hydrationProvider);
    final notifications = ref.watch(permissionsProvider)?.notifications;
    final locale = Localizations.localeOf(context).toString();

    final themeModeName = switch (look.themeMode) {
      ThemeMode.system => loc.themeModeSystem,
      ThemeMode.light => loc.themeModeLight,
      ThemeMode.dark => loc.themeModeDark,
    };

    Widget row(String label, String value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
      children: [
        Center(
          child: CircleAvatar(
            radius: 36,
            backgroundColor: colors.primaryContainer,
            child: Icon(
              Icons.check_rounded,
              size: 40,
              color: colors.onPrimaryContainer,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          loc.onboardingDoneTitle,
          style: theme.textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          nextReminder == null
              ? loc.homeNoRemindersPlanned
              : loc.onboardingFirstReminder(
                  formatUpcomingReminder(context, nextReminder),
                ),
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Column(
              children: [
                row(
                  loc.onboardingSummaryLook,
                  '${_styleName(loc, look.style)} · $themeModeName',
                ),
                row(
                  loc.dailyGoalTitle,
                  '${NumberFormat.decimalPattern(locale).format(settings.dailyGoalMl)} ${loc.mlUnit}',
                ),
                row(
                  loc.onboardingSummaryReminders,
                  _scheduleSummary(loc, settings.schedule),
                ),
                row(
                  loc.onboardingSummaryInterval,
                  '${settings.intervalMinutes} ${loc.minutesUnit}',
                ),
                if (notifications != null &&
                    notifications != PermissionState.notApplicable)
                  row(
                    loc.permissionNotificationsTitle,
                    notifications == PermissionState.granted
                        ? loc.permissionStatusAllowed
                        : loc.permissionStatusOff,
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          loc.onboardingMoreLater,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

/// "Workdays · 09:00–17:00": the preset's name (or "Custom schedule"),
/// plus the window when every reminder day shares one.
String _scheduleSummary(AppLocalizations loc, WeeklySchedule schedule) {
  final name = switch (schedule.matchingPreset) {
    SchedulePreset.everyDay => loc.schedulePresetEveryDay,
    SchedulePreset.workdays => loc.schedulePresetWorkdays,
    SchedulePreset.weekend => loc.schedulePresetWeekend,
    null => loc.onboardingScheduleCustom,
  };
  final enabled = schedule.days.where((d) => d.enabled).toList();
  if (enabled.isEmpty) return name;
  final first = enabled.first;
  final shared = enabled.every(
    (d) =>
        d.startMinutes == first.startMinutes &&
        d.endMinutes == first.endMinutes,
  );
  if (!shared) return name;
  return '$name · ${formatMinutesOfDay(first.startMinutes)}–'
      '${formatMinutesOfDay(first.endMinutes)}';
}
