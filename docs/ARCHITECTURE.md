# Architecture

BetterDrink is a Flutter app, Android-only, with no backend and no accounts — everything lives
on-device via `shared_preferences`. This doc expands on the summary in [CLAUDE.md](../CLAUDE.md)
with the reasoning behind the shape of the code, for anyone about to add or change a feature.

## The three-layer stack

Every feature (hydration, sugar, alcohol, leaderboard, settings) follows the same shape:

```
screens/   (UI, ConsumerWidget)
   |  ref.watch(...) / ref.read(...notifier)
   v
providers/ (Riverpod Notifier — in-memory state + orchestration)
   |  calls into
   v
services/  (singleton — shared_preferences persistence + business logic)
```

- **`lib/services/`** — one singleton class per feature area (`FooService._()` constructor +
  static `instance` getter). Services read and write `shared_preferences` directly and hold no
  Flutter dependencies where possible. Pure logic that doesn't need persistence — the Widmark BAC
  math (`alcohol_calculator.dart`), reminder time-window math (`reminder_scheduler.dart`), day
  bucketing (`history_aggregator.dart`, `date_key.dart`), achievement thresholds
  (`achievement_rules.dart`), streak-code encoding (`streak_code.dart`) — is pulled out as free
  functions specifically so it's unit-testable without mocking storage. See
  [TESTING.md](TESTING.md).

- **`lib/providers/`** — Riverpod `Notifier`s. Riverpod 3's `Notifier` doesn't support an async
  `build()`, so the pattern everywhere is: `build()` kicks off an async `_load()` and returns a
  synchronous placeholder immediately (usually `null` or an empty/default value), and real state
  lands a tick later once persistence resolves. Screens that watch these providers need to handle
  that placeholder frame (a loading spinner, or just rendering "0" until data arrives).

- **`lib/screens/`** — one file per bottom-nav tab, `ConsumerWidget`/`ConsumerStatefulWidget`
  consuming providers via `ref.watch`/`ref.read`.

- **`lib/widgets/`** — reusable UI pieces shared across or within screens (charts, history lists,
  preset grids, the countdown ring).

- **`lib/models/`** — plain data classes, mostly with `toJson`/`fromJson` for the JSON blobs
  services store as `shared_preferences` string values.

- **`lib/data/`** — static preset data (typical drinks, typical sugary drinks, default serving
  sizes) — content, not logic.

### Cross-feature effects

When one feature needs to affect another, that call goes through `ref.read(otherProvider.notifier)`
inside a notifier method — **not** by having one service call another feature's service directly.
For example, `HydrationNotifier.logDrink` (`lib/providers/hydration_provider.dart`):

1. Calls `HydrationEntriesNotifier.addEntry`, which persists the entry via `HydrationService`.
   `HydrationService.logDrink` itself calls `LeaderboardService.recordDrink()` and
   `HealthConnectService.syncWaterEntry()` — that's service-to-service, allowed because streak
   bookkeeping and the optional Health Connect mirror are considered part of "logging a drink."
2. Explicitly reschedules the reminder notification.
3. Calls `ref.read(leaderboardProvider.notifier).reload()` so the Leaderboard tab picks up the
   new streak without needing its own polling.
4. Reads achievement-relevant stats and calls `achievementProvider.notifier.checkForNewUnlocks(...)`,
   returning any newly-unlocked achievements so the UI can show unlock feedback.

The rule of thumb: a service may reach into another *service* for something that's really part of
its own responsibility (streaks are a side effect of logging a drink, full stop). A provider reaches
into another *provider* when the point is to refresh UI-facing state that lives elsewhere.

### `LeaderboardService` is the odd one out

Every other service is stateless — it reads fresh from `shared_preferences` on every call, so
there's no load-before-use ordering requirement. `LeaderboardService` instead caches
`currentStreak` / `bestStreak` / `lastDate` in mutable instance fields, loaded once via `load()`
and mutated in place before being persisted via `_save()`. `LeaderboardNotifier.reload()` re-runs
`load()` to pick up changes made elsewhere (e.g. after `HydrationService.logDrink` calls
`recordDrink()` on the same singleton instance).

This matters most for `recordDrink()`: it can run inside a **fresh background isolate** — the
notification's "Drank it" action fires `notificationBackgroundHandler`, which runs even when the
app process isn't alive — where the in-memory fields default to zero/empty because `load()` was
never called in that isolate. `recordDrink()` reloads from disk itself before mutating, specifically
to avoid silently overwriting an existing on-disk streak with garbage computed from those defaults.

## Notifications and reminder scheduling

`NotificationService` (singleton, `lib/services/notification_service.dart`) wraps
`flutter_local_notifications` + `timezone`.

- `main()` first decides which introduction to show, if any (`OnboardingService.start()`; it
  relies on `hydration_next_reminder_at` not being written yet), then calls
  `NotificationService.instance.init()` **before** `runApp` — a reminder can fire
  while the app isn't running, so the plugin needs to be wired up before there's a widget tree.
  It doesn't ask for permissions: that happens from a button with the reason next to it (the
  home banner, Settings › Permissions).
- What reminders need from Android (notifications, exact alarms, not being paused when unused)
  is read by `PermissionService` (`lib/services/permission_service.dart`): the first two through
  the plugin, the Android version, the unused-app-restrictions status and the notification
  settings page through a `MethodChannel` (`dev.timmofto.betterdrink/permissions`) in
  `MainActivity.kt`. The decisions are pure functions in `permission_rules.dart`. A failed check
  counts as granted, so a platform error never shows a false warning. `permissionsProvider`
  rechecks on every resume, and re-registers the reminders when exact alarms were just allowed.
- `ensureScheduled()` reuses a still-future stored reminder time (persisted via
  `HydrationService.saveNextReminderAt`) rather than resetting the countdown every time the app
  opens. `rescheduleFromNow()` recomputes a *batch* of `reminderBatchSize` (24) upcoming reminders
  from the current settings and schedules all of them with the OS at once — scheduling ahead like
  this, rather than just the next occurrence, is what keeps the series firing on its own if one
  notification is missed or swiped away without the app being reopened (see GitHub issue #8).
- Reminder times are pure math in two layers:
  - `reminder_scheduler.dart` knows nothing about schedules. `nextAllowedReminder` adds the
    interval, then moves the result to the next moment allowed by a `WindowForDay` callback
    (date → `DayWindow` or `null` for "no reminders that day"), looking at most a year ahead.
    `computeReminderBatchFor` chains it and may return fewer than 24 times, or none.
    `computeNextReminder` / `computeReminderBatch` are the old one-window-for-every-day API, kept as
    wrappers.
  - `day_plan.dart` builds that callback: `resolveDay` decides one date in a fixed order — a day
    off, then a public holiday (if enabled), then the weekly schedule — and says why
    (`DayPlanReason`), which the home screen uses for its status pill.
  - Windows are still same-day (`start < end`, e.g. 8:00–22:00), never wrapping past midnight.
- When nothing within a year has reminders (every weekday off), `rescheduleFromNow()` cancels the
  batch, clears the stored next-reminder time and returns `null`; the home ring then shows
  "no reminders planned".
- `SettingsNotifier.update` reschedules and also reloads `hydrationProvider`, so the home countdown
  follows any settings change at once. Days off and holiday settings go through the same `update`.
- The "Drank it" notification action and the background isolate entry point
  (`notificationBackgroundHandler`, annotated `@pragma('vm:entry-point')` so it survives tree
  shaking as a standalone entry point) both funnel through `handleNotificationResponse` so
  foreground and background taps behave identically: log 250ml, then reschedule.
- Because "Drank it" doesn't open the app, the plugin runs it in its own background isolate even
  while the app is open, and keeps that isolate between taps. Each isolate has its own in-memory
  copy of `shared_preferences`, so both sides re-read from disk before trusting it:
  `handleNotificationResponse` calls `prefs.reload()` before logging, then pings the app through
  an `IsolateNameServer` port (`drinkLoggedPortName`); `BetterDrinkApp` reloads prefs and the
  hydration, reminder and streak providers on that ping and on every resume. Without this, either
  side could save a stale drink list over the other's entries.
- `refreshLocale()` re-creates the notification channel description and reschedules when the
  device/app locale changes (`BetterDrinkApp.didChangeLocales`) — a reminder's text is baked in at
  schedule time, not resolved when it fires, so without this an already-scheduled reminder would
  stay in whatever language was active the last time it was (re)scheduled.

## Health Connect integration

`HealthConnectService` (`lib/services/health_connect_service.dart`) optionally mirrors logged
water entries into Google Health Connect as Hydration records, wrapping the `health` plugin.
Alcohol is **not** synced — Health Connect has no alcohol data type. Sync is best-effort: turning
it on requires both a Health Connect availability check and a granted WRITE permission before the
opt-in is persisted; turning it off just persists `false` without calling the plugin's
`revokePermissions()` (that revokes every Health Connect permission app-wide and needs a full app
restart — far more than switching off this one feature). `syncWaterEntry` never throws; a failure
there must not break logging a drink in the app itself.

The same service also reads the latest **weight** for the alcohol profile ("Import from Health
Connect" in Settings). Weight is the only profile field Health Connect has: it has no sex or
birth-date record (those are HealthKit-only), so age and sex are always entered by hand. Health
Connect only grants permissions that are declared in `AndroidManifest.xml`, so the manifest's
`health.*` permissions (`WRITE_HYDRATION`, `READ_WEIGHT`) must match the types the service requests.
An undeclared type is denied without a dialog.

## Navigation and theming

`RootShell` (`lib/navigation/root_shell.dart`) uses an `IndexedStack` — not a route-based
navigator — across five tabs (Home/hydration, Sugar, Alcohol, Leaderboard, Settings), so each tab
keeps its state (countdown timers, scroll position) when switching away and back.

Theming (`lib/theme/app_theme.dart`, driven by `themeProvider`) offers three app styles
(`AppStyle` in `lib/models/theme_preferences.dart`), each a full `ThemeData` for light and dark:

- **Material**: the original Material 3 look with large rounded corners. The only style that
  honors Material You dynamic color (derived from the device wallpaper on Android 12+, via the
  `dynamic_color` package).
- **Cupertino**: flat, iOS-inspired: iOS system colors, small corners, no ripples, and
  `platform: TargetPlatform.iOS` so page transitions, scroll physics and `.adaptive` widgets
  (e.g. `SwitchListTile.adaptive`) follow iOS conventions.
- **Glass Deck**: the warm "boutique hardware" look from the timmofto.dev design system: cream
  deck palette, bordered cards with soft shadows, raised buttons that sink on press, a
  four-color accent stripe above the nav bar, and Sora headlines (bundled in `assets/fonts/`).

Values widgets need beyond `ThemeData` (corner radius, accent stripe, nav-bar hairline) live in
the `AppStyleTokens` theme extension; read them with `AppStyleTokens.of(context)` instead of
hardcoding radii. Style, dynamic color and an optional system font family override are all
persisted via `ThemeService` and changed from Settings.

## Localization

UI strings are defined in `lib/l10n/*.arb` (English is the template, `app_en.arb`; German and
French translations live alongside it) and compiled by the `flutter gen-l10n` tool (see
`l10n.yaml`) into `lib/l10n/gen/app_localizations*.dart` — those generated files are checked in but
should never be hand-edited. See [CONTRIBUTING.md](CONTRIBUTING.md) for the workflow to add a new
string.
