# Data persistence

BetterDrink has no backend — every piece of state lives in `shared_preferences` on-device,
written and read by the singleton `services/` classes described in
[ARCHITECTURE.md](ARCHITECTURE.md). This is the full key inventory, grouped by owning service, so
you can tell at a glance what a given service actually persists and what would need a migration if
its shape changed.

Entry lists are stored as `List<String>` where each string is one JSON-encoded model
(`jsonEncode(entry.toJson())`); this keeps each entry decodable independently, at the cost of
re-encoding the whole list on every write. Lists are read through `decodeJsonList`
(`lib/services/json_list.dart`), which skips an entry that doesn't decode instead of failing the
whole list; the skipped entry is dropped on the list's next save. If a model's `fromJson` changes
shape, keep it able to read the old shape, or old entries will be silently dropped.

## `HydrationService` — `lib/services/hydration_service.dart`

| Key | Type | Holds |
|---|---|---|
| `hydration_entries` | `List<String>` (JSON `WaterEntry`) | Logged water/coffee/tea entries, retained 30 days |
| `hydration_last_reset_date` | `String` (`YYYY-MM-DD`) | Last date the goal-hit check ran, so it only fires once per day |
| `hydration_next_reminder_at` | `int` (epoch ms) | Next scheduled reminder, drives the countdown ring |
| `settings_goal_hit_days` | `int` | Lifetime count of days the daily goal was hit — feeds achievements |
| `hydration_total_drinks_logged` | `int` | Lifetime count of drinks logged — feeds achievements |
| `hydration_today_ml` *(legacy)* | `int` | Pre-#1 single cumulative total; migrated into a synthetic entry on first load after upgrade, then removed |
| `hydration_history` *(legacy)* | `String` (JSON map, day → ml) | Pre-#1 day-bucketed history with no per-entry detail; migrated the same way |

`WaterEntry.kind` is stored via `BeverageKind.storageKey` (`'water'`/`'coffee'`/`'tea'`), a value
kept deliberately separate from the enum's `name` so renaming an enum member can't silently orphan
stored entries — see `BeverageKind.fromStorageKey`, which falls back to `water` for entries logged
before drink kinds existed at all (no key present).

## `AlcoholService` — `lib/services/alcohol_service.dart`

| Key | Type | Holds |
|---|---|---|
| `alcohol_drinks` | `List<String>` (JSON `DrinkEntry`) | Logged alcoholic drinks, retained 30 days |
| `alcohol_profile_sex` | `int` (`Sex` enum index) | BAC-estimate profile |
| `alcohol_profile_age` | `int` | BAC-estimate profile |
| `alcohol_profile_weight_kg` | `double` | BAC-estimate profile |

## `SugarService` — `lib/services/sugar_service.dart`

| Key | Type | Holds |
|---|---|---|
| `sugar_drinks` | `List<String>` (JSON `SugarEntry`) | Logged sugary drinks, retained 30 days |

## `LeaderboardService` — `lib/services/leaderboard_service.dart`

| Key | Type | Holds |
|---|---|---|
| `streak_current` | `int` | Current consecutive-day streak |
| `streak_best` | `int` | Best streak ever recorded |
| `streak_last_date` | `String` (`YYYY-MM-DD`) | Last date a drink was logged, used to detect same-day/consecutive-day/gap |

Unlike every other service, `LeaderboardService` caches these in mutable instance fields rather
than reading `shared_preferences` fresh on every call — see ARCHITECTURE.md for why that matters
for the notification background isolate.

## `AchievementService` — `lib/services/achievement_service.dart`

| Key | Type | Holds |
|---|---|---|
| `achievements_unlocked` | `List<String>` (`AchievementId.name`) | Which achievements have been unlocked |

Renaming an `AchievementId` enum value changes its storage key — old installs with that value
already unlocked would silently lose it. Add new achievements as new enum values; don't rename
existing ones.

## `SettingsService` — `lib/services/settings_service.dart`

| Key | Type | Holds |
|---|---|---|
| `settings_interval_minutes` | `int` | Reminder interval |
| `reminder_schedule` | `String` (JSON list of 7 `DaySchedule`, Monday first) | Per weekday: `enabled`, `start`, `end` (minutes since midnight, `start < end`). Missing or corrupt: built from the legacy window below, every day on |
| `reminder_days_off` | `List<String>` (one JSON `DayOff` per entry) | Vacations, pauses and single days off: `id`, `start`/`end` (`YYYY-MM-DD`, inclusive), `kind` (`pause`/`vacation`), `behavior` (`noReminders`/`sundaySchedule`). Decoded entry by entry; ones that ended before today are dropped on load |
| `reminder_holidays` | `String` (JSON `HolidaySettings`) | `enabled`, `country` (`germany`/`france`/`netherlands`), `region` (e.g. `BY`, or `null`), `behavior`. Missing or corrupt: off |
| `settings_active_start_minutes` | `int` | **Legacy** (before the weekly schedule): the single active-hours window start. Only read to build `reminder_schedule` when that's missing; never written, left in place for downgrades |
| `settings_active_end_minutes` | `int` | **Legacy**: the matching window end |
| `settings_message` | `String?` | Custom reminder notification body; absent means use the localized default |
| `settings_daily_goal_ml` | `int` | Daily hydration goal |
| `settings_show_on_lock_screen` | `bool` | Whether reminders show on a secure lock screen (default `true`); `false` schedules them with `secret` visibility |

## `ThemeService` — `lib/services/theme_service.dart`

| Key | Type | Holds |
|---|---|---|
| `theme_style` | `String` | App style: `material`, `cupertino` or `glassDeck`; absent/unknown means `material` |
| `theme_mode` | `String` | `system`, `light` or `dark` (`ThemeMode.name`); absent/unknown means `system` |
| `theme_use_dynamic_color` | `bool` | Whether to use Material You dynamic color |
| `theme_font_family` | `String?` | Android system font family override; absent means Roboto |

## `HealthConnectService` — `lib/services/health_connect_service.dart`

| Key | Type | Holds |
|---|---|---|
| `health_connect_sync_enabled` | `bool` | Whether logged water entries mirror to Google Health Connect |

Only the opt-in flag is stored here — Health Connect itself is the source of truth for the synced
records once written; this app never reads them back.

## `FriendsService` — `lib/services/friends_service.dart`

| Key | Type | Holds |
|---|---|---|
| `friends_snapshots` | `List<String>` (JSON `FriendSnapshot`) | Imported friend streak snapshots (point-in-time, pasted in manually) |
| `friends_own_display_name` | `String` | Name shown to friends who import a code exported from this device |

Snapshots and streak-share codes never touch a network — see `lib/services/streak_code.dart` for
the base64/JSON encoding used to pack a streak into a copy-pasteable string.

## `OnboardingService` — `lib/services/onboarding_service.dart`

| Key | Type | Holds |
|---|---|---|
| `onboarding_version` | `int` | Version of the introduction last finished or skipped, or of "What's new" once shown (`currentOnboardingVersion`); absent until then |
| `app_last_opened_at` | `int` (epoch ms) | When the app was last started or brought to the foreground; drives "Welcome back". Absent before 1.4 |

`OnboardingService.start()` reads both, plus `hydration_next_reminder_at` (see `HydrationService`):
every 1.3 user who opened the app has it, so an install with a stored reminder but no
`app_last_opened_at` is an update from 1.3 and gets "What's new" instead of the full introduction.
It runs in `main()` before anything schedules reminders, since that writes the key, and then
records the start in `app_last_opened_at`.

## `HabitsService` — `lib/services/habits_service.dart`

Three keys per drink, where `<drink>` is `alcohol`, `sugar` or `coffee` (`HabitDrink`). All are
removed while the answer is "No".

| Key | Type | Holds |
|---|---|---|
| `habit_<drink>` | `String` | `less` or `stop` (`HabitGoal`); absent means `none` |
| `habit_<drink>_since` | `String` (`YYYY-MM-DD`) | Day the answer was chosen; the tip of the day counts from here |
| `habit_<drink>_tip_hidden_on` | `String` (`YYYY-MM-DD`) | Day the tip card was hidden; it's back the next day |

## `PermissionService` — `lib/services/permission_service.dart`

| Key | Type | Holds |
|---|---|---|
| `permission_notification_denials` | `int` | How often in a row the notification permission dialog was denied; reset to 0 once granted. From 2 on, asking opens the system settings page instead, since Android stops showing the dialog |

The permissions themselves aren't stored: Android is the source of truth, and they're rechecked
on every resume.

## Backups

Everything above lives in shared preferences, which is the only thing Android backs up
(`android/app/src/main/res/xml/`):

- **Google cloud backup**: only when it's end-to-end encrypted, which needs a screen lock.
- **Device-to-device transfer** to a new phone: included.
- **`adb backup`**: excluded. Android 12+ already skips app data for apps targeting API 31+;
  `backup_rules.xml` excludes it on Android 9–11. Android 8.x ignores those rules, so `adb backup`
  can still copy the data there. On Android 12+ the automatic exclusion doesn't apply to debuggable
  builds.

`data_extraction_rules.xml` covers Android 12+, `backup_rules.xml` Android 11 and older. Keep
both in sync when adding storage outside shared preferences (files, databases), since anything
not listed there isn't backed up at all.

## Adding a new persisted field

1. Add the field to the relevant model, with `toJson`/`fromJson` support.
2. Add a `_keyXxx` constant and load/save logic in the owning service. Give old installs a sane
   default via `?? SomeDefault` on read, the way every existing service does — there's no schema
   migration mechanism beyond the ad hoc one `HydrationService` uses for its pre-#1 legacy keys.
3. If the field affects an already-encoded JSON blob (an entry inside a list), decoding old JSON
   that lacks the new field must not throw — either make it nullable or give `fromJson` a fallback.
