# Roadmap: security fixes and notification work

Status: **in progress**. Security #1–#6 and section 4 are done; everything else is planned (sections 1–3 written 2026-11-30, 4–5 on 2026-12-20,
against 1.3.5). Each section below is meant to become its own branch and PR. Open decisions are
listed at the end; the defaults noted there apply unless they get changed.

## 1. Security fixes

Findings from a review of the manifest, services and dependencies on master at 1.3.5. An OSV
check of all 106 resolved Pub packages found no known vulnerabilities.

| # | Severity | Finding | Fix |
|---|---|---|---|
| 1 | Medium | Health Connect permissions don't match the code. `READ_HYDRATION` is declared but never used. The profile import reads weight, height, gender and birth date, but no `READ_WEIGHT`/`READ_HEIGHT` is declared, and gender and birth date aren't available on Android at all. This is the cause of issue #14. | Declare `READ_WEIGHT` and `READ_HEIGHT`, drop `READ_HYDRATION`, and stop requesting `GENDER`/`BIRTH_DATE` on Android. |
| 2 | Medium | `android:allowBackup` isn't set, so it defaults to `true`: drink history, weight and BAC-related data end up in Google cloud backups and can be copied with `adb backup`. | Add `dataExtractionRules` (Android 12+) and `fullBackupContent` (older) rules, depending on the backup decision below. |
| 3 | Low | Streak codes from friends aren't validated: names have no length or character limit and values aren't range-checked. | Validate on import (name length, allowed characters, sane streak and day values) and show an error for bad codes. |
| 4 | Low | A single corrupt JSON entry in storage makes the whole list fail to load (friends, drink logs). | Parse entry by entry, skip and drop bad entries instead of throwing. |
| 5 | Low | The reminder shows the custom message and the "Drank it" action on the lock screen. | Set notification visibility to private with a neutral public version; make the lock-screen action optional. |
| 6 | Low | `notificationBackgroundHandler` doesn't await its work, so the isolate can be killed before the drink is saved. | Await `handleNotificationResponse` in the background handler. |
| 7 | Info | Several packages are behind on major versions; CI has no vulnerability check; the Codeberg release token has access to all repos and doesn't expire. | Upgrade in a separate PR with tests; add an OSV scan to CI; replace the token with one scoped to this repo, with an expiry date. |
| 8 | Info | No privacy-policy screen for the Health Connect permission rationale intent, which Health Connect expects. | Add a short in-app privacy page and point the rationale intent at it. |

Order: 1 (also closes #14) → 2 → 3 → 4 → 5 → 6 → 8 → 7.

**#1 done.** The import also never reached Android's permission dialog: the code passed four
types but one permission to the `health` plugin, which throws on the mismatch, and the error was
swallowed. The fix differs from the table in one point: `READ_HEIGHT` wasn't added, because
height isn't used anywhere (the BAC estimate only needs sex, age and weight). The import now asks
for `READ_WEIGHT` only and fills in the weight. Age and sex are always entered by hand.

**#2 done** with backup policy (a): Google cloud backup only when end-to-end encrypted, plus
device-to-device transfer; `adb backup` gets nothing on Android 9+ (Android 8.x ignores the
rules). See DATA_PERSISTENCE.md, "Backups".

**#3 done.** Names: 1–30 characters, no control, line-separator or bidi-override characters.
Values: `0 <= current <= best <= 10000`, `asOf` between 2020 and one day ahead.

**#4 done** via `decodeJsonList` (`lib/services/json_list.dart`).

**#5 done, differently from the table.** Android notifications were already private by default,
and `flutter_local_notifications` supports neither a custom public version nor requiring unlock
for the action alone. Reminders now set private visibility explicitly, and a new "Show on lock
screen" switch (on by default) switches them to secret visibility, which hides both the message
and the action on a secure lock screen.

**#6 done, and it was a bigger bug than the table says.** The handler now awaits its work, but
that alone changes little: the plugin calls it without waiting either way, and its Android
receiver doesn't ask the system for extra time (that would need a plugin change). The real
problem was data loss. "Drank it" always runs in the plugin's background isolate, even while the
app is open, and that isolate survives between taps. Each isolate has its own in-memory copy of
`shared_preferences`, so the app could save its stale drink list over a notification drink (on
the next log, edit or delete), and a later tap could save its stale list over drinks logged in
the app. Fix: the handler reloads prefs from disk before logging and then pings the app through
an `IsolateNameServer` port; the app reloads prefs and its providers on that ping and on every
resume.

## 2. Notification options

What exists today: a reminder interval in minutes, an active-hours window, a custom message, a
"Drank it" action that logs a fixed 250 ml, and a batch of 24 scheduled reminders. Sound,
vibration and importance can only be changed in Android's channel settings.

Planned additions:

- **On/off switch** for reminders, without having to revoke the notification permission.
- **Snooze** action on the notification (also needed by the alarm mode below).
- **Stop for the day once the daily goal is reached.**
- **Configurable "Drank it" amount** instead of the fixed 250 ml.
- **Don't ask for permissions on every launch**; ask once and offer a button in Settings. **Done in 5c:**
  nothing asks at startup; Settings › Permissions and the home banner ask from a button.

## 3. Alarm-style reminders

An opt-in mode that behaves like an alarm in the stock Clock app.

| Clock app alarm | BetterDrink alarm reminder |
|---|---|
| Wakes the screen and shows a full-screen page over the lock screen | A black full-screen page with the time, "Time to drink", and **Drank it** / **Snooze** / **Dismiss** |
| Rings until you react; the sound loops | Insistent notification (`FLAG_INSISTENT`), so the sound repeats |
| Plays at alarm volume, even on silent | Sound played on the alarm audio stream (`AudioAttributesUsage.alarm`) |
| Rings through Do Not Disturb | Notification category `alarm`, which DND allows by default |
| Vibrates continuously | Repeating vibration pattern |
| Phone in use: a heads-up banner instead of the full page | Same; Android 10+ doesn't allow a full-screen takeover while the phone is in use |
| Stops by itself after a while | Times out after a configurable ring duration and counts as missed |

Implementation steps:

1. **Settings section "Alarm reminders"**, off by default:
   - mode: every reminder, or only after a normal reminder was ignored for X minutes;
   - ring duration;
   - snooze length;
   - sound (system default alarm, or a choice of system alarm sounds).
2. **Separate notification channel** for alarms (alarm audio, looping sound, vibration,
   full-screen intent). Normal reminders keep their current channel.
3. **Full-screen alarm page**, reached from a cold start via `getNotificationAppLaunchDetails`
   and from the running app via the notification response callback.
4. **Manifest changes**: `USE_FULL_SCREEN_INTENT`, and `showWhenLocked` / `turnScreenOn` on
   `MainActivity`. On Android 14+ the full-screen permission must be granted by the user, so the
   app checks it and links to the right settings page.
5. **Scheduling logic** (snooze, timeout, "only if ignored") as pure functions in
   `reminder_scheduler.dart`, with unit tests.
6. **Testing** on the emulator (Android 10) and on a real Android 14+ phone, including Do Not
   Disturb and the lock screen.

Only reminders inside the active-hours window can become alarms.

## 4. Reminder schedule, vacations and public holidays

Today there is one active-hours window for every day of the week. The user should be able to
choose, per weekday, whether reminders come and between which hours (e.g. Mon–Fri 09:00–17:00,
weekend off), and to take days out of that schedule for vacations and public holidays.

Design sketches: [design/reminder_schedule.svg](design/reminder_schedule.svg) (4a) and
[design/days_off_and_holidays.svg](design/days_off_and_holidays.svg) (4b, 4c).

Research (2026-12-20): most water apps only offer one daily window plus a bedtime setting;
per-day schedules are more common in general reminder apps. Android's own modes
(`AutomaticZenRule`, Android 15+) are Do Not Disturb rules that silence the phone and need
notification-policy access, so they're the wrong tool. Do Not Disturb already silences our
reminders without any work on our side.

### 4a. Weekly schedule

- **Settings card "Reminder schedule"** replacing today's From/Until pair: one row per weekday
  with a switch, the time window, the number of reminders it gives, and a 24 h bar. Presets
  **Every day / Workdays / Weekend**, plus "Copy to all days". Tapping a row opens a sheet with
  From/Until, a range slider, "Also apply to" day chips and a live preview. The week starts on
  the locale's first day; day names come from `intl`.
- **Model:** `WeeklySchedule` with 7 `DaySchedule(enabled, startMinutes, endMinutes)` in
  `ReminderSettings`. The interval stays global.
- **Storage:** new JSON key `reminder_schedule`. When it's missing, build it from the current
  `activeStart/End` with all days on, so existing users see no change.
- **Scheduler** (`reminder_scheduler.dart`, pure): replace the window clamping with "next
  allowed moment": outside the day's window, jump to the start of the next enabled day (looking
  at most a year ahead, see 4b). No enabled day means no reminders.
- **Home screen on an off day:** the ring shows the next real reminder ("Mon 09:00") and a pill
  such as "Weekend · reminders off" with a link to the schedule. Logging and streaks are not
  affected; only reminders pause.

### 4b. Vacations and days off

A list of **exceptions**, each a date range with a label and what happens on those days:

- **Kind:** vacation (a range, e.g. 22.12.–04.01.) or a single day off.
- **Behaviour:** no reminders (default), or use the weekend schedule (for people who still want
  reminders while at home).
- **Quick entry points:** "Pause reminders" in the schedule card, with *today*, *until a date*,
  and *vacation from–to*. The home pill then reads "On vacation until Sun 04.01. · reminders
  off". Exceptions end on their own and are dropped once they're in the past.
- **Scheduler:** each day is resolved as exception first, then weekly schedule, as a pure
  `resolveDay(date)`. Because the batch of 24 is computed with this, a vacation that ends needs
  no background work: the first reminder after it is already scheduled. Saving an exception
  reschedules like any settings change.
- **Storage:** JSON key `reminder_exceptions`, decoded entry by entry with `decodeJsonList`.

### 4c. Public holidays

Holidays become automatic exceptions. Options considered:

| Option | Verdict |
|---|---|
| Online API (e.g. Nager.Date, MIT, 100+ countries with regions) | No: release builds have no `INTERNET` permission today, and adding one for this breaks the "everything stays on the device" promise. |
| Read the phone's holiday calendar (`READ_CALENDAR`) | No: the permission exposes the whole calendar, and it only works if the user subscribed to a holiday calendar. |
| Pub package (`world_holidays`, `country_holiday`) | No: none covers DE (with states), FR and NL offline; one is built on Google Calendar data. |
| **Own offline rules in Dart** | **Yes.** Fixed dates plus Easter-based ones (Gauss's algorithm) for the app's languages' countries, as pure functions with unit tests. |

- **Settings:** "Public holidays: Off / Germany / France / Netherlands / …", and for Germany
  the state (Bundesland), since several holidays only apply in some states. Off by default.
- **Behaviour:** the same choice as other exceptions (no reminders, or weekend schedule).
- **Preview:** the next three holidays under the setting, so the user can check the result.
- **Scope:** start with Germany (all 16 states), then France and the Netherlands. Other
  countries on request; the rules module is the only place to touch.

Order: 4a → 4b → 4c. 4a also prepares section 2's on/off switch and "stop for the day once the
goal is reached", which go through the same scheduler.

**4a–4c done** (branch `devtimmofto/reminder-schedule`). Differences from the plan above:

- "Use the weekend schedule" became **"Like a Sunday"**: Sunday's rule from the weekly schedule.
  "Weekend" is ambiguous when Saturday and Sunday differ, and Sunday matches how holidays are
  usually treated ("sonn- und feiertags").
- Days off and holiday settings apply immediately; the weekly schedule is saved with the
  Settings form's Save button, like the rest of the form.
- "Copy Monday to all workdays" is the edit sheet's "Also apply to" chips instead of a separate
  button.
- Holiday names are shown in the country's language to users of that language and in English
  to everyone else, rather than translated into every app language.
- Rules shipped: Germany with all 16 states (Assumption Day counts for all of Bavaria, though it
  only applies in its mostly Catholic municipalities), France (mainland and Alsace-Moselle), the
  Netherlands (Good Friday left out, since it isn't a general day off there).
- Saving settings now also refreshes the home countdown, which fixes it showing the old
  next-reminder time until the app was reopened.

## 5. Onboarding and the 1.4 release

An onboarding flow that sets up what matters when someone opens the app for the first time, after
an update, or after a long break. Together with section 4 this makes up release **1.4**.

Design sketches: [design/onboarding_first_run.svg](design/onboarding_first_run.svg) and
[design/onboarding_returning.svg](design/onboarding_returning.svg).

### When what is shown

| Situation | How it's recognised | Shown |
|---|---|---|
| First start | no `onboarding_version`, and not an update from 1.3 (also shown again if it was left halfway) | 7 steps: Welcome, Look, Daily goal, Habits, Reminders, Permissions, Done |
| Update from 1.3 | `hydration_next_reminder_at` exists (every 1.3 user who opened the app has it), no `onboarding_version`, no `app_last_opened_at` | "What's new in 1.4", then the Permissions step only if something is missing |
| Back after a long break | `app_last_opened_at` 30+ days ago | "Welcome back": what Android changed, permission fixes, "still your schedule?" |
| Any start with a missing permission | live check | banner on the home screen with a Fix button, no pop-up |

Skip is always possible. Skipping keeps the defaults (Material style following the system theme,
every day 08:00–22:00, 2,000 ml) and marks the flow as done; missing permissions then show up as the home banner.

### Research (2026-12-20)

- **App hibernation, Android 12+:** after a few months unused, Android resets the app's runtime
  permissions and stops its alarms. When the app is opened again it leaves hibernation, but it
  must reschedule its alarms itself, and the user must grant permissions again. Scheduling alarms
  doesn't count as use. Apps can send users to turn this off
  (`IntentCompat.createManageUnusedAppRestrictionsIntent`, status via
  `PackageManagerCompat.getUnusedAppRestrictionsStatus`).
- **Exact alarms, Android 14+:** `SCHEDULE_EXACT_ALARM` is no longer granted on fresh installs and
  isn't carried over by backup and restore. `USE_EXACT_ALARM` is only for alarm-clock and calendar
  apps, so it's not an option here. Check `canScheduleExactAlarms()` and send the user to the
  system page.
- **Notifications, Android 13+:** off by default until the app asks. Ask in context, from a
  button, with the reason next to it. After repeated denials Android stops showing the dialog, so
  the button must then open the system notification settings instead.
- **Onboarding guidance** (Android design guide, UX literature): explain each permission where it's
  needed, only ask for what you can explain, keep a visible skip, keep the walkthrough short.

### Checked against the code

1. **Bug, must ship in 1.4 either way:** `_scheduleBatch` always uses `exactAllowWhileIdle`. When
   exact alarms aren't allowed, the plugin throws `ExactAlarmPermissionException`
   (`checkCanScheduleExactAlarms`), so on Android 14+ a user who doesn't grant it gets no
   reminders and saving settings fails. Fix: check `canScheduleExactNotifications()` and fall back to
   `inexactAllowWhileIdle` (reminders may come a few minutes late), and catch scheduling errors.
2. **Gap after restore or hibernation:** `ensureScheduled()` trusts a stored next-reminder time in
   the future. After a restore to a new phone, or after hibernation, that time can be in the future
   while the OS has nothing scheduled. `pendingNotificationRequests()` can't detect this: it reads
   the plugin's own saved list, which survives both. Fix: re-register the batch from the stored
   time on every start (`reminderBatchKeepingNext`), so the countdown doesn't move.
3. `main()` calls `requestPermissions()` before `runApp` on every launch, without explanation.
   Onboarding replaces that, which also completes section 2's "don't ask for permissions on every
   launch" item.
4. The unused-app-restrictions status needs native code: a `MethodChannel` in `MainActivity.kt`
   using `androidx.core` (add the dependency explicitly).
5. Testing: only an Android 10 image is installed (the AVD named "API 36" uses the android-29
   image). Android 10 has no notification permission, no exact-alarm permission and no
   hibernation, so 1.4 needs an Android 14+ emulator image or a real phone.

### Habits step (added 2026-12-26)

A step after "Daily goal": **"Anything you'd like to cut down on?"** with one row each for
alcohol, sugary drinks and coffee, and three answers per row: **No** (default), **Drink less**,
**Stop**. The step is optional like every other one; skipping leaves all three on No. The Done
screen lists the choices, and Settings gets a "Habits" entry to change them later.

Any answer other than No turns on a **"Tip of the day" card** on the tab where that drink is
tracked: alcohol on the Alcohol tab, sugar on the Sugar tab, coffee on the Hydration tab (coffee is
logged there). The card shows one tip a day, matching the answer (cut-down tips for Drink less,
quitting tips for Stop), can be dismissed for the day, and disappears when the answer goes back
to No. Tips are short localized strings bundled with the app, no network.

Rules for the tips:

- Supportive, never shaming; informational only, not medical advice, like the rest of the app.
- **Alcohol, Stop:** the first tip, and a permanent line on the card, says that people who drink
  a lot every day should talk to a doctor before stopping, because stopping suddenly can be
  dangerous. The card links to the existing help sheet (`alcohol_help_sheet.dart`).
- **Coffee, Stop:** suggest cutting down gradually, since stopping at once often causes headaches.
- Examples: drink-free days, a glass of water between drinks, smaller glasses, tracking what
  you drink (alcohol); water or unsweetened tea instead of soft drinks, diluting juice (sugar);
  half-caf, no coffee after early afternoon (coffee).

New keys `habit_alcohol`, `habit_sugar`, `habit_coffee` (`none` / `less` / `stop`), documented in
DATA_PERSISTENCE.md. Tip selection (which tip on which day) is a pure function with unit tests.

### Implementation steps

- **5a. Scheduling robustness** (first, independent): **done.** Inexact fallback when exact alarms
  aren't allowed (also as a retry if scheduling throws), and the batch is re-registered from the
  stored time on every start. Checked on the Android 10 emulator: after a force-stop (which drops
  the app's alarms) Android had 0 alarms; opening the app restored all 24 with the countdown
  unchanged. The Android 14+ fallback still needs testing on a 14+ device.
- **5b. Permission layer:** **done.** `PermissionService` with status and request/open-settings
  for notifications, exact timing and unused-app restrictions (native channel in `MainActivity`);
  `permissionsProvider` rechecks on resume. Checked on the Android 10 emulator (channel answers
  `sdk=29`, `unavailable`). `requestPermissions()` stays in `main()` until 5c has the UI to ask
  from, otherwise new installs on Android 13+ could never allow notifications.
- **5c. Settings › Permissions card and home banner:** **done.** A Permissions section at the top
  of Settings (state of each, plus Health Connect sync) and a banner on Home while notifications
  are off. `requestPermissions()` is gone from `main()`, so nothing asks at startup any more.
  Checked on the Android 10 emulator: with notifications off in system settings the banner shows,
  Fix opens the app's notification page, and after turning them on the banner goes away on
  return. "Show introduction again" moved to 5d, since there's no introduction to show yet.
- **5d. First-run flow:** **done** with 6 steps (Habits comes with 5g), plus "Show introduction
  again" in Settings. First-run detection is the small `isFirstRun` rule (no `onboarding_version`,
  no `hydration_next_reminder_at`), checked in `main()`; 5e grows it into `decideOnboarding`.
  Checked on the Android 10 emulator after clearing app data: all steps, live theme switching,
  saved values, no introduction after a restart, and Settings showing values changed in the
  introduction. Planned as: a `PageView` with the 7 steps, saving through the existing notifiers
  (`settingsProvider.update` for goal, schedule and interval, the theme notifier for the look).
  The Look step (style with a mini preview of each, System / Light / Dark, device accent color,
  font) comes second and applies immediately, so the rest of the flow already uses it. It
  starts from the current setting; the accent-color switch is disabled outside the Material
  style, as in Settings. Only permission cards that exist on
  the running Android version are shown.
- **5e. Welcome back and What's new:** **done.** A pure `decideOnboarding(...)` (none / first run /
  what's new / welcome back) with unit tests, including the clock going backwards, replacing
  5d's `isFirstRun`. New key `app_last_opened_at` (epoch ms), written on every start and resume.
  It also closes 5d's gap: an introduction left halfway is shown again on the next start. Both
  short flows reuse the introduction's Reminders, Permissions and Done steps; Permissions is
  skipped when nothing is missing. The sketch's "a vacation that ended while you were away was
  removed" line was left out. Checked on the Android 10 emulator with edited prefs: a faked 1.3
  user gets What's new once (both buttons), 94 days away shows Welcome back with the right
  schedule and "Change", a last start in the future shows nothing, and an introduction killed
  halfway comes back. Interval chips now use a short "min" label.
- **5g. Habits step and tip cards:** **done.** The step after Daily goal (also in "What's new",
  after Reminders), Settings › Habits, the Done summary, and the tip cards on the Alcohol, Sugar and
  Hydration tabs, with 10 tips per drink and answer in all four languages. Tips run in order
  from the day the answer was chosen, so "Alcohol: Stop" starts with its safety tip; its card
  always shows the safety line and a "Get help" button for the help sheet. Keys `habit_<drink>`,
  `habit_<drink>_since`, `habit_<drink>_tip_hidden_on`. Checked on the Android 10 emulator: the
  answers save, the Done summary lists them, the coffee and alcohol cards show the right first
  tip, Get help opens the sheet, hiding lasts the day, and a change in Settings shows the sugar
  card right away.
- **5f. Release 1.4:** **released** as `1.4.0+13` (built with `scripts/build_release.sh`, releases
  on Codeberg and GitHub). **Still open:** testing on Android 14+ (permissions, the inexact-alarm
  fallback, Do Not Disturb, hibernation via the adb commands in the hibernation docs) was skipped
  for this release; only the Android 10 emulator was used. Do it before 1.4.1.

## Open decisions

| Decision | Options | Default if not changed |
|---|---|---|
| Backup policy (security #2) | (a) keep Google cloud backup but block `adb backup`, (b) exclude all app data from backups, (c) leave as is | (a) |
| Alarm mode | every reminder as an alarm, or only after an ignored reminder | user picks in Settings; default "only after ignored" |
| Notification options | the five listed in section 2 | all five |
| Overnight windows (e.g. 22:00–06:00 night shift) | support now, or later | later (still a same-day window) |
| Schedule interval | one global interval, or per day | global |
| Windows per day | one, or several (morning + afternoon) | one |
| Name in the UI | "Reminder schedule" or "Work mode" | "Reminder schedule", with "Workdays" as a preset |
| Vacation / holiday behaviour | no reminders, or like a Sunday | no reminders, changeable per exception (decided, shipped in section 4) |
| Holiday countries | which countries' rules to ship first | Germany (with states), then France and the Netherlands |
| Welcome-back threshold | 30 / 60 / 90 days away | 30 days |
| What's new for 1.3 users | show once, or not at all | show once |
| Daily-goal step | in onboarding, or Settings only | in onboarding, 2,000 ml default, no weight-based formula (no medical claims) |
| "Keep reminders running" card | ask in onboarding, or Settings only | optional card in onboarding and Settings |
| Habits step drinks | alcohol only, or more | alcohol, sugary drinks and coffee (decided) |
| Habits answers | yes/no, or No / Drink less / Stop | No / Drink less / Stop (decided) |
| Where tips appear | tab card, notification, inside water reminders | tab card only (decided); notifications maybe later |
| Number of tips | how many per drink and answer | 10 each, so a tip repeats every 10 days (decided, shipped in 5g) |
