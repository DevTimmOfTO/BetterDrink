// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navHydration => 'Hydration';

  @override
  String get navSugar => 'Sugar';

  @override
  String get navAlcohol => 'Alcohol';

  @override
  String get navLeaderboard => 'Leaderboard';

  @override
  String get navSettings => 'Settings';

  @override
  String get homeAppBarTitle => 'BetterDrink';

  @override
  String get homeReminderDue => 'reminder due';

  @override
  String get homeUntilNextReminder => 'until next reminder';

  @override
  String get homeNow => 'Now';

  @override
  String homeTodayMl(int ml) {
    return '$ml ml today';
  }

  @override
  String homeTodayPouredNote(int ml) {
    return 'from $ml ml of drinks';
  }

  @override
  String homeAchievementUnlocked(String titles) {
    return 'Achievement unlocked: $titles';
  }

  @override
  String get trends => 'Trends';

  @override
  String get noTrendDataYet =>
      'No data yet — log a few days to see your trend.';

  @override
  String get cancel => 'Cancel';

  @override
  String get add => 'Add';

  @override
  String get save => 'Save';

  @override
  String get mlUnit => 'ml';

  @override
  String get customButton => 'Custom';

  @override
  String addBeverageDialogTitle(String beverage) {
    return 'Add $beverage';
  }

  @override
  String get addWaterHint => 'e.g. 330';

  @override
  String get editWaterDialogTitle => 'Edit amount';

  @override
  String get noWaterLoggedYet => 'No drinks logged yet.';

  @override
  String mlAmount(int ml) {
    return '$ml ml';
  }

  @override
  String get beverageWater => 'Water';

  @override
  String get beverageCoffee => 'Coffee';

  @override
  String get beverageTea => 'Tea';

  @override
  String beverageCreditedNote(int ml) {
    return '$ml ml credited';
  }

  @override
  String beverageFactorNoteCoffee(int percent) {
    return 'Coffee counts as $percent% fluid — caffeine is mildly diuretic.';
  }

  @override
  String beverageFactorNoteTea(int percent) {
    return 'Black and green tea count as $percent% fluid — log herbal or fruit tea as water.';
  }

  @override
  String beverageHistorySubtitle(String beverage, String relTime) {
    return '$beverage · $relTime';
  }

  @override
  String get servingEspresso => 'Espresso';

  @override
  String get servingCup => 'Cup';

  @override
  String get servingMug => 'Mug';

  @override
  String get servingPot => 'Pot';

  @override
  String get servingGlass => 'Glass';

  @override
  String get servingBottle => 'Bottle';

  @override
  String get servingLargeBottle => 'Large bottle';

  @override
  String get alcoholTabTitle => 'Alcohol';

  @override
  String get getHelpTooltip => 'Get help';

  @override
  String get alcoholWarningBanner =>
      'Alcohol is a drug. It can be addictive and harmful to your health. Tap the help icon above if you\'d like support.';

  @override
  String get bacSoberLabel => '0.0‰ · sober';

  @override
  String get bacSoberHint => 'Log a drink below to start tracking.';

  @override
  String bacUntilZero(String bac) {
    return '$bac‰ · until 0.0‰';
  }

  @override
  String get bacDisclaimer =>
      'Estimate only — not medical advice. Never drive on alcohol.';

  @override
  String get logADrink => 'Log a drink';

  @override
  String get historyTitle => 'History';

  @override
  String get customDrinkButton => 'Custom drink';

  @override
  String get customDrinkDialogTitle => 'Custom drink';

  @override
  String get customDrinkNameHint => 'e.g. IPA';

  @override
  String get volumeHint => 'Volume';

  @override
  String get abvSuffix => '% ABV';

  @override
  String get abvHint => 'Alcohol strength';

  @override
  String get defaultDrinkName => 'Drink';

  @override
  String get drinkBeer => 'Beer';

  @override
  String get drinkSmallBeer => 'Small beer';

  @override
  String get drinkWine => 'Wine';

  @override
  String get drinkSparklingWine => 'Sparkling wine';

  @override
  String get drinkShotSpirit => 'Shot / spirit';

  @override
  String get drinkMixedDrink => 'Mixed drink';

  @override
  String get drinkCocktail => 'Cocktail';

  @override
  String get sugarTabTitle => 'Sugar';

  @override
  String sugarTodayGrams(String g) {
    return '$g g sugar today';
  }

  @override
  String sugarLimitWarning(String limit) {
    return 'You\'ve passed the WHO-recommended daily sugar limit of $limit g.';
  }

  @override
  String get logASugarDrink => 'Log a sugary drink';

  @override
  String get customSugarDrinkButton => 'Custom drink';

  @override
  String get customSugarDrinkDialogTitle => 'Custom drink';

  @override
  String get customSugarDrinkNameHint => 'e.g. Iced coffee';

  @override
  String get sugarPer100mlSuffix => 'g/100ml';

  @override
  String get sugarPer100mlHint => 'Sugar content';

  @override
  String get noSugarDrinksLoggedYet => 'No sugary drinks logged yet.';

  @override
  String sugarHistorySubtitle(
    String volumeMl,
    String sugarPer100ml,
    String relTime,
  ) {
    return '$volumeMl ml · $sugarPer100ml g/100ml · $relTime';
  }

  @override
  String get drinkCola => 'Cola';

  @override
  String get drinkLemonade => 'Lemonade';

  @override
  String get drinkEnergyDrink => 'Energy drink';

  @override
  String get drinkOrangeJuice => 'Orange juice';

  @override
  String get drinkIcedTea => 'Iced tea';

  @override
  String get drinkSportsDrink => 'Sports drink';

  @override
  String get helpSheetTitle => 'Need support?';

  @override
  String get helpSheetIntro =>
      'If drinking feels hard to control, you\'re not alone — these are a few starting points. If you\'re in immediate danger, contact local emergency services.';

  @override
  String get copyLinkTooltip => 'Copy link';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get resourceAaDetail => 'Peer support meetings worldwide';

  @override
  String get resourceSamhsaDetail =>
      'Free, confidential, 24/7 — 1-800-662-4357';

  @override
  String get resourceDhsDetail => 'Addiction counselling and info';

  @override
  String get noDrinksLoggedYet => 'No drinks logged yet.';

  @override
  String drinkHistorySubtitle(
    String volumeMl,
    String abvPercent,
    String relTime,
  ) {
    return '$volumeMl ml · $abvPercent% · $relTime';
  }

  @override
  String get relativeTimeJustNow => 'just now';

  @override
  String relativeTimeMinutesAgo(int m) {
    return '${m}m ago';
  }

  @override
  String relativeTimeHoursAgo(int h) {
    return '${h}h ago';
  }

  @override
  String get achievementStreak3Title => '3-day streak';

  @override
  String get achievementStreak3Desc => 'Log a drink on 3 days in a row.';

  @override
  String get achievementStreak7Title => '7-day streak';

  @override
  String get achievementStreak7Desc => 'Log a drink on 7 days in a row.';

  @override
  String get achievementStreak30Title => '30-day streak';

  @override
  String get achievementStreak30Desc => 'Log a drink on 30 days in a row.';

  @override
  String get achievementGoalHit5Title => 'Goal getter';

  @override
  String get achievementGoalHit5Desc =>
      'Hit your daily hydration goal 5 times.';

  @override
  String get achievementGoalHit30Title => 'Goal master';

  @override
  String get achievementGoalHit30Desc =>
      'Hit your daily hydration goal 30 times.';

  @override
  String get achievementDrinksLogged50Title => 'Well hydrated';

  @override
  String get achievementDrinksLogged50Desc => 'Log 50 drinks in total.';

  @override
  String get leaderboardTitle => 'Leaderboard';

  @override
  String get shareStreakTooltip => 'Share your streak';

  @override
  String get addFriendTooltip => 'Add a friend';

  @override
  String get yourStreaks => 'Your streaks';

  @override
  String get currentStreakLabel => 'Current streak';

  @override
  String get bestStreakLabel => 'Best streak';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '$n day',
    );
    return '$_temp0';
  }

  @override
  String get achievementsTitle => 'Achievements';

  @override
  String get friendsTitle => 'Friends';

  @override
  String get friendsDescription =>
      'Compare streaks by sharing a code — nothing here syncs automatically, so re-share to refresh.';

  @override
  String get noFriendsImportedYet => 'No friends imported yet.';

  @override
  String friendSubtitle(int current, int best, String importedRel) {
    return 'current: $current · best: $best · imported $importedRel';
  }

  @override
  String get exportSheetTitle => 'Share your streak';

  @override
  String get exportSheetDescription =>
      'Generates a text code you can send a friend through any app. Nothing leaves this device unless you share it yourself.';

  @override
  String get yourNameLabel => 'Your name';

  @override
  String get copyCodeTooltip => 'Copy code';

  @override
  String get codeCopiedSnackbar => 'Code copied';

  @override
  String get importSheetTitle => 'Add a friend';

  @override
  String get importSheetDescription =>
      'Paste the code a friend shared with you.';

  @override
  String get pasteCodeHint => 'Paste code here';

  @override
  String get invalidCodeError =>
      'That code doesn\'t look right — check it and try again.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get reminderIntervalTitle => 'Reminder interval';

  @override
  String get reminderIntervalChangeNote => 'This will change soon.';

  @override
  String get minutesUnit => 'minutes';

  @override
  String get intervalHint => 'e.g. 45';

  @override
  String get fromLabel => 'From';

  @override
  String get untilLabel => 'Until';

  @override
  String get dailyGoalTitle => 'Daily hydration goal';

  @override
  String get dailyGoalDescription =>
      'Used to track goal-hit achievements on the Leaderboard tab.';

  @override
  String get dailyGoalHint => 'e.g. 2000 (500-10000)';

  @override
  String get notificationMessageTitle => 'Notification message';

  @override
  String get showOnLockScreenTitle => 'Show on lock screen';

  @override
  String get showOnLockScreenDescription =>
      'When off, reminders and their \"Drank it\" button only appear once the phone is unlocked.';

  @override
  String get alcoholProfileTitle => 'Alcohol profile';

  @override
  String get alcoholProfileDescription =>
      'Used only to personalize the blood-alcohol estimate on the Alcohol tab — it never leaves your device.';

  @override
  String get maleLabel => 'Male';

  @override
  String get femaleLabel => 'Female';

  @override
  String get otherLabel => 'Other';

  @override
  String get sexLabel => 'Sex';

  @override
  String get ageLabel => 'Age';

  @override
  String get yearsUnit => 'years';

  @override
  String get weightLabel => 'Weight';

  @override
  String get kgUnit => 'kg';

  @override
  String get appearanceTitle => 'Appearance';

  @override
  String get themeModeTitle => 'Theme';

  @override
  String get themeModeSystem => 'System';

  @override
  String get themeModeLight => 'Light';

  @override
  String get themeModeDark => 'Dark';

  @override
  String get useDynamicColorTitle => 'Use device accent color';

  @override
  String get useDynamicColorDescription =>
      'Theme the app from your wallpaper\'s accent color (Android 12+) instead of the built-in teal.';

  @override
  String get appStyleTitle => 'App style';

  @override
  String get appStyleMaterial => 'Material';

  @override
  String get appStyleCupertino => 'Cupertino';

  @override
  String get appStyleGlassDeck => 'Glass Deck';

  @override
  String get appStyleMaterialDescription =>
      'The original look: large rounded cards that can follow your device\'s accent color.';

  @override
  String get appStyleCupertinoDescription =>
      'Clean and flat, inspired by iOS: grey grouped background, white cards and blue accents.';

  @override
  String get appStyleGlassDeckDescription =>
      'Warm hardware look: cream deck, tinted cards with soft shadows, tactile buttons and a color stripe.';

  @override
  String get useDynamicColorUnavailable =>
      'Only available with the Material style. The other styles use their own fixed colors.';

  @override
  String get fontFamilyTitle => 'Font';

  @override
  String get fontFamilyDefault => 'Default';

  @override
  String get fontFamilySerif => 'Serif';

  @override
  String get fontFamilyCondensed => 'Condensed';

  @override
  String get fontFamilyMonospace => 'Monospace';

  @override
  String get healthConnectTitle => 'Health Connect';

  @override
  String get healthConnectDescription =>
      'Automatically write logged drinks to Google Health Connect as Hydration records.';

  @override
  String get healthConnectSyncTitle => 'Sync drinks to Health Connect';

  @override
  String get healthConnectNeedsInstallMessage =>
      'Health Connect isn\'t installed or needs an update. Install/update it, then try again.';

  @override
  String get healthConnectPermissionDeniedMessage =>
      'Health Connect permission was denied.';

  @override
  String get settingsSaved => 'Settings saved';

  @override
  String get errorEnterInterval => 'Enter a reminder interval in minutes';

  @override
  String get errorActiveWindowOrder =>
      'Active start time must be before end time';

  @override
  String errorDailyGoalRange(int min, int max) {
    return 'Enter a daily hydration goal between $min and $max ml';
  }

  @override
  String get errorAgeWeight => 'Enter a valid age and weight';

  @override
  String get importFromHealthConnect => 'Import from Health Connect';

  @override
  String get importFromHealthConnectDescription =>
      'Load your weight from Google Health Connect to personalize your BAC estimate.';

  @override
  String get healthConnectProfileImportSuccess =>
      'Profile imported from Health Connect';

  @override
  String get healthConnectProfileImportFailed =>
      'Failed to import profile from Health Connect';

  @override
  String get healthConnectProfileNoData =>
      'No profile data available in Health Connect';

  @override
  String get import => 'Import';

  @override
  String get notificationTitle => 'Stay hydrated 💧';

  @override
  String get notificationDefaultMessage => 'Time to drink some water 💧';

  @override
  String get notificationActionLabel => 'Drank it 💧';

  @override
  String get notificationChannelDescription => 'Reminders to drink water';

  @override
  String get scheduleTitle => 'Reminder schedule';

  @override
  String get scheduleDescription =>
      'Reminders only come on the days and hours you pick.';

  @override
  String get schedulePresetEveryDay => 'Every day';

  @override
  String get schedulePresetWorkdays => 'Workdays';

  @override
  String get schedulePresetWeekend => 'Weekend';

  @override
  String scheduleRemindersPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reminders',
      one: '1 reminder',
    );
    return '$_temp0';
  }

  @override
  String get scheduleNoReminders => 'No reminders';

  @override
  String get scheduleAlsoApplyTo => 'Also apply to';

  @override
  String schedulePreview(int count, int interval) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reminders a day',
      one: '1 reminder a day',
    );
    return '$_temp0, every $interval min';
  }

  @override
  String get done => 'Done';

  @override
  String get daysOffTitle => 'Days off';

  @override
  String get pauseRemindersButton => 'Pause reminders…';

  @override
  String get pauseSheetTitle => 'Pause reminders';

  @override
  String get pauseJustToday => 'Just today';

  @override
  String get pauseJustTodaySubtitle => 'Back tomorrow';

  @override
  String get pauseUntilDate => 'Until a date';

  @override
  String get pauseUntilDateSubtitle => 'Pick the day reminders come back';

  @override
  String get pauseVacation => 'Vacation';

  @override
  String get pauseVacationSubtitle => 'From – until, ends by itself';

  @override
  String get pauseBackOnLabel => 'Back on';

  @override
  String get onTheseDaysLabel => 'On these days';

  @override
  String get behaviorNoReminders => 'No reminders';

  @override
  String get behaviorSundaySchedule => 'Like a Sunday';

  @override
  String pauseSummary(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days off',
      one: '1 day off',
    );
    return '$_temp0 · back $date';
  }

  @override
  String get dayOffKindVacation => 'Vacation';

  @override
  String get dayOffKindSingle => 'Day off';

  @override
  String get dayOffKindPause => 'Paused';

  @override
  String get removeTooltip => 'Remove';

  @override
  String get daysOffHint =>
      'Days off and holidays come before the weekly schedule. Past days off are removed automatically.';

  @override
  String get publicHolidaysTitle => 'Public holidays';

  @override
  String get holidaysSkipToggle => 'Take public holidays into account';

  @override
  String get holidaysCountryLabel => 'Country';

  @override
  String get holidaysRegionLabel => 'Region';

  @override
  String get holidaysRegionNone => 'Nationwide holidays only';

  @override
  String get countryGermany => 'Germany';

  @override
  String get countryFrance => 'France';

  @override
  String get countryNetherlands => 'Netherlands';

  @override
  String get onHolidaysLabel => 'On holidays';

  @override
  String get nextHolidaysTitle => 'Next holidays';

  @override
  String get holidayRegionalBadge => 'Only some regions';

  @override
  String get holidaysOfflineNote =>
      'Worked out on your phone. No internet connection, nothing is sent anywhere.';

  @override
  String get holidaysOff => 'Off';

  @override
  String holidaysNext(String date, String name) {
    return 'Next: $date $name';
  }

  @override
  String get holidaySettingsLink => 'Holiday settings';

  @override
  String get homeNextReminder => 'next reminder';

  @override
  String get homeNoRemindersPlanned => 'no reminders planned';

  @override
  String get homeStatusWeekdayOff => 'No reminders today';

  @override
  String homeStatusVacation(String date) {
    return 'On vacation until $date';
  }

  @override
  String get homeStatusPausedToday => 'Reminders paused today';

  @override
  String homeStatusPausedUntil(String date) {
    return 'Reminders paused until $date';
  }

  @override
  String get homeStatusDayOff => 'Day off today';

  @override
  String homeStatusHoliday(String name) {
    return '$name · public holiday';
  }

  @override
  String get homeEndDayOffNow => 'End now';

  @override
  String get permissionsTitle => 'Permissions';

  @override
  String get permissionsDescription =>
      'What reminders need from Android. Rechecked every time you come back to the app.';

  @override
  String get permissionNotificationsTitle => 'Notifications';

  @override
  String get permissionNotificationsDescription =>
      'Needed to show reminders at all.';

  @override
  String get permissionExactTimingTitle => 'Exact timing';

  @override
  String get permissionExactTimingDescription =>
      'So reminders come on time. Without it, Android may deliver them late.';

  @override
  String get permissionKeepRunningTitle => 'Keep reminders running';

  @override
  String get permissionKeepRunningDescription =>
      'Android pauses apps you don\'t open for months, and their reminders with them. Turn that off for BetterDrink.';

  @override
  String get permissionHealthConnectDescription =>
      'Writes logged water to Health Connect. Turn it on or off in the Health Connect section.';

  @override
  String get permissionStatusAllowed => 'Allowed';

  @override
  String get permissionStatusOff => 'Off';

  @override
  String get permissionStatusOn => 'On';

  @override
  String get permissionStatusNeverPaused => 'Never paused';

  @override
  String get permissionStatusMayBePaused => 'May be paused';

  @override
  String get permissionAllow => 'Allow';

  @override
  String get permissionOpenSettings => 'Open settings';

  @override
  String get permissionNotificationsStillOff => 'Notifications are still off.';

  @override
  String get homeRemindersBlockedTitle => 'Reminders can\'t reach you';

  @override
  String get homeRemindersBlockedBody => 'Notifications are turned off.';

  @override
  String get homeRemindersBlockedFix => 'Fix';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingGetStarted => 'Get started';

  @override
  String get onboardingStart => 'Start';

  @override
  String get onboardingWelcomeTitle => 'Welcome to BetterDrink';

  @override
  String get onboardingWelcomeSubtitle =>
      'Drink enough water, and keep an eye on sugar and alcohol.';

  @override
  String get onboardingFeatureRemindersTitle => 'Gentle reminders';

  @override
  String get onboardingFeatureRemindersBody =>
      'On the days and hours you choose';

  @override
  String get onboardingFeatureTrackTitle => 'Track water, sugar and alcohol';

  @override
  String get onboardingFeatureTrackBody => 'With daily totals and trends';

  @override
  String get onboardingFeaturePrivateTitle => 'Everything stays on your phone';

  @override
  String get onboardingFeaturePrivateBody => 'No account, no ads, no internet';

  @override
  String get onboardingTakesAMinute => 'Takes about a minute';

  @override
  String get onboardingLookTitle => 'Make it yours';

  @override
  String get onboardingLookSubtitle =>
      'Pick a look. You\'ll see it right away.';

  @override
  String get onboardingLookFooter =>
      'More options later in Settings › Appearance.';

  @override
  String get onboardingGoalTitle => 'Your daily goal';

  @override
  String get onboardingGoalSubtitle => 'How much do you want to drink a day?';

  @override
  String onboardingGoalGlasses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'About $count glasses of 250 ml',
      one: 'About 1 glass of 250 ml',
    );
    return '$_temp0';
  }

  @override
  String get onboardingGoalNote =>
      'About 2 litres a day is a common guideline. You\'ll need more when it\'s hot or you exercise. Informational only, not medical advice.';

  @override
  String get onboardingRemindersTitle => 'When should we remind you?';

  @override
  String get onboardingIntervalTitle => 'Remind me every';

  @override
  String get onboardingRemindersFooter =>
      'Vacations, days off and public holidays can be set later in Settings.';

  @override
  String get onboardingPermissionsTitle => 'Let reminders reach you';

  @override
  String get onboardingPermissionsSubtitle =>
      'Android asks you for these. We only ask for what reminders need.';

  @override
  String get onboardingPermissionsFooter =>
      'You can change all of this later in Settings › Permissions.';

  @override
  String get onboardingDoneTitle => 'You\'re all set';

  @override
  String onboardingFirstReminder(String time) {
    return 'First reminder: $time';
  }

  @override
  String get onboardingSummaryLook => 'Look';

  @override
  String get onboardingSummaryReminders => 'Reminders';

  @override
  String get onboardingSummaryInterval => 'Every';

  @override
  String get onboardingScheduleCustom => 'Custom schedule';

  @override
  String get onboardingMoreLater =>
      'Want more? Any time later in Settings: public holidays, Health Connect sync and the alcohol estimate profile.';

  @override
  String get settingsShowIntroAgain => 'Show introduction again';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get onboardingLater => 'Later';

  @override
  String get onboardingSetUpSchedule => 'Set up schedule';

  @override
  String get onboardingWhatsNewVersion => 'Version 1.4';

  @override
  String get onboardingWhatsNewTitle => 'What\'s new';

  @override
  String get onboardingWhatsNewSubtitle => 'Reminders that fit your week.';

  @override
  String get onboardingWhatsNewScheduleTitle => 'Weekly schedule';

  @override
  String get onboardingWhatsNewScheduleBody =>
      'Different hours per day, or workdays only.';

  @override
  String get onboardingWhatsNewDaysOffTitle => 'Vacations and days off';

  @override
  String get onboardingWhatsNewDaysOffBody =>
      'Pause reminders for a day or a whole trip.';

  @override
  String get onboardingWhatsNewHolidaysTitle => 'Public holidays';

  @override
  String get onboardingWhatsNewHolidaysBody =>
      'Germany, France and the Netherlands, worked out on your phone.';

  @override
  String get onboardingWhatsNewPermissionsTitle => 'Fewer permission pop-ups';

  @override
  String get onboardingWhatsNewPermissionsBody =>
      'Asked once, with a reason. Status in Settings.';

  @override
  String get onboardingWhatsNewFooter =>
      'Your current settings stay as they are.';

  @override
  String get onboardingWelcomeBackTitle => 'Welcome back!';

  @override
  String onboardingWelcomeBackAway(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'You were away for $days days.',
      one: 'You were away for 1 day.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingWelcomeBackPermissions =>
      'While you were away, Android may have paused BetterDrink or turned off a permission.';

  @override
  String get onboardingWelcomeBackRescheduled => 'Reminders are set again';

  @override
  String onboardingNextReminder(String time) {
    return 'Next reminder: $time';
  }

  @override
  String get onboardingStillYourSchedule => 'Still your schedule?';

  @override
  String onboardingEveryMinutes(int minutes) {
    return 'every $minutes min';
  }

  @override
  String get onboardingChangeSchedule => 'Change';

  @override
  String get habitsTitle => 'Habits';

  @override
  String get habitsDescription =>
      'Pick what you\'d like to cut down on. Each choice shows a tip of the day on that drink\'s tab.';

  @override
  String get habitDrinkAlcohol => 'Alcohol';

  @override
  String get habitDrinkSugar => 'Sugary drinks';

  @override
  String get habitDrinkCoffee => 'Coffee';

  @override
  String get habitGoalNone => 'No';

  @override
  String get habitGoalLess => 'Drink less';

  @override
  String get habitGoalStop => 'Stop';

  @override
  String get habitAlcoholStopWarning =>
      'If you drink a lot every day, talk to a doctor before stopping. Stopping suddenly can be dangerous.';

  @override
  String get habitCoffeeStopNote =>
      'Best done gradually: stopping all at once often causes headaches.';

  @override
  String get onboardingHabitsTitle => 'Anything you\'d like to cut down on?';

  @override
  String get onboardingHabitsSubtitle =>
      'Optional. You\'ll get a tip of the day on the matching tab.';

  @override
  String get onboardingHabitsFooter =>
      'Supportive tips, not medical advice. Change this any time in Settings › Habits.';

  @override
  String get onboardingSummaryHabits => 'Cutting down';

  @override
  String habitSummaryItem(String drink, String goal) {
    return '$drink: $goal';
  }

  @override
  String get habitSummaryNone => 'Nothing';

  @override
  String get tipOfTheDayTitle => 'Tip of the day';

  @override
  String get tipHideToday => 'Hide for today';

  @override
  String get tipGetHelp => 'Get help';

  @override
  String get onboardingWhatsNewTipsTitle => 'Tips for cutting down';

  @override
  String get onboardingWhatsNewTipsBody =>
      'Optional: a tip a day for alcohol, sugary drinks or coffee.';

  @override
  String get tipAlcoholLess1 =>
      'Plan a few drink-free days each week and mark them in your calendar.';

  @override
  String get tipAlcoholLess2 =>
      'Have a glass of water between alcoholic drinks.';

  @override
  String get tipAlcoholLess3 =>
      'Choose smaller glasses or bottles. A small beer instead of a large one adds up.';

  @override
  String get tipAlcoholLess4 =>
      'Decide before you go out how many drinks you\'ll have, and stick to it.';

  @override
  String get tipAlcoholLess5 =>
      'Try an alcohol-free beer, wine or mocktail for your next round.';

  @override
  String get tipAlcoholLess6 =>
      'Eat before and while you drink, and sip slowly.';

  @override
  String get tipAlcoholLess7 =>
      'Log every drink here. Seeing the week\'s total often helps on its own.';

  @override
  String get tipAlcoholLess8 =>
      'Notice when you drink out of habit, like after work, and plan something else for that moment.';

  @override
  String get tipAlcoholLess9 =>
      'Lower-strength drinks help too: check the % on the label.';

  @override
  String get tipAlcoholLess10 =>
      'It\'s fine to say \"no thanks\". You don\'t have to explain.';

  @override
  String get tipAlcoholStop1 =>
      'Before you start: if you have been drinking heavily, a doctor can help you stop safely.';

  @override
  String get tipAlcoholStop2 =>
      'Tell someone you trust that you\'re stopping. Support makes it easier.';

  @override
  String get tipAlcoholStop3 =>
      'Clear alcohol out of your home, so it\'s not the easy option.';

  @override
  String get tipAlcoholStop4 =>
      'Have a favourite alcohol-free drink ready for the moments you\'d usually drink.';

  @override
  String get tipAlcoholStop5 =>
      'Cravings usually pass after a while. A walk or a glass of water can help you ride them out.';

  @override
  String get tipAlcoholStop6 =>
      'Think about which situations make you want to drink, and plan how to handle them.';

  @override
  String get tipAlcoholStop7 =>
      'Count your alcohol-free days. Every one of them is progress.';

  @override
  String get tipAlcoholStop8 =>
      'A slip doesn\'t undo your progress. Just start again the next day.';

  @override
  String get tipAlcoholStop9 =>
      'Many people notice better sleep and more energy after a few weeks. Watch out for it.';

  @override
  String get tipAlcoholStop10 =>
      'You don\'t have to do it alone: \"Get help\" lists support services.';

  @override
  String get tipSugarLess1 =>
      'Swap one soft drink a day for water or sparkling water.';

  @override
  String get tipSugarLess2 =>
      'Unsweetened tea, hot or iced, is a good alternative to sweet drinks.';

  @override
  String get tipSugarLess3 =>
      'Dilute fruit juice with water, half and half to start.';

  @override
  String get tipSugarLess4 =>
      'Add lemon, mint or cucumber to your water for taste without sugar.';

  @override
  String get tipSugarLess5 =>
      'Check labels: many drinks contain more sugar than you\'d expect.';

  @override
  String get tipSugarLess6 =>
      'Pick the smaller size when you buy a sweet drink.';

  @override
  String get tipSugarLess7 =>
      'Take a little less sugar in your coffee or tea. Your taste adjusts within a few weeks.';

  @override
  String get tipSugarLess8 =>
      'Carry a bottle of water, so a sweet drink is not the only thing at hand.';

  @override
  String get tipSugarLess9 =>
      'Smoothies and \"healthy\" drinks can be very sugary too. Check the grams.';

  @override
  String get tipSugarLess10 =>
      'Log your sweet drinks here to see where most of your sugar comes from.';

  @override
  String get tipSugarStop1 =>
      'Pick your replacement: sparkling water, unsweetened tea or water with fruit.';

  @override
  String get tipSugarStop2 =>
      'Don\'t keep sweet drinks at home, so water is the easy choice.';

  @override
  String get tipSugarStop3 =>
      'The craving for sweet drinks often fades after a couple of weeks.';

  @override
  String get tipSugarStop4 =>
      'Sweetened coffee drinks count too. Try yours without syrup or sugar.';

  @override
  String get tipSugarStop5 =>
      'Miss the fizz? Sparkling water with a slice of lime comes close.';

  @override
  String get tipSugarStop6 =>
      'For some people, diet drinks are a useful step on the way.';

  @override
  String get tipSugarStop7 =>
      'When you feel like something sweet, have a glass of water first.';

  @override
  String get tipSugarStop8 =>
      'Tell friends and family, so they can offer you something else.';

  @override
  String get tipSugarStop9 =>
      'Plan ahead for places where sweet drinks are everywhere, like parties.';

  @override
  String get tipSugarStop10 =>
      'Every day without sweet drinks counts. Keep going.';

  @override
  String get tipCoffeeLess1 =>
      'Cut down gradually, about one cup less every few days, to avoid headaches.';

  @override
  String get tipCoffeeLess2 => 'Try half-caf: mix regular and decaf.';

  @override
  String get tipCoffeeLess3 =>
      'No coffee after early afternoon helps you sleep better.';

  @override
  String get tipCoffeeLess4 => 'Choose a small cup instead of a large one.';

  @override
  String get tipCoffeeLess5 =>
      'Drink a glass of water before your coffee. Thirst can feel like tiredness.';

  @override
  String get tipCoffeeLess6 => 'Make your second or third cup a decaf.';

  @override
  String get tipCoffeeLess7 => 'Swap one coffee a day for a herbal tea.';

  @override
  String get tipCoffeeLess8 =>
      'A short walk or some fresh air can wake you up too.';

  @override
  String get tipCoffeeLess9 =>
      'Energy drinks, cola and black or green tea contain caffeine too.';

  @override
  String get tipCoffeeLess10 =>
      'Notice which cups you really enjoy, and keep those.';

  @override
  String get tipCoffeeStop1 =>
      'Stop gradually rather than all at once: stopping suddenly often causes headaches for a few days.';

  @override
  String get tipCoffeeStop2 => 'Replace one cup at a time with decaf.';

  @override
  String get tipCoffeeStop3 =>
      'Headaches and tiredness from cutting out caffeine usually ease within about a week.';

  @override
  String get tipCoffeeStop4 =>
      'Drink enough water while you cut down. It can help with headaches.';

  @override
  String get tipCoffeeStop5 =>
      'Keep a warm drink for your coffee moments: herbal tea, rooibos or warm milk.';

  @override
  String get tipCoffeeStop6 =>
      'Go to bed a little earlier during the first weeks.';

  @override
  String get tipCoffeeStop7 =>
      'Watch out for caffeine in tea, cola, energy drinks and chocolate.';

  @override
  String get tipCoffeeStop8 =>
      'Keep your coffee ritual and change what\'s in the cup: decaf tastes much the same.';

  @override
  String get tipCoffeeStop9 =>
      'Daylight and a little movement in the morning help you wake up without coffee.';

  @override
  String get tipCoffeeStop10 =>
      'Many people notice they sleep better after a few weeks without caffeine.';
}
