// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get navHydration => 'Trinken';

  @override
  String get navSugar => 'Zucker';

  @override
  String get navAlcohol => 'Alkohol';

  @override
  String get navLeaderboard => 'Bestenliste';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get homeAppBarTitle => 'BetterDrink';

  @override
  String get homeReminderDue => 'Erinnerung fällig';

  @override
  String get homeUntilNextReminder => 'bis zur nächsten Erinnerung';

  @override
  String get homeNow => 'Jetzt';

  @override
  String homeTodayMl(int ml) {
    return '$ml ml heute';
  }

  @override
  String homeTodayPouredNote(int ml) {
    return 'aus $ml ml Getränken';
  }

  @override
  String homeAchievementUnlocked(String titles) {
    return 'Erfolg freigeschaltet: $titles';
  }

  @override
  String get trends => 'Trends';

  @override
  String get noTrendDataYet =>
      'Noch keine Daten — logge ein paar Tage, um deinen Trend zu sehen.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get add => 'Hinzufügen';

  @override
  String get save => 'Speichern';

  @override
  String get mlUnit => 'ml';

  @override
  String get customButton => 'Eigene Menge';

  @override
  String addBeverageDialogTitle(String beverage) {
    return '$beverage hinzufügen';
  }

  @override
  String get addWaterHint => 'z. B. 330';

  @override
  String get editWaterDialogTitle => 'Menge bearbeiten';

  @override
  String get noWaterLoggedYet => 'Noch keine Getränke geloggt.';

  @override
  String mlAmount(int ml) {
    return '$ml ml';
  }

  @override
  String get beverageWater => 'Wasser';

  @override
  String get beverageCoffee => 'Kaffee';

  @override
  String get beverageTea => 'Tee';

  @override
  String beverageCreditedNote(int ml) {
    return '$ml ml angerechnet';
  }

  @override
  String beverageFactorNoteCoffee(int percent) {
    return 'Kaffee zählt zu $percent % als Flüssigkeit — Koffein wirkt leicht harntreibend.';
  }

  @override
  String beverageFactorNoteTea(int percent) {
    return 'Schwarz- und Grüntee zählen zu $percent % als Flüssigkeit — Kräuter- und Früchtetee loggst du als Wasser.';
  }

  @override
  String beverageHistorySubtitle(String beverage, String relTime) {
    return '$beverage · $relTime';
  }

  @override
  String get servingEspresso => 'Espresso';

  @override
  String get servingCup => 'Tasse';

  @override
  String get servingMug => 'Becher';

  @override
  String get servingPot => 'Kanne';

  @override
  String get servingGlass => 'Glas';

  @override
  String get servingBottle => 'Flasche';

  @override
  String get servingLargeBottle => 'Große Flasche';

  @override
  String get alcoholTabTitle => 'Alkohol';

  @override
  String get getHelpTooltip => 'Hilfe holen';

  @override
  String get alcoholWarningBanner =>
      'Alkohol ist eine Droge. Er kann süchtig machen und deiner Gesundheit schaden. Tippe oben auf das Hilfe-Symbol, wenn du Unterstützung möchtest.';

  @override
  String get bacSoberLabel => '0,0 ‰ · nüchtern';

  @override
  String get bacSoberHint =>
      'Logge unten einen Drink, um mit dem Tracking zu beginnen.';

  @override
  String bacUntilZero(String bac) {
    return '$bac ‰ · bis 0,0 ‰';
  }

  @override
  String get bacDisclaimer =>
      'Nur eine Schätzung — keine medizinische Beratung. Fahre niemals unter Alkoholeinfluss.';

  @override
  String get logADrink => 'Drink loggen';

  @override
  String get historyTitle => 'Verlauf';

  @override
  String get customDrinkButton => 'Eigener Drink';

  @override
  String get customDrinkDialogTitle => 'Eigener Drink';

  @override
  String get customDrinkNameHint => 'z. B. IPA';

  @override
  String get volumeHint => 'Menge';

  @override
  String get abvSuffix => '% Vol.';

  @override
  String get abvHint => 'Alkoholstärke';

  @override
  String get defaultDrinkName => 'Drink';

  @override
  String get drinkBeer => 'Bier';

  @override
  String get drinkSmallBeer => 'Kleines Bier';

  @override
  String get drinkWine => 'Wein';

  @override
  String get drinkSparklingWine => 'Sekt';

  @override
  String get drinkShotSpirit => 'Shot / Spirituose';

  @override
  String get drinkMixedDrink => 'Mixgetränk';

  @override
  String get drinkCocktail => 'Cocktail';

  @override
  String get sugarTabTitle => 'Zucker';

  @override
  String sugarTodayGrams(String g) {
    return '$g g Zucker heute';
  }

  @override
  String sugarLimitWarning(String limit) {
    return 'Du liegst über der von der WHO empfohlenen täglichen Zucker-Obergrenze von $limit g.';
  }

  @override
  String get logASugarDrink => 'Zuckerhaltiges Getränk loggen';

  @override
  String get customSugarDrinkButton => 'Eigenes Getränk';

  @override
  String get customSugarDrinkDialogTitle => 'Eigenes Getränk';

  @override
  String get customSugarDrinkNameHint => 'z. B. Eiskaffee';

  @override
  String get sugarPer100mlSuffix => 'g/100ml';

  @override
  String get sugarPer100mlHint => 'Zuckergehalt';

  @override
  String get noSugarDrinksLoggedYet =>
      'Noch keine zuckerhaltigen Getränke geloggt.';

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
  String get drinkLemonade => 'Limonade';

  @override
  String get drinkEnergyDrink => 'Energydrink';

  @override
  String get drinkOrangeJuice => 'Orangensaft';

  @override
  String get drinkIcedTea => 'Eistee';

  @override
  String get drinkSportsDrink => 'Sportgetränk';

  @override
  String get helpSheetTitle => 'Brauchst du Unterstützung?';

  @override
  String get helpSheetIntro =>
      'Wenn es dir schwerfällt, dein Trinken zu kontrollieren, bist du nicht allein — hier ein paar Anlaufstellen. Bei akuter Gefahr wende dich an den örtlichen Notruf.';

  @override
  String get copyLinkTooltip => 'Link kopieren';

  @override
  String get copiedToClipboard => 'In die Zwischenablage kopiert';

  @override
  String get resourceAaDetail => 'Selbsthilfegruppen weltweit';

  @override
  String get resourceSamhsaDetail =>
      'Kostenlos, vertraulich, 24/7 — 1-800-662-4357';

  @override
  String get resourceDhsDetail => 'Suchtberatung und Informationen';

  @override
  String get noDrinksLoggedYet => 'Noch keine Drinks geloggt.';

  @override
  String drinkHistorySubtitle(
    String volumeMl,
    String abvPercent,
    String relTime,
  ) {
    return '$volumeMl ml · $abvPercent% · $relTime';
  }

  @override
  String get relativeTimeJustNow => 'gerade eben';

  @override
  String relativeTimeMinutesAgo(int m) {
    return 'vor $m Min.';
  }

  @override
  String relativeTimeHoursAgo(int h) {
    return 'vor $h Std.';
  }

  @override
  String get achievementStreak3Title => '3-Tage-Streak';

  @override
  String get achievementStreak3Desc => 'Logge an 3 Tagen in Folge einen Drink.';

  @override
  String get achievementStreak7Title => '7-Tage-Streak';

  @override
  String get achievementStreak7Desc => 'Logge an 7 Tagen in Folge einen Drink.';

  @override
  String get achievementStreak30Title => '30-Tage-Streak';

  @override
  String get achievementStreak30Desc =>
      'Logge an 30 Tagen in Folge einen Drink.';

  @override
  String get achievementGoalHit5Title => 'Zielstrebig';

  @override
  String get achievementGoalHit5Desc =>
      'Erreiche 5-mal dein tägliches Trinkziel.';

  @override
  String get achievementGoalHit30Title => 'Zielmeister';

  @override
  String get achievementGoalHit30Desc =>
      'Erreiche 30-mal dein tägliches Trinkziel.';

  @override
  String get achievementDrinksLogged50Title => 'Gut hydriert';

  @override
  String get achievementDrinksLogged50Desc => 'Logge insgesamt 50 Drinks.';

  @override
  String get leaderboardTitle => 'Bestenliste';

  @override
  String get shareStreakTooltip => 'Streak teilen';

  @override
  String get addFriendTooltip => 'Freund hinzufügen';

  @override
  String get yourStreaks => 'Deine Streaks';

  @override
  String get currentStreakLabel => 'Aktueller Streak';

  @override
  String get bestStreakLabel => 'Bester Streak';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Tage',
      one: '$n Tag',
    );
    return '$_temp0';
  }

  @override
  String get achievementsTitle => 'Erfolge';

  @override
  String get friendsTitle => 'Freunde';

  @override
  String get friendsDescription =>
      'Vergleiche Streaks, indem du einen Code teilst — hier synct nichts automatisch, also teile erneut, um zu aktualisieren.';

  @override
  String get noFriendsImportedYet => 'Noch keine Freunde importiert.';

  @override
  String friendSubtitle(int current, int best, String importedRel) {
    return 'aktuell: $current · beste: $best · importiert $importedRel';
  }

  @override
  String get exportSheetTitle => 'Streak teilen';

  @override
  String get exportSheetDescription =>
      'Erstellt einen Textcode, den du über eine beliebige App an einen Freund schicken kannst. Nichts verlässt dieses Gerät, außer du teilst es selbst.';

  @override
  String get yourNameLabel => 'Dein Name';

  @override
  String get copyCodeTooltip => 'Code kopieren';

  @override
  String get codeCopiedSnackbar => 'Code kopiert';

  @override
  String get importSheetTitle => 'Freund hinzufügen';

  @override
  String get importSheetDescription =>
      'Füge den Code ein, den dir ein Freund geschickt hat.';

  @override
  String get pasteCodeHint => 'Code hier einfügen';

  @override
  String get invalidCodeError =>
      'Dieser Code sieht nicht richtig aus — prüfe ihn und versuche es erneut.';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get reminderIntervalTitle => 'Erinnerungsintervall';

  @override
  String get reminderIntervalChangeNote => 'Das wird sich bald ändern.';

  @override
  String get minutesUnit => 'Minuten';

  @override
  String get intervalHint => 'z. B. 45';

  @override
  String get fromLabel => 'Von';

  @override
  String get untilLabel => 'Bis';

  @override
  String get dailyGoalTitle => 'Tägliches Trinkziel';

  @override
  String get dailyGoalDescription =>
      'Wird genutzt, um Zielerreichungs-Erfolge auf dem Bestenliste-Tab zu tracken.';

  @override
  String get dailyGoalHint => 'z. B. 2000 (500-10000)';

  @override
  String get notificationMessageTitle => 'Benachrichtigungstext';

  @override
  String get showOnLockScreenTitle => 'Auf dem Sperrbildschirm anzeigen';

  @override
  String get showOnLockScreenDescription =>
      'Wenn aus, erscheinen Erinnerungen und ihre Schaltfläche „Getrunken“ erst, wenn das Gerät entsperrt ist.';

  @override
  String get alcoholProfileTitle => 'Alkoholprofil';

  @override
  String get alcoholProfileDescription =>
      'Wird nur genutzt, um die Blutalkohol-Schätzung im Alkohol-Tab zu personalisieren — verlässt niemals dein Gerät.';

  @override
  String get maleLabel => 'Männlich';

  @override
  String get femaleLabel => 'Weiblich';

  @override
  String get otherLabel => 'Divers';

  @override
  String get sexLabel => 'Geschlecht';

  @override
  String get ageLabel => 'Alter';

  @override
  String get yearsUnit => 'Jahre';

  @override
  String get weightLabel => 'Gewicht';

  @override
  String get kgUnit => 'kg';

  @override
  String get appearanceTitle => 'Darstellung';

  @override
  String get themeModeTitle => 'Design';

  @override
  String get themeModeSystem => 'System';

  @override
  String get themeModeLight => 'Hell';

  @override
  String get themeModeDark => 'Dunkel';

  @override
  String get useDynamicColorTitle => 'Geräte-Akzentfarbe verwenden';

  @override
  String get useDynamicColorDescription =>
      'Färbt die App in der Akzentfarbe deines Hintergrundbilds ein (Android 12+), anstelle des eingebauten Türkis.';

  @override
  String get appStyleTitle => 'App-Stil';

  @override
  String get appStyleMaterial => 'Material';

  @override
  String get appStyleCupertino => 'Cupertino';

  @override
  String get appStyleGlassDeck => 'Glass Deck';

  @override
  String get appStyleMaterialDescription =>
      'Der ursprüngliche Look: große abgerundete Karten, die sich der Akzentfarbe deines Geräts anpassen können.';

  @override
  String get appStyleCupertinoDescription =>
      'Schlicht und flach, inspiriert von iOS: grauer Hintergrund, weiße Karten und blaue Akzente.';

  @override
  String get appStyleGlassDeckDescription =>
      'Warmer Hardware-Look: cremefarbener Hintergrund, getönte Karten mit weichen Schatten, haptische Knöpfe und ein Farbstreifen.';

  @override
  String get useDynamicColorUnavailable =>
      'Nur mit dem Material-Stil verfügbar. Die anderen Stile haben eigene, feste Farben.';

  @override
  String get fontFamilyTitle => 'Schriftart';

  @override
  String get fontFamilyDefault => 'Standard';

  @override
  String get fontFamilySerif => 'Serif';

  @override
  String get fontFamilyCondensed => 'Schmal';

  @override
  String get fontFamilyMonospace => 'Monospace';

  @override
  String get healthConnectTitle => 'Health Connect';

  @override
  String get healthConnectDescription =>
      'Geloggte Getränke automatisch als Hydration-Einträge an Google Health Connect übertragen.';

  @override
  String get healthConnectSyncTitle =>
      'Getränke mit Health Connect synchronisieren';

  @override
  String get healthConnectNeedsInstallMessage =>
      'Health Connect ist nicht installiert oder muss aktualisiert werden. Bitte installieren/aktualisieren und erneut versuchen.';

  @override
  String get healthConnectPermissionDeniedMessage =>
      'Die Berechtigung für Health Connect wurde verweigert.';

  @override
  String get settingsSaved => 'Einstellungen gespeichert';

  @override
  String get errorEnterInterval =>
      'Gib ein Erinnerungsintervall in Minuten ein';

  @override
  String get errorActiveWindowOrder =>
      'Die Startzeit muss vor der Endzeit liegen';

  @override
  String errorDailyGoalRange(int min, int max) {
    return 'Gib ein tägliches Trinkziel zwischen $min und $max ml ein';
  }

  @override
  String get errorAgeWeight => 'Gib ein gültiges Alter und Gewicht ein';

  @override
  String get importFromHealthConnect => 'Aus Health Connect importieren';

  @override
  String get importFromHealthConnectDescription =>
      'Lade dein Gewicht aus Google Health Connect, um deine Alkoholberechnung zu personalisieren.';

  @override
  String get healthConnectProfileImportSuccess =>
      'Profil aus Health Connect importiert';

  @override
  String get healthConnectProfileImportFailed =>
      'Fehler beim Importieren des Profils aus Health Connect';

  @override
  String get healthConnectProfileNoData =>
      'Keine Profildaten in Health Connect verfügbar';

  @override
  String get import => 'Importieren';

  @override
  String get notificationTitle => 'Bleib hydriert 💧';

  @override
  String get notificationDefaultMessage => 'Zeit, etwas Wasser zu trinken 💧';

  @override
  String get notificationActionLabel => 'Getrunken 💧';

  @override
  String get notificationChannelDescription => 'Erinnerungen zum Trinken';

  @override
  String get scheduleTitle => 'Erinnerungsplan';

  @override
  String get scheduleDescription =>
      'Erinnerungen kommen nur an den Tagen und zu den Zeiten, die du wählst.';

  @override
  String get schedulePresetEveryDay => 'Jeden Tag';

  @override
  String get schedulePresetWorkdays => 'Werktage';

  @override
  String get schedulePresetWeekend => 'Wochenende';

  @override
  String scheduleRemindersPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Erinnerungen',
      one: '1 Erinnerung',
    );
    return '$_temp0';
  }

  @override
  String get scheduleNoReminders => 'Keine Erinnerungen';

  @override
  String get scheduleAlsoApplyTo => 'Auch übernehmen für';

  @override
  String schedulePreview(int count, int interval) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Erinnerungen am Tag',
      one: '1 Erinnerung am Tag',
    );
    return '$_temp0, alle $interval Min.';
  }

  @override
  String get done => 'Fertig';

  @override
  String get daysOffTitle => 'Freie Tage';

  @override
  String get pauseRemindersButton => 'Erinnerungen pausieren…';

  @override
  String get pauseSheetTitle => 'Erinnerungen pausieren';

  @override
  String get pauseJustToday => 'Nur heute';

  @override
  String get pauseJustTodaySubtitle => 'Ab morgen wieder';

  @override
  String get pauseUntilDate => 'Bis zu einem Datum';

  @override
  String get pauseUntilDateSubtitle => 'Wähle den Tag, an dem sie wiederkommen';

  @override
  String get pauseVacation => 'Urlaub';

  @override
  String get pauseVacationSubtitle => 'Von – bis, endet von selbst';

  @override
  String get pauseBackOnLabel => 'Wieder ab';

  @override
  String get onTheseDaysLabel => 'An diesen Tagen';

  @override
  String get behaviorNoReminders => 'Keine Erinnerungen';

  @override
  String get behaviorSundaySchedule => 'Wie sonntags';

  @override
  String pauseSummary(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count freie Tage',
      one: '1 freier Tag',
    );
    return '$_temp0 · wieder ab $date';
  }

  @override
  String get dayOffKindVacation => 'Urlaub';

  @override
  String get dayOffKindSingle => 'Freier Tag';

  @override
  String get dayOffKindPause => 'Pausiert';

  @override
  String get removeTooltip => 'Entfernen';

  @override
  String get daysOffHint =>
      'Freie Tage und Feiertage gehen dem Wochenplan vor. Vergangene freie Tage werden automatisch entfernt.';

  @override
  String get publicHolidaysTitle => 'Feiertage';

  @override
  String get holidaysSkipToggle => 'Feiertage berücksichtigen';

  @override
  String get holidaysCountryLabel => 'Land';

  @override
  String get holidaysRegionLabel => 'Region';

  @override
  String get holidaysRegionNone => 'Nur bundesweite Feiertage';

  @override
  String get countryGermany => 'Deutschland';

  @override
  String get countryFrance => 'Frankreich';

  @override
  String get countryNetherlands => 'Niederlande';

  @override
  String get onHolidaysLabel => 'An Feiertagen';

  @override
  String get nextHolidaysTitle => 'Nächste Feiertage';

  @override
  String get holidayRegionalBadge => 'Nur in einigen Regionen';

  @override
  String get holidaysOfflineNote =>
      'Wird auf deinem Handy berechnet. Keine Internetverbindung, nichts wird gesendet.';

  @override
  String get holidaysOff => 'Aus';

  @override
  String holidaysNext(String date, String name) {
    return 'Nächster: $date $name';
  }

  @override
  String get holidaySettingsLink => 'Feiertage einstellen';

  @override
  String get homeNextReminder => 'nächste Erinnerung';

  @override
  String get homeNoRemindersPlanned => 'keine Erinnerungen geplant';

  @override
  String get homeStatusWeekdayOff => 'Heute keine Erinnerungen';

  @override
  String homeStatusVacation(String date) {
    return 'Im Urlaub bis $date';
  }

  @override
  String get homeStatusPausedToday => 'Erinnerungen heute pausiert';

  @override
  String homeStatusPausedUntil(String date) {
    return 'Erinnerungen pausiert bis $date';
  }

  @override
  String get homeStatusDayOff => 'Heute frei';

  @override
  String homeStatusHoliday(String name) {
    return '$name · Feiertag';
  }

  @override
  String get homeEndDayOffNow => 'Jetzt beenden';

  @override
  String get permissionsTitle => 'Berechtigungen';

  @override
  String get permissionsDescription =>
      'Was Erinnerungen von Android brauchen. Wird jedes Mal geprüft, wenn du zur App zurückkehrst.';

  @override
  String get permissionNotificationsTitle => 'Benachrichtigungen';

  @override
  String get permissionNotificationsDescription =>
      'Nötig, damit Erinnerungen überhaupt erscheinen.';

  @override
  String get permissionExactTimingTitle => 'Pünktliche Erinnerungen';

  @override
  String get permissionExactTimingDescription =>
      'Damit Erinnerungen pünktlich kommen. Ohne diese Berechtigung kann Android sie verspätet zustellen.';

  @override
  String get permissionKeepRunningTitle => 'Erinnerungen aktiv halten';

  @override
  String get permissionKeepRunningDescription =>
      'Android pausiert Apps, die du monatelang nicht öffnest, und damit auch ihre Erinnerungen. Schalte das für BetterDrink aus.';

  @override
  String get permissionHealthConnectDescription =>
      'Schreibt eingetragenes Wasser in Health Connect. Ein- und ausschalten im Bereich Health Connect.';

  @override
  String get permissionStatusAllowed => 'Erlaubt';

  @override
  String get permissionStatusOff => 'Aus';

  @override
  String get permissionStatusOn => 'An';

  @override
  String get permissionStatusNeverPaused => 'Wird nie pausiert';

  @override
  String get permissionStatusMayBePaused => 'Kann pausiert werden';

  @override
  String get permissionAllow => 'Erlauben';

  @override
  String get permissionOpenSettings => 'Einstellungen öffnen';

  @override
  String get permissionNotificationsStillOff =>
      'Benachrichtigungen sind noch aus.';

  @override
  String get homeRemindersBlockedTitle => 'Erinnerungen kommen nicht an';

  @override
  String get homeRemindersBlockedBody =>
      'Benachrichtigungen sind ausgeschaltet.';

  @override
  String get homeRemindersBlockedFix => 'Beheben';

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String get onboardingBack => 'Zurück';

  @override
  String get onboardingContinue => 'Weiter';

  @override
  String get onboardingGetStarted => 'Los geht\'s';

  @override
  String get onboardingStart => 'Starten';

  @override
  String get onboardingWelcomeTitle => 'Willkommen bei BetterDrink';

  @override
  String get onboardingWelcomeSubtitle =>
      'Trink genug Wasser und behalte Zucker und Alkohol im Blick.';

  @override
  String get onboardingFeatureRemindersTitle => 'Sanfte Erinnerungen';

  @override
  String get onboardingFeatureRemindersBody =>
      'An den Tagen und zu den Zeiten, die du wählst';

  @override
  String get onboardingFeatureTrackTitle =>
      'Wasser, Zucker und Alkohol erfassen';

  @override
  String get onboardingFeatureTrackBody => 'Mit Tagessummen und Verläufen';

  @override
  String get onboardingFeaturePrivateTitle => 'Alles bleibt auf deinem Handy';

  @override
  String get onboardingFeaturePrivateBody =>
      'Kein Konto, keine Werbung, kein Internet';

  @override
  String get onboardingTakesAMinute => 'Dauert etwa eine Minute';

  @override
  String get onboardingLookTitle => 'Mach sie zu deiner App';

  @override
  String get onboardingLookSubtitle =>
      'Wähle einen Look. Du siehst ihn sofort.';

  @override
  String get onboardingLookFooter =>
      'Weitere Optionen später unter Einstellungen › Darstellung.';

  @override
  String get onboardingGoalTitle => 'Dein Tagesziel';

  @override
  String get onboardingGoalSubtitle => 'Wie viel möchtest du am Tag trinken?';

  @override
  String onboardingGoalGlasses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Etwa $count Gläser à 250 ml',
      one: 'Etwa 1 Glas à 250 ml',
    );
    return '$_temp0';
  }

  @override
  String get onboardingGoalNote =>
      'Etwa 2 Liter am Tag sind ein gängiger Richtwert. Bei Hitze oder Sport brauchst du mehr. Nur zur Information, keine medizinische Beratung.';

  @override
  String get onboardingRemindersTitle => 'Wann sollen wir dich erinnern?';

  @override
  String get onboardingIntervalTitle => 'Erinnere mich alle';

  @override
  String get onboardingRemindersFooter =>
      'Urlaub, freie Tage und Feiertage kannst du später in den Einstellungen festlegen.';

  @override
  String get onboardingPermissionsTitle => 'Damit Erinnerungen ankommen';

  @override
  String get onboardingPermissionsSubtitle =>
      'Android fragt dich danach. Wir fragen nur, was Erinnerungen brauchen.';

  @override
  String get onboardingPermissionsFooter =>
      'Du kannst das alles später unter Einstellungen › Berechtigungen ändern.';

  @override
  String get onboardingDoneTitle => 'Alles bereit';

  @override
  String onboardingFirstReminder(String time) {
    return 'Erste Erinnerung: $time';
  }

  @override
  String get onboardingSummaryLook => 'Look';

  @override
  String get onboardingSummaryReminders => 'Erinnerungen';

  @override
  String get onboardingSummaryInterval => 'Alle';

  @override
  String get onboardingScheduleCustom => 'Eigener Zeitplan';

  @override
  String get onboardingMoreLater =>
      'Mehr gefällig? Jederzeit später in den Einstellungen: Feiertage, Health-Connect-Synchronisierung und das Profil für die Alkohol-Schätzung.';

  @override
  String get settingsShowIntroAgain => 'Einführung erneut zeigen';

  @override
  String minutesShort(int minutes) {
    return '$minutes Min.';
  }

  @override
  String get onboardingLater => 'Später';

  @override
  String get onboardingSetUpSchedule => 'Zeitplan einrichten';

  @override
  String get onboardingWhatsNewVersion => 'Version 1.4';

  @override
  String get onboardingWhatsNewTitle => 'Was ist neu';

  @override
  String get onboardingWhatsNewSubtitle =>
      'Erinnerungen, die zu deiner Woche passen.';

  @override
  String get onboardingWhatsNewScheduleTitle => 'Wochenplan';

  @override
  String get onboardingWhatsNewScheduleBody =>
      'Andere Zeiten pro Tag oder nur werktags.';

  @override
  String get onboardingWhatsNewDaysOffTitle => 'Urlaub und freie Tage';

  @override
  String get onboardingWhatsNewDaysOffBody =>
      'Erinnerungen für einen Tag oder eine ganze Reise pausieren.';

  @override
  String get onboardingWhatsNewHolidaysTitle => 'Feiertage';

  @override
  String get onboardingWhatsNewHolidaysBody =>
      'Deutschland, Frankreich und die Niederlande, direkt auf deinem Handy berechnet.';

  @override
  String get onboardingWhatsNewPermissionsTitle =>
      'Weniger Berechtigungs-Pop-ups';

  @override
  String get onboardingWhatsNewPermissionsBody =>
      'Einmal gefragt, mit Begründung. Status in den Einstellungen.';

  @override
  String get onboardingWhatsNewFooter =>
      'Deine bisherigen Einstellungen bleiben, wie sie sind.';

  @override
  String get onboardingWelcomeBackTitle => 'Willkommen zurück!';

  @override
  String onboardingWelcomeBackAway(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Du warst $days Tage weg.',
      one: 'Du warst 1 Tag weg.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingWelcomeBackPermissions =>
      'Während du weg warst, hat Android BetterDrink womöglich pausiert oder eine Berechtigung entzogen.';

  @override
  String get onboardingWelcomeBackRescheduled =>
      'Erinnerungen sind wieder geplant';

  @override
  String onboardingNextReminder(String time) {
    return 'Nächste Erinnerung: $time';
  }

  @override
  String get onboardingStillYourSchedule => 'Passt dein Zeitplan noch?';

  @override
  String onboardingEveryMinutes(int minutes) {
    return 'alle $minutes Min.';
  }

  @override
  String get onboardingChangeSchedule => 'Ändern';

  @override
  String get habitsTitle => 'Gewohnheiten';

  @override
  String get habitsDescription =>
      'Wähle, was du reduzieren möchtest. Für jede Wahl gibt es einen Tipp des Tages im passenden Tab.';

  @override
  String get habitDrinkAlcohol => 'Alkohol';

  @override
  String get habitDrinkSugar => 'Zuckerhaltige Getränke';

  @override
  String get habitDrinkCoffee => 'Kaffee';

  @override
  String get habitGoalNone => 'Nein';

  @override
  String get habitGoalLess => 'Weniger';

  @override
  String get habitGoalStop => 'Aufhören';

  @override
  String get habitAlcoholStopWarning =>
      'Wenn du jeden Tag viel trinkst, sprich vor dem Aufhören mit einer Ärztin oder einem Arzt. Plötzlich aufzuhören kann gefährlich sein.';

  @override
  String get habitCoffeeStopNote =>
      'Am besten schrittweise: Wer auf einmal aufhört, bekommt oft Kopfschmerzen.';

  @override
  String get onboardingHabitsTitle => 'Möchtest du bei etwas kürzertreten?';

  @override
  String get onboardingHabitsSubtitle =>
      'Optional. Du bekommst einen Tipp des Tages im passenden Tab.';

  @override
  String get onboardingHabitsFooter =>
      'Unterstützende Tipps, keine medizinische Beratung. Jederzeit änderbar unter Einstellungen › Gewohnheiten.';

  @override
  String get onboardingSummaryHabits => 'Kürzertreten';

  @override
  String habitSummaryItem(String drink, String goal) {
    return '$drink: $goal';
  }

  @override
  String get habitSummaryNone => 'Nichts';

  @override
  String get tipOfTheDayTitle => 'Tipp des Tages';

  @override
  String get tipHideToday => 'Für heute ausblenden';

  @override
  String get tipGetHelp => 'Hilfe finden';

  @override
  String get onboardingWhatsNewTipsTitle => 'Tipps zum Reduzieren';

  @override
  String get onboardingWhatsNewTipsBody =>
      'Optional: ein Tipp pro Tag zu Alkohol, zuckerhaltigen Getränken oder Kaffee.';

  @override
  String get tipAlcoholLess1 =>
      'Plane jede Woche ein paar alkoholfreie Tage ein und trag sie in deinen Kalender ein.';

  @override
  String get tipAlcoholLess2 =>
      'Trink zwischen zwei alkoholischen Getränken ein Glas Wasser.';

  @override
  String get tipAlcoholLess3 =>
      'Nimm kleinere Gläser oder Flaschen. Ein kleines Bier statt eines großen summiert sich.';

  @override
  String get tipAlcoholLess4 =>
      'Leg vor dem Ausgehen fest, wie viele Getränke es werden, und bleib dabei.';

  @override
  String get tipAlcoholLess5 =>
      'Probier bei der nächsten Runde ein alkoholfreies Bier, einen alkoholfreien Wein oder einen Mocktail.';

  @override
  String get tipAlcoholLess6 =>
      'Iss vor und während des Trinkens und trink langsam.';

  @override
  String get tipAlcoholLess7 =>
      'Trag hier jedes Getränk ein. Die Wochensumme zu sehen hilft oft schon.';

  @override
  String get tipAlcoholLess8 =>
      'Achte darauf, wann du aus Gewohnheit trinkst, etwa nach der Arbeit, und plane für diesen Moment etwas anderes.';

  @override
  String get tipAlcoholLess9 =>
      'Leichtere Getränke helfen auch: Schau auf die Prozentangabe auf dem Etikett.';

  @override
  String get tipAlcoholLess10 =>
      'Du darfst einfach „Nein danke“ sagen. Erklären musst du nichts.';

  @override
  String get tipAlcoholStop1 =>
      'Bevor du anfängst: Wenn du viel getrunken hast, kann dir eine Ärztin oder ein Arzt helfen, sicher aufzuhören.';

  @override
  String get tipAlcoholStop2 =>
      'Erzähl jemandem, dem du vertraust, dass du aufhörst. Unterstützung macht es leichter.';

  @override
  String get tipAlcoholStop3 =>
      'Räum den Alkohol aus deiner Wohnung, damit er nicht die einfachste Wahl ist.';

  @override
  String get tipAlcoholStop4 =>
      'Halte ein alkoholfreies Lieblingsgetränk für die Momente bereit, in denen du sonst trinken würdest.';

  @override
  String get tipAlcoholStop5 =>
      'Das Verlangen vergeht meist nach einer Weile. Ein Spaziergang oder ein Glas Wasser hilft beim Durchhalten.';

  @override
  String get tipAlcoholStop6 =>
      'Überleg dir, in welchen Situationen du trinken möchtest, und plane, wie du damit umgehst.';

  @override
  String get tipAlcoholStop7 =>
      'Zähl deine alkoholfreien Tage. Jeder einzelne ist ein Fortschritt.';

  @override
  String get tipAlcoholStop8 =>
      'Ein Ausrutscher macht deinen Fortschritt nicht zunichte. Fang am nächsten Tag einfach wieder an.';

  @override
  String get tipAlcoholStop9 =>
      'Viele merken nach ein paar Wochen, dass sie besser schlafen und mehr Energie haben. Achte darauf.';

  @override
  String get tipAlcoholStop10 =>
      'Du musst das nicht allein schaffen: Unter „Hilfe finden“ stehen Anlaufstellen.';

  @override
  String get tipSugarLess1 =>
      'Ersetze jeden Tag ein Erfrischungsgetränk durch Wasser oder Sprudel.';

  @override
  String get tipSugarLess2 =>
      'Ungesüßter Tee, heiß oder kalt, ist eine gute Alternative zu süßen Getränken.';

  @override
  String get tipSugarLess3 =>
      'Verdünne Saft mit Wasser, zum Anfang halb und halb.';

  @override
  String get tipSugarLess4 =>
      'Gib Zitrone, Minze oder Gurke ins Wasser: Geschmack ohne Zucker.';

  @override
  String get tipSugarLess5 =>
      'Lies die Etiketten: Viele Getränke enthalten mehr Zucker als gedacht.';

  @override
  String get tipSugarLess6 =>
      'Nimm die kleinere Größe, wenn du ein süßes Getränk kaufst.';

  @override
  String get tipSugarLess7 =>
      'Nimm etwas weniger Zucker in Kaffee oder Tee. Dein Geschmack gewöhnt sich in ein paar Wochen daran.';

  @override
  String get tipSugarLess8 =>
      'Hab eine Flasche Wasser dabei, damit nicht nur ein süßes Getränk zur Hand ist.';

  @override
  String get tipSugarLess9 =>
      'Smoothies und „gesunde“ Getränke können auch sehr zuckerhaltig sein. Schau auf die Gramm.';

  @override
  String get tipSugarLess10 =>
      'Trag deine süßen Getränke hier ein, um zu sehen, woher der meiste Zucker kommt.';

  @override
  String get tipSugarStop1 =>
      'Such dir einen Ersatz aus: Sprudel, ungesüßten Tee oder Wasser mit Obst.';

  @override
  String get tipSugarStop2 =>
      'Hab keine süßen Getränke zu Hause, dann ist Wasser die einfache Wahl.';

  @override
  String get tipSugarStop3 =>
      'Die Lust auf süße Getränke lässt oft nach ein paar Wochen nach.';

  @override
  String get tipSugarStop4 =>
      'Gesüßte Kaffeegetränke zählen auch. Probier deinen ohne Sirup oder Zucker.';

  @override
  String get tipSugarStop5 =>
      'Fehlt dir das Prickeln? Sprudel mit einer Scheibe Limette kommt nah dran.';

  @override
  String get tipSugarStop6 =>
      'Für manche sind Light-Getränke ein hilfreicher Zwischenschritt.';

  @override
  String get tipSugarStop7 =>
      'Wenn du Lust auf etwas Süßes hast, trink zuerst ein Glas Wasser.';

  @override
  String get tipSugarStop8 =>
      'Erzähl es Freunden und Familie, damit sie dir etwas anderes anbieten.';

  @override
  String get tipSugarStop9 =>
      'Plane voraus für Orte, an denen es überall süße Getränke gibt, etwa Partys.';

  @override
  String get tipSugarStop10 =>
      'Jeder Tag ohne süße Getränke zählt. Bleib dran.';

  @override
  String get tipCoffeeLess1 =>
      'Reduziere schrittweise, etwa alle paar Tage eine Tasse weniger, um Kopfschmerzen zu vermeiden.';

  @override
  String get tipCoffeeLess2 =>
      'Probier Halb-und-halb: normalen Kaffee mit entkoffeiniertem gemischt.';

  @override
  String get tipCoffeeLess3 =>
      'Kein Kaffee ab dem frühen Nachmittag hilft beim Schlafen.';

  @override
  String get tipCoffeeLess4 => 'Nimm eine kleine Tasse statt einer großen.';

  @override
  String get tipCoffeeLess5 =>
      'Trink vor dem Kaffee ein Glas Wasser. Durst kann sich wie Müdigkeit anfühlen.';

  @override
  String get tipCoffeeLess6 =>
      'Mach die zweite oder dritte Tasse entkoffeiniert.';

  @override
  String get tipCoffeeLess7 =>
      'Ersetze jeden Tag einen Kaffee durch einen Kräutertee.';

  @override
  String get tipCoffeeLess8 =>
      'Ein kurzer Spaziergang oder frische Luft machen auch wach.';

  @override
  String get tipCoffeeLess9 =>
      'Energydrinks, Cola und schwarzer oder grüner Tee enthalten ebenfalls Koffein.';

  @override
  String get tipCoffeeLess10 =>
      'Achte darauf, welche Tassen du wirklich genießt, und behalte die.';

  @override
  String get tipCoffeeStop1 =>
      'Hör schrittweise auf statt auf einmal: Plötzlich aufzuhören verursacht oft ein paar Tage Kopfschmerzen.';

  @override
  String get tipCoffeeStop2 =>
      'Ersetze eine Tasse nach der anderen durch entkoffeinierten Kaffee.';

  @override
  String get tipCoffeeStop3 =>
      'Kopfschmerzen und Müdigkeit ohne Koffein lassen meist innerhalb etwa einer Woche nach.';

  @override
  String get tipCoffeeStop4 =>
      'Trink genug Wasser, während du reduzierst. Das kann gegen Kopfschmerzen helfen.';

  @override
  String get tipCoffeeStop5 =>
      'Behalte ein warmes Getränk für deine Kaffeemomente: Kräutertee, Rooibos oder warme Milch.';

  @override
  String get tipCoffeeStop6 =>
      'Geh in den ersten Wochen etwas früher ins Bett.';

  @override
  String get tipCoffeeStop7 =>
      'Achte auf Koffein in Tee, Cola, Energydrinks und Schokolade.';

  @override
  String get tipCoffeeStop8 =>
      'Behalte dein Kaffeeritual und ändere nur, was in der Tasse ist: Entkoffeinierter schmeckt fast gleich.';

  @override
  String get tipCoffeeStop9 =>
      'Tageslicht und etwas Bewegung am Morgen helfen, ohne Kaffee wach zu werden.';

  @override
  String get tipCoffeeStop10 =>
      'Viele merken nach ein paar Wochen ohne Koffein, dass sie besser schlafen.';
}
