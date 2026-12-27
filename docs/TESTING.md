# Testing

```bash
flutter test                                       # everything
flutter test test/alcohol_calculator_test.dart      # one file
```

## What's covered

`test/` has one test file per pure-logic module, plus one widget test:

| Test file | Covers |
|---|---|
| `alcohol_calculator_test.dart` | Widmark BAC math (`lib/services/alcohol_calculator.dart`) |
| `sugar_calculator_test.dart` | Grams-of-sugar math (`lib/services/sugar_calculator.dart`) |
| `reminder_scheduler_test.dart` | Reminder time-window math, one window and per-day windows (`lib/services/reminder_scheduler.dart`) |
| `day_plan_test.dart` | Which rule applies to a date: day off, holiday, weekly schedule (`lib/services/day_plan.dart`) |
| `public_holidays_test.dart` | Easter and holiday rules for DE (with states), FR, NL (`lib/services/public_holidays.dart`) |
| `reminder_schedule_test.dart` | `WeeklySchedule` presets and JSON, `DayOff` ranges, `HolidaySettings` (`lib/models/reminder_schedule.dart`) |
| `habit_tips_test.dart` | Tip of the day (`lib/services/habit_tips.dart`): one tip per day from the day the answer was chosen, wrapping, daylight saving, clock set back; when the card shows or is hidden for the day; what a new answer resets. Also checks every tip list has 10 distinct tips in every language |
| `onboarding_rules_test.dart` | Which introduction shows (`decideOnboarding`): fresh install, introduction left halfway, update from 1.3 ("What's new"), 30+ days away ("Welcome back"), the clock set back; plus `daysAway` (`lib/services/onboarding_rules.dart`) |
| `permission_rules_test.dart` | Turning plugin/channel answers into permission states per Android version, when asking opens settings (`lib/services/permission_rules.dart`) |
| `settings_service_test.dart` | Carrying the old single window over, corrupt data, dropping past days off |
| `achievement_rules_test.dart` | Achievement unlock thresholds (`lib/services/achievement_rules.dart`) |
| `history_aggregator_test.dart` | Day-bucketing and gap-filling for trend charts (`lib/services/history_aggregator.dart`) |
| `date_key_test.dart` | `YYYY-MM-DD` key formatting (`lib/services/date_key.dart`) |
| `streak_code_test.dart` | Streak-share code encode/decode round-trip and import validation (`lib/services/streak_code.dart`) |
| `json_list_test.dart` | Per-entry decoding of stored lists that skips corrupt entries (`lib/services/json_list.dart`) |
| `app_theme_test.dart` | App style parsing and per-style theme building (`lib/theme/app_theme.dart`) |
| `leaderboard_service_test.dart` | Streak advance/reset/gap logic |
| `widget_test.dart` | Smoke test that the app boots and renders |

All of the above except `leaderboard_service_test.dart`, `settings_service_test.dart` and
`widget_test.dart` test **free
functions with no Flutter or plugin bindings** — no `WidgetTester`, no mocked
`SharedPreferences`, no `flutter_local_notifications` stub. That's a deliberate architectural
choice (see [ARCHITECTURE.md](ARCHITECTURE.md)): logic that doesn't strictly need persistence or
Flutter is pulled out into standalone functions specifically so it can be tested this directly.
`leaderboard_service_test.dart` and `settings_service_test.dart` are the exceptions that touch a
service — they work because `shared_preferences`' in-memory test backend
(`SharedPreferences.setMockInitialValues`) is enough to exercise them without a real device.

## Adding a test for new pure logic

If you're adding business logic that doesn't need `shared_preferences` or a `BuildContext`, write
it as a free function (or a handful of them) in `lib/services/`, the way `alcohol_calculator.dart`
and `reminder_scheduler.dart` do, and give it a matching `test/xxx_test.dart`. Rule of thumb:
if a function's signature is just plain Dart types in, plain Dart types out, it belongs in a
testable free function rather than buried inside a service method or a provider.

For a new pure-logic file, mirror an existing test's structure — e.g. `date_key_test.dart` for the
simplest possible example, or `history_aggregator_test.dart` for one that covers several related
functions and edge cases (empty input, exact boundary values, missing days).

## What isn't covered, and why

Screens, widgets, providers, and most of `services/` (the `shared_preferences`-touching CRUD
methods, `NotificationService`, `HealthConnectService`) have no automated tests. These are thin
wrappers around Flutter/plugin APIs and device state that are impractical to unit test
meaningfully without a real device or heavy mocking, and the project has chosen to keep the pure
logic underneath them well-tested instead. If you add non-trivial *logic* to one of these layers
(not just plumbing), consider whether it can be extracted into a pure function first.

Before opening a PR, also see [CONTRIBUTING.md](CONTRIBUTING.md)'s checklist — `flutter analyze`
and `flutter test` both need to pass, and for UI changes the app should actually be run and
exercised on a device/emulator (test suites verify logic, not that a screen looks or feels right).
