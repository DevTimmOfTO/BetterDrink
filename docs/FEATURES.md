# Features, end to end

Each section traces one feature from screen down to storage: the file you'd open first, and the
files it pulls in. Read [ARCHITECTURE.md](ARCHITECTURE.md) first for the general shape.

## Hydration (Home tab)

**Entry point:** `lib/screens/home_screen.dart`

- `RemindersBlockedBanner` (`lib/widgets/permission_widgets.dart`) sits on top while notifications
  are off (`permissionsProvider`), with a Fix button that asks for them.
- A depleting `CountdownRing` (`lib/widgets/countdown_ring.dart`) counts down to the next reminder,
  backed by `hydrationProvider` → `NotificationService.ensureScheduled()`.
- Logging a drink (`BeverageQuickAdd` widget, presets from `lib/data/beverage_servings.dart`) goes
  through `HydrationNotifier.logDrink` (`lib/providers/hydration_provider.dart`), which:
  1. Persists the entry via `hydrationEntriesProvider` → `HydrationService.logDrink`, which itself
     records a streak hit (`LeaderboardService.recordDrink`) and, if enabled, mirrors the entry to
     Google Health Connect (`HealthConnectService.syncWaterEntry`).
  2. Reschedules the reminder countdown.
  3. Reloads `leaderboardProvider` so the streak shown elsewhere stays in sync.
  4. Checks for newly-unlocked achievements and returns them for the UI to surface.
- **Coffee and tea count below their poured volume** — `BeverageKind.hydrationFactor`
  (`lib/models/beverage_kind.dart`) credits coffee at 80% and tea at 90% of volume toward the daily
  goal, since caffeine is mildly diuretic. This is a pragmatic tracking convention, not a clinical
  measure — keep that framing if you touch the copy around it.
- The **Trends** chart (`HistoryChart` widget) shows the last 14 days of *credited* ml, computed by
  `bucketWaterByDay` + `fillMissingDays` in `lib/services/history_aggregator.dart`.
- The reminder itself is a `flutter_local_notifications` schedule maintained by
  `NotificationService` — see ARCHITECTURE.md's "Notifications and reminder scheduling" section for
  the batching/background-isolate details, which are the trickiest part of this feature.

## Sugar tracking (Sugar tab)

**Entry point:** `lib/screens/sugar_screen.dart`

Structurally a near-twin of hydration tracking, but simpler — no reminders, no Health Connect sync,
no streak/achievement hooks. `SugarProvider` → `SugarService` persists `SugarEntry` records
(`volumeMl` + `sugarPer100ml`, the sugar-drink analogue of ABV%). `gramsOfSugar` in
`lib/services/sugar_calculator.dart` does the grams-per-serving math, and
`recommendedDailySugarLimitG` (WHO guideline, ~50g/day) is used to show an informational banner
once today's logged drinks alone cross it — not medical advice, just a nudge. Presets come from
`lib/data/typical_sugar_drinks.dart`. The Trends chart reuses `bucketSugarByDay` +
`fillMissingDays` from the same `history_aggregator.dart` used by hydration and alcohol.

## Alcohol / BAC tracking (Alcohol tab)

**Entry point:** `lib/screens/alcohol_screen.dart`

- One-tap logging for typical drinks (`lib/data/typical_drinks.dart`) or a custom entry, persisted
  as `DrinkEntry` via `AlcoholProvider` → `AlcoholService` (30-day retention, same pattern as
  hydration/sugar).
- The BAC estimate (`_BacOverview` widget) is computed by `estimateBac` in
  `lib/services/alcohol_calculator.dart`, using the classic **Widmark formula**: each drink's
  contribution decays independently from its own timestamp at a constant elimination rate
  (`eliminationRatePerHour`, a population average) and is floored at zero before being summed. The
  distribution factor (`widmarkFactor`) depends on the user's `Sex`, set in the alcohol profile
  (Settings) — it does not read from any body-fat or metabolism data, so the result is a rough
  estimate only.
- The countdown ring's `total` span is deliberately the *session's peak BAC*, not the current
  value — so logging a new drink mid-session extends the ring rather than snapping it back to
  full, which would misleadingly suggest a fresh countdown from zero.
- **This is explicitly informational, not medical advice, and must never be used to judge fitness
  to drive.** That framing is baked into the UI copy (a permanent warning banner) and a help sheet
  (`alcohol_help_sheet.dart`) linking to support resources — preserve it in any changes here.
- Trends chart: `bucketDrinksByDay` (grams of alcohol per day) from `history_aggregator.dart`.

## Leaderboard, streaks, achievements & friends

**Entry point:** `lib/screens/leaderboard_screen.dart`

- **Streaks** are maintained by `LeaderboardService` (see ARCHITECTURE.md for why it's the one
  stateful/caching service in the app) and surfaced via `leaderboardProvider`. A streak advances
  when `HydrationService.logDrink` calls `recordDrink()` — logging *any* drink kind on the Home tab
  counts, not a separate "streak" action.
- **Achievements** (`lib/models/achievement.dart` for the catalog, `AchievementRules.evaluateAchievements`
  in `lib/services/achievement_rules.dart` for the pure threshold logic, `AchievementService` for
  persistence) unlock for streak milestones (3/7/30 days), hitting the daily hydration goal
  repeatedly (5/30 days), and total drinks logged (50). New unlocks are checked right after logging
  a drink (see the Hydration section above) and shown via the `achievement_grid.dart` widget.
- **Friends** comparison is entirely local and manual: `encodeStreakCode`/`decodeStreakCode`
  (`lib/services/streak_code.dart`) pack a streak snapshot into a base64 text blob the user shares
  through any app they like (chat, SMS, ...); pasting a friend's code decodes it into a
  `FriendSnapshot` persisted by `FriendsService`. No accounts, no backend, nothing automatic — it's
  a point-in-time export/import, not a live sync. `decodeStreakCode` never throws on malformed
  input (returns `null`) so a mistyped/garbled code fails softly in the UI instead of crashing.

## Introduction (onboarding)

**Entry point:** `lib/screens/onboarding_screen.dart`

- `main()` asks `OnboardingService.start()` which flow to show in place of `RootShell` (pure rule
  `decideOnboarding` in `onboarding_rules.dart`): the full introduction on the first start (and
  again if it was left halfway), **What's new** once after updating from 1.3, **Welcome back**
  after 30+ days without opening the app, or nothing. Settings › "Show introduction again" opens
  the full introduction as a full-screen route.
- Seven steps in a `PageView` that only the buttons move: Welcome, Look, Daily goal, Habits,
  Reminders, Permissions, Done. Skip is always there and keeps whatever is already saved.
- **Habits** uses the shared `HabitsPicker` (see "Habits and tip cards" below); "What's new" offers
  it too, after Reminders.
- **Look** applies immediately through `themeProvider` (style previews drawn with
  `AppTheme.build`, plus the shared `AppearanceOptions` widget from Settings › Appearance), so the
  rest of the flow already uses it.
- **Daily goal** and **Reminders** (interval chips + the shared `ReminderScheduleEditor`) are
  saved through `settingsProvider.update` when the user continues past their step, which also
  reschedules, so **Done** shows the real first reminder.
- **Permissions** reuses `PermissionsSectionBody(inOnboarding: true)`.
- Finishing or skipping writes `onboarding_version`. Settings re-reads its form after the
  introduction closes, otherwise its Save button would write the old values back.
- **What's new** (`OnboardingFlow.whatsNew`): the 1.4 changes, then "Set up schedule" (Reminders,
  Permissions, Done) or "Later" (Permissions, or straight into the app). It counts as seen as soon
  as it's decided, so it's shown once.
- **Welcome back** (`OnboardingFlow.welcomeBack`): days away, the permission rows if anything is
  missing (hibernation takes permissions back), the next reminder (already re-registered by
  `main()`), and the current schedule with "Change" leading to Reminders and Done.
- In both short flows the Permissions step is skipped when nothing is missing, and there are no
  page dots.

## Habits and tip cards

**Files:** `lib/widgets/habits_picker.dart`, `lib/widgets/habit_tip_card.dart`,
`lib/providers/habits_provider.dart`, `lib/services/habits_service.dart`, pure rules in
`lib/services/habit_tips.dart`.

- For alcohol, sugary drinks and coffee the user answers No / Drink less / Stop, in the
  introduction or in Settings › Habits. Saved immediately (`habitsProvider`). "Stop" shows a
  safety note under alcohol (talk to a doctor before stopping if you drink a lot every day) and
  coffee (stop gradually).
- Any answer but No shows a `HabitTipCard` on the tab where that drink is tracked: alcohol on
  Alcohol, sugar on Sugar, coffee on Hydration. One tip a day from the list for that drink and
  answer (10 each, localized), in order from the day the answer was chosen (`tipIndexFor`), so
  the alcohol "Stop" list starts with its safety tip. The close button hides the card until
  tomorrow. A new answer restarts the list.
- The alcohol "Stop" card always carries the safety line and a "Get help" button that opens the
  existing `showAlcoholHelpSheet`. Tips are supportive and informational only, not medical advice.
- `BetterDrinkApp` reloads `habitsProvider` on resume, so a new day brings the next tip.

## Settings

**Entry point:** `lib/screens/settings_screen.dart`

- **Permissions** (`PermissionsSectionBody` in `lib/widgets/permission_widgets.dart`): notifications,
  exact timing, "keep reminders running" and Health Connect sync, each with its state and a button
  to fix it. Rows that don't exist on the running Android version are hidden; the section icon
  turns red while something is missing. Backed by `permissionsProvider` → `PermissionService`
  (see ARCHITECTURE.md). Asking for notifications goes through `requestNotificationPermission`,
  shared with the home banner: after a denied dialog a snack bar offers the system settings.
- **Reminders**: interval, custom message, lock-screen visibility, daily goal — `ReminderSettings`
  model, `SettingsService` persistence, consumed by `NotificationService` (see ARCHITECTURE.md).
- **Reminder schedule** (`lib/widgets/reminder_schedule_editor.dart`): per weekday an on/off switch
  and a time window, presets (Every day / Workdays / Weekend), and a sheet to edit one day and copy
  it to others. Part of the Settings form, saved with the Save button. Model: `WeeklySchedule` in
  `lib/models/reminder_schedule.dart`.
- **Days off** (`lib/widgets/days_off_section.dart`): "Pause reminders" (just today, until a date,
  or a vacation range) and the list of active days off. A vacation can mean no reminders or
  "like a Sunday" (Sunday's rule from the weekly schedule). Applies immediately, not via Save.
  The home screen shows a pill for today's day off with an "End now" button.
- **Public holidays** (`lib/screens/public_holidays_screen.dart`): country (Germany, France,
  Netherlands) and region, behaviour (no reminders / like a Sunday), and a preview of the next
  holidays. The dates come from `lib/services/public_holidays.dart`: fixed dates plus ones derived
  from Easter, worked out on the device with no network access. Local holiday names are shown to
  users of that country's language, English names to everyone else.
- **Alcohol profile**: sex/age/weight, used only to personalize the BAC estimate — `UserProfile`
  model via `AlcoholService`. "Import from Health Connect" fills in the weight only
  (`HealthConnectService.requestProfileReadPermissions` + `readWeightKg`), after a confirm dialog.
- **Appearance**: theme mode (System, Light, Dark), app style picker (Material, Cupertino, Glass Deck), Material You dynamic color
  toggle (Material style only) and an optional system font family override —
  `ThemePreferences` model, `ThemeService` persistence, read by `BetterDrinkApp` in `lib/main.dart`.
- **Health Connect**: the sync toggle (`_HealthConnectSection` widget) drives
  `healthConnectProvider` → `HealthConnectService.setEnabled`, which only turns sync on if both a
  Health Connect availability check and a WRITE-permission grant succeed — see ARCHITECTURE.md for
  why turning it *off* doesn't call the plugin's `revokePermissions()`.

## Localization

Strings live in `lib/l10n/*.arb` (`app_en.arb` is the template; `app_de.arb`/`app_fr.arb` are
translations) and are compiled into `lib/l10n/gen/app_localizations*.dart`. See
[CONTRIBUTING.md](CONTRIBUTING.md) for the exact workflow to add or change a string.
