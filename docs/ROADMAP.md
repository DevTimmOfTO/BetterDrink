# Roadmap: security fixes and notification work

Status: **in progress**. Security #1–#6 and section 4 are done; everything else is planned (sections 1–3 written 2026-11-30,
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
- **Don't ask for permissions on every launch**; ask once and offer a button in Settings.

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
| Vacation / holiday behaviour | no reminders, or weekend schedule | no reminders, changeable per exception |
| Holiday countries | which countries' rules to ship first | Germany (with states), then France and the Netherlands |
