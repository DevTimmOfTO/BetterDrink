import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_nl.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('fr'),
    Locale('nl'),
  ];

  /// No description provided for @navHydration.
  ///
  /// In en, this message translates to:
  /// **'Hydration'**
  String get navHydration;

  /// No description provided for @navSugar.
  ///
  /// In en, this message translates to:
  /// **'Sugar'**
  String get navSugar;

  /// No description provided for @navAlcohol.
  ///
  /// In en, this message translates to:
  /// **'Alcohol'**
  String get navAlcohol;

  /// No description provided for @navLeaderboard.
  ///
  /// In en, this message translates to:
  /// **'Leaderboard'**
  String get navLeaderboard;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @homeAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'BetterDrink'**
  String get homeAppBarTitle;

  /// No description provided for @homeReminderDue.
  ///
  /// In en, this message translates to:
  /// **'reminder due'**
  String get homeReminderDue;

  /// No description provided for @homeUntilNextReminder.
  ///
  /// In en, this message translates to:
  /// **'until next reminder'**
  String get homeUntilNextReminder;

  /// No description provided for @homeNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get homeNow;

  /// No description provided for @homeTodayMl.
  ///
  /// In en, this message translates to:
  /// **'{ml} ml today'**
  String homeTodayMl(int ml);

  /// No description provided for @homeTodayPouredNote.
  ///
  /// In en, this message translates to:
  /// **'from {ml} ml of drinks'**
  String homeTodayPouredNote(int ml);

  /// No description provided for @homeAchievementUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Achievement unlocked: {titles}'**
  String homeAchievementUnlocked(String titles);

  /// No description provided for @trends.
  ///
  /// In en, this message translates to:
  /// **'Trends'**
  String get trends;

  /// No description provided for @noTrendDataYet.
  ///
  /// In en, this message translates to:
  /// **'No data yet — log a few days to see your trend.'**
  String get noTrendDataYet;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @mlUnit.
  ///
  /// In en, this message translates to:
  /// **'ml'**
  String get mlUnit;

  /// No description provided for @customButton.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get customButton;

  /// No description provided for @addBeverageDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Add {beverage}'**
  String addBeverageDialogTitle(String beverage);

  /// No description provided for @addWaterHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 330'**
  String get addWaterHint;

  /// No description provided for @editWaterDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit amount'**
  String get editWaterDialogTitle;

  /// No description provided for @noWaterLoggedYet.
  ///
  /// In en, this message translates to:
  /// **'No drinks logged yet.'**
  String get noWaterLoggedYet;

  /// No description provided for @mlAmount.
  ///
  /// In en, this message translates to:
  /// **'{ml} ml'**
  String mlAmount(int ml);

  /// No description provided for @beverageWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get beverageWater;

  /// No description provided for @beverageCoffee.
  ///
  /// In en, this message translates to:
  /// **'Coffee'**
  String get beverageCoffee;

  /// No description provided for @beverageTea.
  ///
  /// In en, this message translates to:
  /// **'Tea'**
  String get beverageTea;

  /// No description provided for @beverageCreditedNote.
  ///
  /// In en, this message translates to:
  /// **'{ml} ml credited'**
  String beverageCreditedNote(int ml);

  /// No description provided for @beverageFactorNoteCoffee.
  ///
  /// In en, this message translates to:
  /// **'Coffee counts as {percent}% fluid — caffeine is mildly diuretic.'**
  String beverageFactorNoteCoffee(int percent);

  /// No description provided for @beverageFactorNoteTea.
  ///
  /// In en, this message translates to:
  /// **'Black and green tea count as {percent}% fluid — log herbal or fruit tea as water.'**
  String beverageFactorNoteTea(int percent);

  /// No description provided for @beverageHistorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'{beverage} · {relTime}'**
  String beverageHistorySubtitle(String beverage, String relTime);

  /// No description provided for @servingEspresso.
  ///
  /// In en, this message translates to:
  /// **'Espresso'**
  String get servingEspresso;

  /// No description provided for @servingCup.
  ///
  /// In en, this message translates to:
  /// **'Cup'**
  String get servingCup;

  /// No description provided for @servingMug.
  ///
  /// In en, this message translates to:
  /// **'Mug'**
  String get servingMug;

  /// No description provided for @servingPot.
  ///
  /// In en, this message translates to:
  /// **'Pot'**
  String get servingPot;

  /// No description provided for @servingGlass.
  ///
  /// In en, this message translates to:
  /// **'Glass'**
  String get servingGlass;

  /// No description provided for @servingBottle.
  ///
  /// In en, this message translates to:
  /// **'Bottle'**
  String get servingBottle;

  /// No description provided for @servingLargeBottle.
  ///
  /// In en, this message translates to:
  /// **'Large bottle'**
  String get servingLargeBottle;

  /// No description provided for @alcoholTabTitle.
  ///
  /// In en, this message translates to:
  /// **'Alcohol'**
  String get alcoholTabTitle;

  /// No description provided for @getHelpTooltip.
  ///
  /// In en, this message translates to:
  /// **'Get help'**
  String get getHelpTooltip;

  /// No description provided for @alcoholWarningBanner.
  ///
  /// In en, this message translates to:
  /// **'Alcohol is a drug. It can be addictive and harmful to your health. Tap the help icon above if you\'d like support.'**
  String get alcoholWarningBanner;

  /// No description provided for @bacSoberLabel.
  ///
  /// In en, this message translates to:
  /// **'0.0‰ · sober'**
  String get bacSoberLabel;

  /// No description provided for @bacSoberHint.
  ///
  /// In en, this message translates to:
  /// **'Log a drink below to start tracking.'**
  String get bacSoberHint;

  /// No description provided for @bacUntilZero.
  ///
  /// In en, this message translates to:
  /// **'{bac}‰ · until 0.0‰'**
  String bacUntilZero(String bac);

  /// No description provided for @bacDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Estimate only — not medical advice. Never drive on alcohol.'**
  String get bacDisclaimer;

  /// No description provided for @logADrink.
  ///
  /// In en, this message translates to:
  /// **'Log a drink'**
  String get logADrink;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// No description provided for @customDrinkButton.
  ///
  /// In en, this message translates to:
  /// **'Custom drink'**
  String get customDrinkButton;

  /// No description provided for @customDrinkDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom drink'**
  String get customDrinkDialogTitle;

  /// No description provided for @customDrinkNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. IPA'**
  String get customDrinkNameHint;

  /// No description provided for @volumeHint.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get volumeHint;

  /// No description provided for @abvSuffix.
  ///
  /// In en, this message translates to:
  /// **'% ABV'**
  String get abvSuffix;

  /// No description provided for @abvHint.
  ///
  /// In en, this message translates to:
  /// **'Alcohol strength'**
  String get abvHint;

  /// No description provided for @defaultDrinkName.
  ///
  /// In en, this message translates to:
  /// **'Drink'**
  String get defaultDrinkName;

  /// No description provided for @drinkBeer.
  ///
  /// In en, this message translates to:
  /// **'Beer'**
  String get drinkBeer;

  /// No description provided for @drinkSmallBeer.
  ///
  /// In en, this message translates to:
  /// **'Small beer'**
  String get drinkSmallBeer;

  /// No description provided for @drinkWine.
  ///
  /// In en, this message translates to:
  /// **'Wine'**
  String get drinkWine;

  /// No description provided for @drinkSparklingWine.
  ///
  /// In en, this message translates to:
  /// **'Sparkling wine'**
  String get drinkSparklingWine;

  /// No description provided for @drinkShotSpirit.
  ///
  /// In en, this message translates to:
  /// **'Shot / spirit'**
  String get drinkShotSpirit;

  /// No description provided for @drinkMixedDrink.
  ///
  /// In en, this message translates to:
  /// **'Mixed drink'**
  String get drinkMixedDrink;

  /// No description provided for @drinkCocktail.
  ///
  /// In en, this message translates to:
  /// **'Cocktail'**
  String get drinkCocktail;

  /// No description provided for @sugarTabTitle.
  ///
  /// In en, this message translates to:
  /// **'Sugar'**
  String get sugarTabTitle;

  /// No description provided for @sugarTodayGrams.
  ///
  /// In en, this message translates to:
  /// **'{g} g sugar today'**
  String sugarTodayGrams(String g);

  /// No description provided for @sugarLimitWarning.
  ///
  /// In en, this message translates to:
  /// **'You\'ve passed the WHO-recommended daily sugar limit of {limit} g.'**
  String sugarLimitWarning(String limit);

  /// No description provided for @logASugarDrink.
  ///
  /// In en, this message translates to:
  /// **'Log a sugary drink'**
  String get logASugarDrink;

  /// No description provided for @customSugarDrinkButton.
  ///
  /// In en, this message translates to:
  /// **'Custom drink'**
  String get customSugarDrinkButton;

  /// No description provided for @customSugarDrinkDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom drink'**
  String get customSugarDrinkDialogTitle;

  /// No description provided for @customSugarDrinkNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Iced coffee'**
  String get customSugarDrinkNameHint;

  /// No description provided for @sugarPer100mlSuffix.
  ///
  /// In en, this message translates to:
  /// **'g/100ml'**
  String get sugarPer100mlSuffix;

  /// No description provided for @sugarPer100mlHint.
  ///
  /// In en, this message translates to:
  /// **'Sugar content'**
  String get sugarPer100mlHint;

  /// No description provided for @noSugarDrinksLoggedYet.
  ///
  /// In en, this message translates to:
  /// **'No sugary drinks logged yet.'**
  String get noSugarDrinksLoggedYet;

  /// No description provided for @sugarHistorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'{volumeMl} ml · {sugarPer100ml} g/100ml · {relTime}'**
  String sugarHistorySubtitle(
    String volumeMl,
    String sugarPer100ml,
    String relTime,
  );

  /// No description provided for @drinkCola.
  ///
  /// In en, this message translates to:
  /// **'Cola'**
  String get drinkCola;

  /// No description provided for @drinkLemonade.
  ///
  /// In en, this message translates to:
  /// **'Lemonade'**
  String get drinkLemonade;

  /// No description provided for @drinkEnergyDrink.
  ///
  /// In en, this message translates to:
  /// **'Energy drink'**
  String get drinkEnergyDrink;

  /// No description provided for @drinkOrangeJuice.
  ///
  /// In en, this message translates to:
  /// **'Orange juice'**
  String get drinkOrangeJuice;

  /// No description provided for @drinkIcedTea.
  ///
  /// In en, this message translates to:
  /// **'Iced tea'**
  String get drinkIcedTea;

  /// No description provided for @drinkSportsDrink.
  ///
  /// In en, this message translates to:
  /// **'Sports drink'**
  String get drinkSportsDrink;

  /// No description provided for @helpSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Need support?'**
  String get helpSheetTitle;

  /// No description provided for @helpSheetIntro.
  ///
  /// In en, this message translates to:
  /// **'If drinking feels hard to control, you\'re not alone — these are a few starting points. If you\'re in immediate danger, contact local emergency services.'**
  String get helpSheetIntro;

  /// No description provided for @copyLinkTooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get copyLinkTooltip;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @resourceAaDetail.
  ///
  /// In en, this message translates to:
  /// **'Peer support meetings worldwide'**
  String get resourceAaDetail;

  /// No description provided for @resourceSamhsaDetail.
  ///
  /// In en, this message translates to:
  /// **'Free, confidential, 24/7 — 1-800-662-4357'**
  String get resourceSamhsaDetail;

  /// No description provided for @resourceDhsDetail.
  ///
  /// In en, this message translates to:
  /// **'Addiction counselling and info'**
  String get resourceDhsDetail;

  /// No description provided for @noDrinksLoggedYet.
  ///
  /// In en, this message translates to:
  /// **'No drinks logged yet.'**
  String get noDrinksLoggedYet;

  /// No description provided for @drinkHistorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'{volumeMl} ml · {abvPercent}% · {relTime}'**
  String drinkHistorySubtitle(
    String volumeMl,
    String abvPercent,
    String relTime,
  );

  /// No description provided for @relativeTimeJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get relativeTimeJustNow;

  /// No description provided for @relativeTimeMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{m}m ago'**
  String relativeTimeMinutesAgo(int m);

  /// No description provided for @relativeTimeHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{h}h ago'**
  String relativeTimeHoursAgo(int h);

  /// No description provided for @achievementStreak3Title.
  ///
  /// In en, this message translates to:
  /// **'3-day streak'**
  String get achievementStreak3Title;

  /// No description provided for @achievementStreak3Desc.
  ///
  /// In en, this message translates to:
  /// **'Log a drink on 3 days in a row.'**
  String get achievementStreak3Desc;

  /// No description provided for @achievementStreak7Title.
  ///
  /// In en, this message translates to:
  /// **'7-day streak'**
  String get achievementStreak7Title;

  /// No description provided for @achievementStreak7Desc.
  ///
  /// In en, this message translates to:
  /// **'Log a drink on 7 days in a row.'**
  String get achievementStreak7Desc;

  /// No description provided for @achievementStreak30Title.
  ///
  /// In en, this message translates to:
  /// **'30-day streak'**
  String get achievementStreak30Title;

  /// No description provided for @achievementStreak30Desc.
  ///
  /// In en, this message translates to:
  /// **'Log a drink on 30 days in a row.'**
  String get achievementStreak30Desc;

  /// No description provided for @achievementGoalHit5Title.
  ///
  /// In en, this message translates to:
  /// **'Goal getter'**
  String get achievementGoalHit5Title;

  /// No description provided for @achievementGoalHit5Desc.
  ///
  /// In en, this message translates to:
  /// **'Hit your daily hydration goal 5 times.'**
  String get achievementGoalHit5Desc;

  /// No description provided for @achievementGoalHit30Title.
  ///
  /// In en, this message translates to:
  /// **'Goal master'**
  String get achievementGoalHit30Title;

  /// No description provided for @achievementGoalHit30Desc.
  ///
  /// In en, this message translates to:
  /// **'Hit your daily hydration goal 30 times.'**
  String get achievementGoalHit30Desc;

  /// No description provided for @achievementDrinksLogged50Title.
  ///
  /// In en, this message translates to:
  /// **'Well hydrated'**
  String get achievementDrinksLogged50Title;

  /// No description provided for @achievementDrinksLogged50Desc.
  ///
  /// In en, this message translates to:
  /// **'Log 50 drinks in total.'**
  String get achievementDrinksLogged50Desc;

  /// No description provided for @leaderboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Leaderboard'**
  String get leaderboardTitle;

  /// No description provided for @shareStreakTooltip.
  ///
  /// In en, this message translates to:
  /// **'Share your streak'**
  String get shareStreakTooltip;

  /// No description provided for @addFriendTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add a friend'**
  String get addFriendTooltip;

  /// No description provided for @yourStreaks.
  ///
  /// In en, this message translates to:
  /// **'Your streaks'**
  String get yourStreaks;

  /// No description provided for @currentStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get currentStreakLabel;

  /// No description provided for @bestStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get bestStreakLabel;

  /// No description provided for @daysCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one {{n} day} other {{n} days}}'**
  String daysCount(int n);

  /// No description provided for @achievementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievementsTitle;

  /// No description provided for @friendsTitle.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get friendsTitle;

  /// No description provided for @friendsDescription.
  ///
  /// In en, this message translates to:
  /// **'Compare streaks by sharing a code — nothing here syncs automatically, so re-share to refresh.'**
  String get friendsDescription;

  /// No description provided for @noFriendsImportedYet.
  ///
  /// In en, this message translates to:
  /// **'No friends imported yet.'**
  String get noFriendsImportedYet;

  /// No description provided for @friendSubtitle.
  ///
  /// In en, this message translates to:
  /// **'current: {current} · best: {best} · imported {importedRel}'**
  String friendSubtitle(int current, int best, String importedRel);

  /// No description provided for @exportSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Share your streak'**
  String get exportSheetTitle;

  /// No description provided for @exportSheetDescription.
  ///
  /// In en, this message translates to:
  /// **'Generates a text code you can send a friend through any app. Nothing leaves this device unless you share it yourself.'**
  String get exportSheetDescription;

  /// No description provided for @yourNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get yourNameLabel;

  /// No description provided for @copyCodeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get copyCodeTooltip;

  /// No description provided for @codeCopiedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Code copied'**
  String get codeCopiedSnackbar;

  /// No description provided for @importSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a friend'**
  String get importSheetTitle;

  /// No description provided for @importSheetDescription.
  ///
  /// In en, this message translates to:
  /// **'Paste the code a friend shared with you.'**
  String get importSheetDescription;

  /// No description provided for @pasteCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Paste code here'**
  String get pasteCodeHint;

  /// No description provided for @invalidCodeError.
  ///
  /// In en, this message translates to:
  /// **'That code doesn\'t look right — check it and try again.'**
  String get invalidCodeError;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @reminderIntervalTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminder interval'**
  String get reminderIntervalTitle;

  /// No description provided for @reminderIntervalChangeNote.
  ///
  /// In en, this message translates to:
  /// **'This will change soon.'**
  String get reminderIntervalChangeNote;

  /// No description provided for @minutesUnit.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get minutesUnit;

  /// No description provided for @intervalHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 45'**
  String get intervalHint;

  /// No description provided for @fromLabel.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get fromLabel;

  /// No description provided for @untilLabel.
  ///
  /// In en, this message translates to:
  /// **'Until'**
  String get untilLabel;

  /// No description provided for @dailyGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily hydration goal'**
  String get dailyGoalTitle;

  /// No description provided for @dailyGoalDescription.
  ///
  /// In en, this message translates to:
  /// **'Used to track goal-hit achievements on the Leaderboard tab.'**
  String get dailyGoalDescription;

  /// No description provided for @dailyGoalHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 2000 (500-10000)'**
  String get dailyGoalHint;

  /// No description provided for @notificationMessageTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification message'**
  String get notificationMessageTitle;

  /// No description provided for @showOnLockScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Show on lock screen'**
  String get showOnLockScreenTitle;

  /// No description provided for @showOnLockScreenDescription.
  ///
  /// In en, this message translates to:
  /// **'When off, reminders and their \"Drank it\" button only appear once the phone is unlocked.'**
  String get showOnLockScreenDescription;

  /// No description provided for @alcoholProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Alcohol profile'**
  String get alcoholProfileTitle;

  /// No description provided for @alcoholProfileDescription.
  ///
  /// In en, this message translates to:
  /// **'Used only to personalize the blood-alcohol estimate on the Alcohol tab — it never leaves your device.'**
  String get alcoholProfileDescription;

  /// No description provided for @maleLabel.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get maleLabel;

  /// No description provided for @femaleLabel.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get femaleLabel;

  /// No description provided for @otherLabel.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get otherLabel;

  /// No description provided for @sexLabel.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get sexLabel;

  /// No description provided for @ageLabel.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get ageLabel;

  /// No description provided for @yearsUnit.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get yearsUnit;

  /// No description provided for @weightLabel.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weightLabel;

  /// No description provided for @kgUnit.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get kgUnit;

  /// No description provided for @appearanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceTitle;

  /// No description provided for @themeModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeModeTitle;

  /// No description provided for @themeModeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeModeSystem;

  /// No description provided for @themeModeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeModeLight;

  /// No description provided for @themeModeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeModeDark;

  /// No description provided for @useDynamicColorTitle.
  ///
  /// In en, this message translates to:
  /// **'Use device accent color'**
  String get useDynamicColorTitle;

  /// No description provided for @useDynamicColorDescription.
  ///
  /// In en, this message translates to:
  /// **'Theme the app from your wallpaper\'s accent color (Android 12+) instead of the built-in teal.'**
  String get useDynamicColorDescription;

  /// No description provided for @appStyleTitle.
  ///
  /// In en, this message translates to:
  /// **'App style'**
  String get appStyleTitle;

  /// No description provided for @appStyleMaterial.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get appStyleMaterial;

  /// No description provided for @appStyleCupertino.
  ///
  /// In en, this message translates to:
  /// **'Cupertino'**
  String get appStyleCupertino;

  /// No description provided for @appStyleGlassDeck.
  ///
  /// In en, this message translates to:
  /// **'Glass Deck'**
  String get appStyleGlassDeck;

  /// No description provided for @appStyleMaterialDescription.
  ///
  /// In en, this message translates to:
  /// **'The original look: large rounded cards that can follow your device\'s accent color.'**
  String get appStyleMaterialDescription;

  /// No description provided for @appStyleCupertinoDescription.
  ///
  /// In en, this message translates to:
  /// **'Clean and flat, inspired by iOS: grey grouped background, white cards and blue accents.'**
  String get appStyleCupertinoDescription;

  /// No description provided for @appStyleGlassDeckDescription.
  ///
  /// In en, this message translates to:
  /// **'Warm hardware look: cream deck, tinted cards with soft shadows, tactile buttons and a color stripe.'**
  String get appStyleGlassDeckDescription;

  /// No description provided for @useDynamicColorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Only available with the Material style. The other styles use their own fixed colors.'**
  String get useDynamicColorUnavailable;

  /// No description provided for @fontFamilyTitle.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get fontFamilyTitle;

  /// No description provided for @fontFamilyDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get fontFamilyDefault;

  /// No description provided for @fontFamilySerif.
  ///
  /// In en, this message translates to:
  /// **'Serif'**
  String get fontFamilySerif;

  /// No description provided for @fontFamilyCondensed.
  ///
  /// In en, this message translates to:
  /// **'Condensed'**
  String get fontFamilyCondensed;

  /// No description provided for @fontFamilyMonospace.
  ///
  /// In en, this message translates to:
  /// **'Monospace'**
  String get fontFamilyMonospace;

  /// No description provided for @healthConnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Health Connect'**
  String get healthConnectTitle;

  /// No description provided for @healthConnectDescription.
  ///
  /// In en, this message translates to:
  /// **'Automatically write logged drinks to Google Health Connect as Hydration records.'**
  String get healthConnectDescription;

  /// No description provided for @healthConnectSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync drinks to Health Connect'**
  String get healthConnectSyncTitle;

  /// No description provided for @healthConnectNeedsInstallMessage.
  ///
  /// In en, this message translates to:
  /// **'Health Connect isn\'t installed or needs an update. Install/update it, then try again.'**
  String get healthConnectNeedsInstallMessage;

  /// No description provided for @healthConnectPermissionDeniedMessage.
  ///
  /// In en, this message translates to:
  /// **'Health Connect permission was denied.'**
  String get healthConnectPermissionDeniedMessage;

  /// No description provided for @settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved'**
  String get settingsSaved;

  /// No description provided for @errorEnterInterval.
  ///
  /// In en, this message translates to:
  /// **'Enter a reminder interval in minutes'**
  String get errorEnterInterval;

  /// No description provided for @errorActiveWindowOrder.
  ///
  /// In en, this message translates to:
  /// **'Active start time must be before end time'**
  String get errorActiveWindowOrder;

  /// No description provided for @errorDailyGoalRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a daily hydration goal between {min} and {max} ml'**
  String errorDailyGoalRange(int min, int max);

  /// No description provided for @errorAgeWeight.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid age and weight'**
  String get errorAgeWeight;

  /// No description provided for @importFromHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'Import from Health Connect'**
  String get importFromHealthConnect;

  /// No description provided for @importFromHealthConnectDescription.
  ///
  /// In en, this message translates to:
  /// **'Load your weight from Google Health Connect to personalize your BAC estimate.'**
  String get importFromHealthConnectDescription;

  /// No description provided for @healthConnectProfileImportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Profile imported from Health Connect'**
  String get healthConnectProfileImportSuccess;

  /// No description provided for @healthConnectProfileImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to import profile from Health Connect'**
  String get healthConnectProfileImportFailed;

  /// No description provided for @healthConnectProfileNoData.
  ///
  /// In en, this message translates to:
  /// **'No profile data available in Health Connect'**
  String get healthConnectProfileNoData;

  /// No description provided for @import.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get import;

  /// No description provided for @notificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Stay hydrated 💧'**
  String get notificationTitle;

  /// No description provided for @notificationDefaultMessage.
  ///
  /// In en, this message translates to:
  /// **'Time to drink some water 💧'**
  String get notificationDefaultMessage;

  /// No description provided for @notificationActionLabel.
  ///
  /// In en, this message translates to:
  /// **'Drank it 💧'**
  String get notificationActionLabel;

  /// No description provided for @notificationChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Reminders to drink water'**
  String get notificationChannelDescription;

  /// No description provided for @scheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminder schedule'**
  String get scheduleTitle;

  /// No description provided for @scheduleDescription.
  ///
  /// In en, this message translates to:
  /// **'Reminders only come on the days and hours you pick.'**
  String get scheduleDescription;

  /// No description provided for @schedulePresetEveryDay.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get schedulePresetEveryDay;

  /// No description provided for @schedulePresetWorkdays.
  ///
  /// In en, this message translates to:
  /// **'Workdays'**
  String get schedulePresetWorkdays;

  /// No description provided for @schedulePresetWeekend.
  ///
  /// In en, this message translates to:
  /// **'Weekend'**
  String get schedulePresetWeekend;

  /// No description provided for @scheduleRemindersPerDay.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 reminder} other{{count} reminders}}'**
  String scheduleRemindersPerDay(int count);

  /// No description provided for @scheduleNoReminders.
  ///
  /// In en, this message translates to:
  /// **'No reminders'**
  String get scheduleNoReminders;

  /// No description provided for @scheduleAlsoApplyTo.
  ///
  /// In en, this message translates to:
  /// **'Also apply to'**
  String get scheduleAlsoApplyTo;

  /// No description provided for @schedulePreview.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 reminder a day} other{{count} reminders a day}}, every {interval} min'**
  String schedulePreview(int count, int interval);

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @daysOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Days off'**
  String get daysOffTitle;

  /// No description provided for @pauseRemindersButton.
  ///
  /// In en, this message translates to:
  /// **'Pause reminders…'**
  String get pauseRemindersButton;

  /// No description provided for @pauseSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Pause reminders'**
  String get pauseSheetTitle;

  /// No description provided for @pauseJustToday.
  ///
  /// In en, this message translates to:
  /// **'Just today'**
  String get pauseJustToday;

  /// No description provided for @pauseJustTodaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Back tomorrow'**
  String get pauseJustTodaySubtitle;

  /// No description provided for @pauseUntilDate.
  ///
  /// In en, this message translates to:
  /// **'Until a date'**
  String get pauseUntilDate;

  /// No description provided for @pauseUntilDateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick the day reminders come back'**
  String get pauseUntilDateSubtitle;

  /// No description provided for @pauseVacation.
  ///
  /// In en, this message translates to:
  /// **'Vacation'**
  String get pauseVacation;

  /// No description provided for @pauseVacationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'From – until, ends by itself'**
  String get pauseVacationSubtitle;

  /// No description provided for @pauseBackOnLabel.
  ///
  /// In en, this message translates to:
  /// **'Back on'**
  String get pauseBackOnLabel;

  /// No description provided for @onTheseDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'On these days'**
  String get onTheseDaysLabel;

  /// No description provided for @behaviorNoReminders.
  ///
  /// In en, this message translates to:
  /// **'No reminders'**
  String get behaviorNoReminders;

  /// No description provided for @behaviorSundaySchedule.
  ///
  /// In en, this message translates to:
  /// **'Like a Sunday'**
  String get behaviorSundaySchedule;

  /// No description provided for @pauseSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day off} other{{count} days off}} · back {date}'**
  String pauseSummary(int count, String date);

  /// No description provided for @dayOffKindVacation.
  ///
  /// In en, this message translates to:
  /// **'Vacation'**
  String get dayOffKindVacation;

  /// No description provided for @dayOffKindSingle.
  ///
  /// In en, this message translates to:
  /// **'Day off'**
  String get dayOffKindSingle;

  /// No description provided for @dayOffKindPause.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get dayOffKindPause;

  /// No description provided for @removeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeTooltip;

  /// No description provided for @daysOffHint.
  ///
  /// In en, this message translates to:
  /// **'Days off and holidays come before the weekly schedule. Past days off are removed automatically.'**
  String get daysOffHint;

  /// No description provided for @publicHolidaysTitle.
  ///
  /// In en, this message translates to:
  /// **'Public holidays'**
  String get publicHolidaysTitle;

  /// No description provided for @holidaysSkipToggle.
  ///
  /// In en, this message translates to:
  /// **'Take public holidays into account'**
  String get holidaysSkipToggle;

  /// No description provided for @holidaysCountryLabel.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get holidaysCountryLabel;

  /// No description provided for @holidaysRegionLabel.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get holidaysRegionLabel;

  /// No description provided for @holidaysRegionNone.
  ///
  /// In en, this message translates to:
  /// **'Nationwide holidays only'**
  String get holidaysRegionNone;

  /// No description provided for @countryGermany.
  ///
  /// In en, this message translates to:
  /// **'Germany'**
  String get countryGermany;

  /// No description provided for @countryFrance.
  ///
  /// In en, this message translates to:
  /// **'France'**
  String get countryFrance;

  /// No description provided for @countryNetherlands.
  ///
  /// In en, this message translates to:
  /// **'Netherlands'**
  String get countryNetherlands;

  /// No description provided for @onHolidaysLabel.
  ///
  /// In en, this message translates to:
  /// **'On holidays'**
  String get onHolidaysLabel;

  /// No description provided for @nextHolidaysTitle.
  ///
  /// In en, this message translates to:
  /// **'Next holidays'**
  String get nextHolidaysTitle;

  /// No description provided for @holidayRegionalBadge.
  ///
  /// In en, this message translates to:
  /// **'Only some regions'**
  String get holidayRegionalBadge;

  /// No description provided for @holidaysOfflineNote.
  ///
  /// In en, this message translates to:
  /// **'Worked out on your phone. No internet connection, nothing is sent anywhere.'**
  String get holidaysOfflineNote;

  /// No description provided for @holidaysOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get holidaysOff;

  /// No description provided for @holidaysNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {date} {name}'**
  String holidaysNext(String date, String name);

  /// No description provided for @holidaySettingsLink.
  ///
  /// In en, this message translates to:
  /// **'Holiday settings'**
  String get holidaySettingsLink;

  /// No description provided for @homeNextReminder.
  ///
  /// In en, this message translates to:
  /// **'next reminder'**
  String get homeNextReminder;

  /// No description provided for @homeNoRemindersPlanned.
  ///
  /// In en, this message translates to:
  /// **'no reminders planned'**
  String get homeNoRemindersPlanned;

  /// No description provided for @homeStatusWeekdayOff.
  ///
  /// In en, this message translates to:
  /// **'No reminders today'**
  String get homeStatusWeekdayOff;

  /// No description provided for @homeStatusVacation.
  ///
  /// In en, this message translates to:
  /// **'On vacation until {date}'**
  String homeStatusVacation(String date);

  /// No description provided for @homeStatusPausedToday.
  ///
  /// In en, this message translates to:
  /// **'Reminders paused today'**
  String get homeStatusPausedToday;

  /// No description provided for @homeStatusPausedUntil.
  ///
  /// In en, this message translates to:
  /// **'Reminders paused until {date}'**
  String homeStatusPausedUntil(String date);

  /// No description provided for @homeStatusDayOff.
  ///
  /// In en, this message translates to:
  /// **'Day off today'**
  String get homeStatusDayOff;

  /// No description provided for @homeStatusHoliday.
  ///
  /// In en, this message translates to:
  /// **'{name} · public holiday'**
  String homeStatusHoliday(String name);

  /// No description provided for @homeEndDayOffNow.
  ///
  /// In en, this message translates to:
  /// **'End now'**
  String get homeEndDayOffNow;

  /// No description provided for @permissionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get permissionsTitle;

  /// No description provided for @permissionsDescription.
  ///
  /// In en, this message translates to:
  /// **'What reminders need from Android. Rechecked every time you come back to the app.'**
  String get permissionsDescription;

  /// No description provided for @permissionNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get permissionNotificationsTitle;

  /// No description provided for @permissionNotificationsDescription.
  ///
  /// In en, this message translates to:
  /// **'Needed to show reminders at all.'**
  String get permissionNotificationsDescription;

  /// No description provided for @permissionExactTimingTitle.
  ///
  /// In en, this message translates to:
  /// **'Exact timing'**
  String get permissionExactTimingTitle;

  /// No description provided for @permissionExactTimingDescription.
  ///
  /// In en, this message translates to:
  /// **'So reminders come on time. Without it, Android may deliver them late.'**
  String get permissionExactTimingDescription;

  /// No description provided for @permissionKeepRunningTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep reminders running'**
  String get permissionKeepRunningTitle;

  /// No description provided for @permissionKeepRunningDescription.
  ///
  /// In en, this message translates to:
  /// **'Android pauses apps you don\'t open for months, and their reminders with them. Turn that off for BetterDrink.'**
  String get permissionKeepRunningDescription;

  /// No description provided for @permissionHealthConnectDescription.
  ///
  /// In en, this message translates to:
  /// **'Writes logged water to Health Connect. Turn it on or off in the Health Connect section.'**
  String get permissionHealthConnectDescription;

  /// No description provided for @permissionStatusAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get permissionStatusAllowed;

  /// No description provided for @permissionStatusOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get permissionStatusOff;

  /// No description provided for @permissionStatusOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get permissionStatusOn;

  /// No description provided for @permissionStatusNeverPaused.
  ///
  /// In en, this message translates to:
  /// **'Never paused'**
  String get permissionStatusNeverPaused;

  /// No description provided for @permissionStatusMayBePaused.
  ///
  /// In en, this message translates to:
  /// **'May be paused'**
  String get permissionStatusMayBePaused;

  /// No description provided for @permissionAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get permissionAllow;

  /// No description provided for @permissionOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get permissionOpenSettings;

  /// No description provided for @permissionNotificationsStillOff.
  ///
  /// In en, this message translates to:
  /// **'Notifications are still off.'**
  String get permissionNotificationsStillOff;

  /// No description provided for @homeRemindersBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders can\'t reach you'**
  String get homeRemindersBlockedTitle;

  /// No description provided for @homeRemindersBlockedBody.
  ///
  /// In en, this message translates to:
  /// **'Notifications are turned off.'**
  String get homeRemindersBlockedBody;

  /// No description provided for @homeRemindersBlockedFix.
  ///
  /// In en, this message translates to:
  /// **'Fix'**
  String get homeRemindersBlockedFix;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingBack;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingGetStarted;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get onboardingStart;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to BetterDrink'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drink enough water, and keep an eye on sugar and alcohol.'**
  String get onboardingWelcomeSubtitle;

  /// No description provided for @onboardingFeatureRemindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Gentle reminders'**
  String get onboardingFeatureRemindersTitle;

  /// No description provided for @onboardingFeatureRemindersBody.
  ///
  /// In en, this message translates to:
  /// **'On the days and hours you choose'**
  String get onboardingFeatureRemindersBody;

  /// No description provided for @onboardingFeatureTrackTitle.
  ///
  /// In en, this message translates to:
  /// **'Track water, sugar and alcohol'**
  String get onboardingFeatureTrackTitle;

  /// No description provided for @onboardingFeatureTrackBody.
  ///
  /// In en, this message translates to:
  /// **'With daily totals and trends'**
  String get onboardingFeatureTrackBody;

  /// No description provided for @onboardingFeaturePrivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Everything stays on your phone'**
  String get onboardingFeaturePrivateTitle;

  /// No description provided for @onboardingFeaturePrivateBody.
  ///
  /// In en, this message translates to:
  /// **'No account, no ads, no internet'**
  String get onboardingFeaturePrivateBody;

  /// No description provided for @onboardingTakesAMinute.
  ///
  /// In en, this message translates to:
  /// **'Takes about a minute'**
  String get onboardingTakesAMinute;

  /// No description provided for @onboardingLookTitle.
  ///
  /// In en, this message translates to:
  /// **'Make it yours'**
  String get onboardingLookTitle;

  /// No description provided for @onboardingLookSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a look. You\'ll see it right away.'**
  String get onboardingLookSubtitle;

  /// No description provided for @onboardingLookFooter.
  ///
  /// In en, this message translates to:
  /// **'More options later in Settings › Appearance.'**
  String get onboardingLookFooter;

  /// No description provided for @onboardingGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Your daily goal'**
  String get onboardingGoalTitle;

  /// No description provided for @onboardingGoalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How much do you want to drink a day?'**
  String get onboardingGoalSubtitle;

  /// No description provided for @onboardingGoalGlasses.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{About 1 glass of 250 ml} other{About {count} glasses of 250 ml}}'**
  String onboardingGoalGlasses(int count);

  /// No description provided for @onboardingGoalNote.
  ///
  /// In en, this message translates to:
  /// **'About 2 litres a day is a common guideline. You\'ll need more when it\'s hot or you exercise. Informational only, not medical advice.'**
  String get onboardingGoalNote;

  /// No description provided for @onboardingRemindersTitle.
  ///
  /// In en, this message translates to:
  /// **'When should we remind you?'**
  String get onboardingRemindersTitle;

  /// No description provided for @onboardingIntervalTitle.
  ///
  /// In en, this message translates to:
  /// **'Remind me every'**
  String get onboardingIntervalTitle;

  /// No description provided for @onboardingRemindersFooter.
  ///
  /// In en, this message translates to:
  /// **'Vacations, days off and public holidays can be set later in Settings.'**
  String get onboardingRemindersFooter;

  /// No description provided for @onboardingPermissionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Let reminders reach you'**
  String get onboardingPermissionsTitle;

  /// No description provided for @onboardingPermissionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Android asks you for these. We only ask for what reminders need.'**
  String get onboardingPermissionsSubtitle;

  /// No description provided for @onboardingPermissionsFooter.
  ///
  /// In en, this message translates to:
  /// **'You can change all of this later in Settings › Permissions.'**
  String get onboardingPermissionsFooter;

  /// No description provided for @onboardingDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re all set'**
  String get onboardingDoneTitle;

  /// No description provided for @onboardingFirstReminder.
  ///
  /// In en, this message translates to:
  /// **'First reminder: {time}'**
  String onboardingFirstReminder(String time);

  /// No description provided for @onboardingSummaryLook.
  ///
  /// In en, this message translates to:
  /// **'Look'**
  String get onboardingSummaryLook;

  /// No description provided for @onboardingSummaryReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get onboardingSummaryReminders;

  /// No description provided for @onboardingSummaryInterval.
  ///
  /// In en, this message translates to:
  /// **'Every'**
  String get onboardingSummaryInterval;

  /// No description provided for @onboardingScheduleCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom schedule'**
  String get onboardingScheduleCustom;

  /// No description provided for @onboardingMoreLater.
  ///
  /// In en, this message translates to:
  /// **'Want more? Any time later in Settings: public holidays, Health Connect sync and the alcohol estimate profile.'**
  String get onboardingMoreLater;

  /// No description provided for @settingsShowIntroAgain.
  ///
  /// In en, this message translates to:
  /// **'Show introduction again'**
  String get settingsShowIntroAgain;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String minutesShort(int minutes);

  /// No description provided for @onboardingLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get onboardingLater;

  /// No description provided for @onboardingSetUpSchedule.
  ///
  /// In en, this message translates to:
  /// **'Set up schedule'**
  String get onboardingSetUpSchedule;

  /// No description provided for @onboardingWhatsNewVersion.
  ///
  /// In en, this message translates to:
  /// **'Version 1.4'**
  String get onboardingWhatsNewVersion;

  /// No description provided for @onboardingWhatsNewTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s new'**
  String get onboardingWhatsNewTitle;

  /// No description provided for @onboardingWhatsNewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders that fit your week.'**
  String get onboardingWhatsNewSubtitle;

  /// No description provided for @onboardingWhatsNewScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly schedule'**
  String get onboardingWhatsNewScheduleTitle;

  /// No description provided for @onboardingWhatsNewScheduleBody.
  ///
  /// In en, this message translates to:
  /// **'Different hours per day, or workdays only.'**
  String get onboardingWhatsNewScheduleBody;

  /// No description provided for @onboardingWhatsNewDaysOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Vacations and days off'**
  String get onboardingWhatsNewDaysOffTitle;

  /// No description provided for @onboardingWhatsNewDaysOffBody.
  ///
  /// In en, this message translates to:
  /// **'Pause reminders for a day or a whole trip.'**
  String get onboardingWhatsNewDaysOffBody;

  /// No description provided for @onboardingWhatsNewHolidaysTitle.
  ///
  /// In en, this message translates to:
  /// **'Public holidays'**
  String get onboardingWhatsNewHolidaysTitle;

  /// No description provided for @onboardingWhatsNewHolidaysBody.
  ///
  /// In en, this message translates to:
  /// **'Germany, France and the Netherlands, worked out on your phone.'**
  String get onboardingWhatsNewHolidaysBody;

  /// No description provided for @onboardingWhatsNewPermissionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Fewer permission pop-ups'**
  String get onboardingWhatsNewPermissionsTitle;

  /// No description provided for @onboardingWhatsNewPermissionsBody.
  ///
  /// In en, this message translates to:
  /// **'Asked once, with a reason. Status in Settings.'**
  String get onboardingWhatsNewPermissionsBody;

  /// No description provided for @onboardingWhatsNewFooter.
  ///
  /// In en, this message translates to:
  /// **'Your current settings stay as they are.'**
  String get onboardingWhatsNewFooter;

  /// No description provided for @onboardingWelcomeBackTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back!'**
  String get onboardingWelcomeBackTitle;

  /// No description provided for @onboardingWelcomeBackAway.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{You were away for 1 day.} other{You were away for {days} days.}}'**
  String onboardingWelcomeBackAway(int days);

  /// No description provided for @onboardingWelcomeBackPermissions.
  ///
  /// In en, this message translates to:
  /// **'While you were away, Android may have paused BetterDrink or turned off a permission.'**
  String get onboardingWelcomeBackPermissions;

  /// No description provided for @onboardingWelcomeBackRescheduled.
  ///
  /// In en, this message translates to:
  /// **'Reminders are set again'**
  String get onboardingWelcomeBackRescheduled;

  /// No description provided for @onboardingNextReminder.
  ///
  /// In en, this message translates to:
  /// **'Next reminder: {time}'**
  String onboardingNextReminder(String time);

  /// No description provided for @onboardingStillYourSchedule.
  ///
  /// In en, this message translates to:
  /// **'Still your schedule?'**
  String get onboardingStillYourSchedule;

  /// No description provided for @onboardingEveryMinutes.
  ///
  /// In en, this message translates to:
  /// **'every {minutes} min'**
  String onboardingEveryMinutes(int minutes);

  /// No description provided for @onboardingChangeSchedule.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get onboardingChangeSchedule;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'fr', 'nl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'nl':
      return AppLocalizationsNl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
