// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get navHydration => 'Drinken';

  @override
  String get navSugar => 'Suiker';

  @override
  String get navAlcohol => 'Alcohol';

  @override
  String get navLeaderboard => 'Ranglijst';

  @override
  String get navSettings => 'Instellingen';

  @override
  String get homeAppBarTitle => 'BetterDrink';

  @override
  String get homeReminderDue => 'tijd om te drinken';

  @override
  String get homeUntilNextReminder => 'tot de volgende herinnering';

  @override
  String get homeNow => 'Nu';

  @override
  String homeTodayMl(int ml) {
    return '$ml ml vandaag';
  }

  @override
  String homeTodayPouredNote(int ml) {
    return 'van $ml ml aan drankjes';
  }

  @override
  String homeAchievementUnlocked(String titles) {
    return 'Prestatie ontgrendeld: $titles';
  }

  @override
  String get trends => 'Trends';

  @override
  String get noTrendDataYet =>
      'Nog geen gegevens — houd een paar dagen bij om je trend te zien.';

  @override
  String get cancel => 'Annuleren';

  @override
  String get add => 'Toevoegen';

  @override
  String get save => 'Opslaan';

  @override
  String get mlUnit => 'ml';

  @override
  String get customButton => 'Aangepast';

  @override
  String addBeverageDialogTitle(String beverage) {
    return '$beverage toevoegen';
  }

  @override
  String get addWaterHint => 'bijv. 330';

  @override
  String get editWaterDialogTitle => 'Hoeveelheid bewerken';

  @override
  String get noWaterLoggedYet => 'Nog geen drankjes geregistreerd.';

  @override
  String mlAmount(int ml) {
    return '$ml ml';
  }

  @override
  String get beverageWater => 'Water';

  @override
  String get beverageCoffee => 'Koffie';

  @override
  String get beverageTea => 'Thee';

  @override
  String beverageCreditedNote(int ml) {
    return '$ml ml meegeteld';
  }

  @override
  String beverageFactorNoteCoffee(int percent) {
    return 'Koffie telt voor $percent% als vocht — cafeïne werkt licht vochtafdrijvend.';
  }

  @override
  String beverageFactorNoteTea(int percent) {
    return 'Zwarte en groene thee tellen voor $percent% als vocht — registreer kruiden- of vruchtenthee als water.';
  }

  @override
  String beverageHistorySubtitle(String beverage, String relTime) {
    return '$beverage · $relTime';
  }

  @override
  String get servingEspresso => 'Espresso';

  @override
  String get servingCup => 'Kopje';

  @override
  String get servingMug => 'Mok';

  @override
  String get servingPot => 'Pot';

  @override
  String get servingGlass => 'Glas';

  @override
  String get servingBottle => 'Fles';

  @override
  String get servingLargeBottle => 'Grote fles';

  @override
  String get alcoholTabTitle => 'Alcohol';

  @override
  String get getHelpTooltip => 'Hulp zoeken';

  @override
  String get alcoholWarningBanner =>
      'Alcohol is een drug. Het kan verslavend zijn en schadelijk voor je gezondheid. Tik bovenaan op het hulppictogram als je ondersteuning wilt.';

  @override
  String get bacSoberLabel => '0,0‰ · nuchter';

  @override
  String get bacSoberHint =>
      'Registreer hieronder een drankje om te beginnen met bijhouden.';

  @override
  String bacUntilZero(String bac) {
    return '$bac‰ · tot 0,0‰';
  }

  @override
  String get bacDisclaimer =>
      'Alleen een schatting — geen medisch advies. Rijd nooit onder invloed.';

  @override
  String get logADrink => 'Drankje registreren';

  @override
  String get historyTitle => 'Geschiedenis';

  @override
  String get customDrinkButton => 'Eigen drankje';

  @override
  String get customDrinkDialogTitle => 'Eigen drankje';

  @override
  String get customDrinkNameHint => 'bijv. IPA';

  @override
  String get volumeHint => 'Hoeveelheid';

  @override
  String get abvSuffix => '% vol.';

  @override
  String get abvHint => 'Alcoholpercentage';

  @override
  String get defaultDrinkName => 'Drankje';

  @override
  String get drinkBeer => 'Bier';

  @override
  String get drinkSmallBeer => 'Klein biertje';

  @override
  String get drinkWine => 'Wijn';

  @override
  String get drinkSparklingWine => 'Mousserende wijn';

  @override
  String get drinkShotSpirit => 'Shot / sterkedrank';

  @override
  String get drinkMixedDrink => 'Longdrink';

  @override
  String get drinkCocktail => 'Cocktail';

  @override
  String get sugarTabTitle => 'Suiker';

  @override
  String sugarTodayGrams(String g) {
    return '$g g suiker vandaag';
  }

  @override
  String sugarLimitWarning(String limit) {
    return 'Je zit boven de door de WHO aanbevolen dagelijkse suikerlimiet van $limit g.';
  }

  @override
  String get logASugarDrink => 'Suikerhoudend drankje registreren';

  @override
  String get customSugarDrinkButton => 'Eigen drankje';

  @override
  String get customSugarDrinkDialogTitle => 'Eigen drankje';

  @override
  String get customSugarDrinkNameHint => 'bijv. IJskoffie';

  @override
  String get sugarPer100mlSuffix => 'g/100 ml';

  @override
  String get sugarPer100mlHint => 'Suikergehalte';

  @override
  String get noSugarDrinksLoggedYet =>
      'Nog geen suikerhoudende drankjes geregistreerd.';

  @override
  String sugarHistorySubtitle(
    String volumeMl,
    String sugarPer100ml,
    String relTime,
  ) {
    return '$volumeMl ml · $sugarPer100ml g/100 ml · $relTime';
  }

  @override
  String get drinkCola => 'Cola';

  @override
  String get drinkLemonade => 'Limonade';

  @override
  String get drinkEnergyDrink => 'Energiedrank';

  @override
  String get drinkOrangeJuice => 'Sinaasappelsap';

  @override
  String get drinkIcedTea => 'IJsthee';

  @override
  String get drinkSportsDrink => 'Sportdrank';

  @override
  String get helpSheetTitle => 'Ondersteuning nodig?';

  @override
  String get helpSheetIntro =>
      'Als je moeite hebt om je drinken onder controle te houden, ben je niet de enige — hier zijn een paar plekken om te beginnen. Ben je in direct gevaar? Neem dan contact op met de lokale hulpdiensten.';

  @override
  String get copyLinkTooltip => 'Link kopiëren';

  @override
  String get copiedToClipboard => 'Gekopieerd naar klembord';

  @override
  String get resourceAaDetail => 'Zelfhulpbijeenkomsten wereldwijd';

  @override
  String get resourceSamhsaDetail =>
      'Gratis, vertrouwelijk, 24/7 — 1-800-662-4357';

  @override
  String get resourceDhsDetail => 'Verslavingsadvies en informatie';

  @override
  String get noDrinksLoggedYet => 'Nog geen drankjes geregistreerd.';

  @override
  String drinkHistorySubtitle(
    String volumeMl,
    String abvPercent,
    String relTime,
  ) {
    return '$volumeMl ml · $abvPercent% · $relTime';
  }

  @override
  String get relativeTimeJustNow => 'zojuist';

  @override
  String relativeTimeMinutesAgo(int m) {
    return '$m min. geleden';
  }

  @override
  String relativeTimeHoursAgo(int h) {
    return '$h uur geleden';
  }

  @override
  String get achievementStreak3Title => 'Reeks van 3 dagen';

  @override
  String get achievementStreak3Desc => 'Registreer 3 dagen op rij een drankje.';

  @override
  String get achievementStreak7Title => 'Reeks van 7 dagen';

  @override
  String get achievementStreak7Desc => 'Registreer 7 dagen op rij een drankje.';

  @override
  String get achievementStreak30Title => 'Reeks van 30 dagen';

  @override
  String get achievementStreak30Desc =>
      'Registreer 30 dagen op rij een drankje.';

  @override
  String get achievementGoalHit5Title => 'Doelgericht';

  @override
  String get achievementGoalHit5Desc => 'Haal 5 keer je dagelijkse drinkdoel.';

  @override
  String get achievementGoalHit30Title => 'Topscorer';

  @override
  String get achievementGoalHit30Desc =>
      'Haal 30 keer je dagelijkse drinkdoel.';

  @override
  String get achievementDrinksLogged50Title => 'Goed gehydrateerd';

  @override
  String get achievementDrinksLogged50Desc =>
      'Registreer in totaal 50 drankjes.';

  @override
  String get leaderboardTitle => 'Ranglijst';

  @override
  String get shareStreakTooltip => 'Deel je reeks';

  @override
  String get addFriendTooltip => 'Vriend toevoegen';

  @override
  String get yourStreaks => 'Jouw reeksen';

  @override
  String get currentStreakLabel => 'Huidige reeks';

  @override
  String get bestStreakLabel => 'Beste reeks';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dagen',
      one: '$n dag',
    );
    return '$_temp0';
  }

  @override
  String get achievementsTitle => 'Prestaties';

  @override
  String get friendsTitle => 'Vrienden';

  @override
  String get friendsDescription =>
      'Vergelijk reeksen door een code te delen — hier wordt niets automatisch gesynchroniseerd, dus deel opnieuw om bij te werken.';

  @override
  String get noFriendsImportedYet => 'Nog geen vrienden geïmporteerd.';

  @override
  String friendSubtitle(int current, int best, String importedRel) {
    return 'huidig: $current · beste: $best · geïmporteerd $importedRel';
  }

  @override
  String get exportSheetTitle => 'Deel je reeks';

  @override
  String get exportSheetDescription =>
      'Maakt een tekstcode die je via elke app naar een vriend kunt sturen. Er verlaat niets dit apparaat, tenzij je het zelf deelt.';

  @override
  String get yourNameLabel => 'Je naam';

  @override
  String get copyCodeTooltip => 'Code kopiëren';

  @override
  String get codeCopiedSnackbar => 'Code gekopieerd';

  @override
  String get importSheetTitle => 'Vriend toevoegen';

  @override
  String get importSheetDescription =>
      'Plak de code die een vriend met je heeft gedeeld.';

  @override
  String get pasteCodeHint => 'Plak de code hier';

  @override
  String get invalidCodeError =>
      'Die code lijkt niet te kloppen — controleer hem en probeer het opnieuw.';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get reminderIntervalTitle => 'Herinneringsinterval';

  @override
  String get reminderIntervalChangeNote => 'Dit verandert binnenkort.';

  @override
  String get minutesUnit => 'minuten';

  @override
  String get intervalHint => 'bijv. 45';

  @override
  String get fromLabel => 'Van';

  @override
  String get untilLabel => 'Tot';

  @override
  String get dailyGoalTitle => 'Dagelijks drinkdoel';

  @override
  String get dailyGoalDescription =>
      'Wordt gebruikt om doelprestaties bij te houden op het tabblad Ranglijst.';

  @override
  String get dailyGoalHint => 'bijv. 2000 (500-10000)';

  @override
  String get notificationMessageTitle => 'Meldingstekst';

  @override
  String get showOnLockScreenTitle => 'Tonen op vergrendelscherm';

  @override
  String get showOnLockScreenDescription =>
      'Als dit uit staat, verschijnen herinneringen en hun knop \'Gedronken\' pas als het apparaat ontgrendeld is.';

  @override
  String get alcoholProfileTitle => 'Alcoholprofiel';

  @override
  String get alcoholProfileDescription =>
      'Wordt alleen gebruikt om de schatting van je bloedalcoholgehalte op het tabblad Alcohol te personaliseren — het verlaat nooit je apparaat.';

  @override
  String get maleLabel => 'Man';

  @override
  String get femaleLabel => 'Vrouw';

  @override
  String get otherLabel => 'Anders';

  @override
  String get sexLabel => 'Geslacht';

  @override
  String get ageLabel => 'Leeftijd';

  @override
  String get yearsUnit => 'jaar';

  @override
  String get weightLabel => 'Gewicht';

  @override
  String get kgUnit => 'kg';

  @override
  String get appearanceTitle => 'Weergave';

  @override
  String get themeModeTitle => 'Thema';

  @override
  String get themeModeSystem => 'Systeem';

  @override
  String get themeModeLight => 'Licht';

  @override
  String get themeModeDark => 'Donker';

  @override
  String get useDynamicColorTitle => 'Accentkleur van apparaat gebruiken';

  @override
  String get useDynamicColorDescription =>
      'Geef de app de accentkleur van je achtergrond (Android 12+) in plaats van het ingebouwde blauwgroen.';

  @override
  String get appStyleTitle => 'App-stijl';

  @override
  String get appStyleMaterial => 'Material';

  @override
  String get appStyleCupertino => 'Cupertino';

  @override
  String get appStyleGlassDeck => 'Glass Deck';

  @override
  String get appStyleMaterialDescription =>
      'De oorspronkelijke look: grote afgeronde kaarten die de accentkleur van je apparaat kunnen volgen.';

  @override
  String get appStyleCupertinoDescription =>
      'Strak en plat, geïnspireerd op iOS: grijze achtergrond, witte kaarten en blauwe accenten.';

  @override
  String get appStyleGlassDeckDescription =>
      'Warme hardware-look: crèmekleurige achtergrond, getinte kaarten met zachte schaduwen, tastbare knoppen en een kleurstreep.';

  @override
  String get useDynamicColorUnavailable =>
      'Alleen beschikbaar met de Material-stijl. De andere stijlen hebben hun eigen vaste kleuren.';

  @override
  String get fontFamilyTitle => 'Lettertype';

  @override
  String get fontFamilyDefault => 'Standaard';

  @override
  String get fontFamilySerif => 'Schreef';

  @override
  String get fontFamilyCondensed => 'Smal';

  @override
  String get fontFamilyMonospace => 'Monospace';

  @override
  String get healthConnectTitle => 'Health Connect';

  @override
  String get healthConnectDescription =>
      'Geregistreerde drankjes automatisch als hydratatiegegevens naar Google Health Connect schrijven.';

  @override
  String get healthConnectSyncTitle =>
      'Drankjes synchroniseren met Health Connect';

  @override
  String get healthConnectNeedsInstallMessage =>
      'Health Connect is niet geïnstalleerd of moet worden bijgewerkt. Installeer of update het en probeer het opnieuw.';

  @override
  String get healthConnectPermissionDeniedMessage =>
      'Toestemming voor Health Connect is geweigerd.';

  @override
  String get settingsSaved => 'Instellingen opgeslagen';

  @override
  String get errorEnterInterval =>
      'Voer een herinneringsinterval in minuten in';

  @override
  String get errorActiveWindowOrder =>
      'De starttijd moet vóór de eindtijd liggen';

  @override
  String errorDailyGoalRange(int min, int max) {
    return 'Voer een dagelijks drinkdoel in tussen $min en $max ml';
  }

  @override
  String get errorAgeWeight =>
      'Voer een geldige leeftijd en een geldig gewicht in';

  @override
  String get importFromHealthConnect => 'Importeren uit Health Connect';

  @override
  String get importFromHealthConnectDescription =>
      'Laad je gewicht uit Google Health Connect om de schatting van je bloedalcoholgehalte te personaliseren.';

  @override
  String get healthConnectProfileImportSuccess =>
      'Profiel geïmporteerd uit Health Connect';

  @override
  String get healthConnectProfileImportFailed =>
      'Profiel importeren uit Health Connect is mislukt';

  @override
  String get healthConnectProfileNoData =>
      'Geen profielgegevens beschikbaar in Health Connect';

  @override
  String get import => 'Importeren';

  @override
  String get notificationTitle => 'Blijf gehydrateerd 💧';

  @override
  String get notificationDefaultMessage => 'Tijd om wat water te drinken 💧';

  @override
  String get notificationActionLabel => 'Gedronken 💧';

  @override
  String get notificationChannelDescription =>
      'Herinneringen om water te drinken';

  @override
  String get scheduleTitle => 'Herinneringsschema';

  @override
  String get scheduleDescription =>
      'Herinneringen komen alleen op de dagen en tijden die je kiest.';

  @override
  String get schedulePresetEveryDay => 'Elke dag';

  @override
  String get schedulePresetWorkdays => 'Werkdagen';

  @override
  String get schedulePresetWeekend => 'Weekend';

  @override
  String scheduleRemindersPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count herinneringen',
      one: '1 herinnering',
    );
    return '$_temp0';
  }

  @override
  String get scheduleNoReminders => 'Geen herinneringen';

  @override
  String get scheduleAlsoApplyTo => 'Ook toepassen op';

  @override
  String schedulePreview(int count, int interval) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count herinneringen per dag',
      one: '1 herinnering per dag',
    );
    return '$_temp0, elke $interval min';
  }

  @override
  String get done => 'Klaar';

  @override
  String get daysOffTitle => 'Vrije dagen';

  @override
  String get pauseRemindersButton => 'Herinneringen pauzeren…';

  @override
  String get pauseSheetTitle => 'Herinneringen pauzeren';

  @override
  String get pauseJustToday => 'Alleen vandaag';

  @override
  String get pauseJustTodaySubtitle => 'Morgen weer';

  @override
  String get pauseUntilDate => 'Tot een datum';

  @override
  String get pauseUntilDateSubtitle => 'Kies de dag waarop ze terugkomen';

  @override
  String get pauseVacation => 'Vakantie';

  @override
  String get pauseVacationSubtitle => 'Van – tot, stopt vanzelf';

  @override
  String get pauseBackOnLabel => 'Weer vanaf';

  @override
  String get onTheseDaysLabel => 'Op deze dagen';

  @override
  String get behaviorNoReminders => 'Geen herinneringen';

  @override
  String get behaviorSundaySchedule => 'Als op zondag';

  @override
  String pauseSummary(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vrije dagen',
      one: '1 vrije dag',
    );
    return '$_temp0 · weer vanaf $date';
  }

  @override
  String get dayOffKindVacation => 'Vakantie';

  @override
  String get dayOffKindSingle => 'Vrije dag';

  @override
  String get dayOffKindPause => 'Gepauzeerd';

  @override
  String get removeTooltip => 'Verwijderen';

  @override
  String get daysOffHint =>
      'Vrije dagen en feestdagen gaan voor het weekschema. Voorbije vrije dagen worden automatisch verwijderd.';

  @override
  String get publicHolidaysTitle => 'Feestdagen';

  @override
  String get holidaysSkipToggle => 'Rekening houden met feestdagen';

  @override
  String get holidaysCountryLabel => 'Land';

  @override
  String get holidaysRegionLabel => 'Regio';

  @override
  String get holidaysRegionNone => 'Alleen landelijke feestdagen';

  @override
  String get countryGermany => 'Duitsland';

  @override
  String get countryFrance => 'Frankrijk';

  @override
  String get countryNetherlands => 'Nederland';

  @override
  String get onHolidaysLabel => 'Op feestdagen';

  @override
  String get nextHolidaysTitle => 'Volgende feestdagen';

  @override
  String get holidayRegionalBadge => 'Alleen sommige regio\'s';

  @override
  String get holidaysOfflineNote =>
      'Berekend op je telefoon. Geen internetverbinding, er wordt niets verstuurd.';

  @override
  String get holidaysOff => 'Uit';

  @override
  String holidaysNext(String date, String name) {
    return 'Volgende: $date $name';
  }

  @override
  String get holidaySettingsLink => 'Feestdagen instellen';

  @override
  String get homeNextReminder => 'volgende herinnering';

  @override
  String get homeNoRemindersPlanned => 'geen herinneringen gepland';

  @override
  String get homeStatusWeekdayOff => 'Vandaag geen herinneringen';

  @override
  String homeStatusVacation(String date) {
    return 'Op vakantie tot $date';
  }

  @override
  String get homeStatusPausedToday => 'Herinneringen vandaag gepauzeerd';

  @override
  String homeStatusPausedUntil(String date) {
    return 'Herinneringen gepauzeerd tot $date';
  }

  @override
  String get homeStatusDayOff => 'Vandaag vrij';

  @override
  String homeStatusHoliday(String name) {
    return '$name · feestdag';
  }

  @override
  String get homeEndDayOffNow => 'Nu beëindigen';

  @override
  String get permissionsTitle => 'Machtigingen';

  @override
  String get permissionsDescription =>
      'Wat herinneringen van Android nodig hebben. Wordt elke keer gecontroleerd als je terugkomt in de app.';

  @override
  String get permissionNotificationsTitle => 'Meldingen';

  @override
  String get permissionNotificationsDescription =>
      'Nodig om herinneringen te kunnen tonen.';

  @override
  String get permissionExactTimingTitle => 'Precieze tijd';

  @override
  String get permissionExactTimingDescription =>
      'Zodat herinneringen op tijd komen. Zonder deze machtiging kan Android ze te laat bezorgen.';

  @override
  String get permissionKeepRunningTitle => 'Herinneringen actief houden';

  @override
  String get permissionKeepRunningDescription =>
      'Android pauzeert apps die je maandenlang niet opent, en daarmee ook hun herinneringen. Zet dat uit voor BetterDrink.';

  @override
  String get permissionHealthConnectDescription =>
      'Schrijft gelogd water naar Health Connect. Zet het aan of uit in het onderdeel Health Connect.';

  @override
  String get permissionStatusAllowed => 'Toegestaan';

  @override
  String get permissionStatusOff => 'Uit';

  @override
  String get permissionStatusOn => 'Aan';

  @override
  String get permissionStatusNeverPaused => 'Wordt nooit gepauzeerd';

  @override
  String get permissionStatusMayBePaused => 'Kan worden gepauzeerd';

  @override
  String get permissionAllow => 'Toestaan';

  @override
  String get permissionOpenSettings => 'Instellingen openen';

  @override
  String get permissionNotificationsStillOff => 'Meldingen staan nog uit.';

  @override
  String get homeRemindersBlockedTitle => 'Herinneringen komen niet aan';

  @override
  String get homeRemindersBlockedBody => 'Meldingen staan uit.';

  @override
  String get homeRemindersBlockedFix => 'Oplossen';

  @override
  String get onboardingSkip => 'Overslaan';

  @override
  String get onboardingBack => 'Terug';

  @override
  String get onboardingContinue => 'Doorgaan';

  @override
  String get onboardingGetStarted => 'Aan de slag';

  @override
  String get onboardingStart => 'Starten';

  @override
  String get onboardingWelcomeTitle => 'Welkom bij BetterDrink';

  @override
  String get onboardingWelcomeSubtitle =>
      'Drink genoeg water en houd suiker en alcohol in de gaten.';

  @override
  String get onboardingFeatureRemindersTitle => 'Vriendelijke herinneringen';

  @override
  String get onboardingFeatureRemindersBody =>
      'Op de dagen en uren die jij kiest';

  @override
  String get onboardingFeatureTrackTitle => 'Houd water, suiker en alcohol bij';

  @override
  String get onboardingFeatureTrackBody => 'Met dagtotalen en trends';

  @override
  String get onboardingFeaturePrivateTitle => 'Alles blijft op je telefoon';

  @override
  String get onboardingFeaturePrivateBody =>
      'Geen account, geen advertenties, geen internet';

  @override
  String get onboardingTakesAMinute => 'Duurt ongeveer een minuut';

  @override
  String get onboardingLookTitle => 'Maak het van jou';

  @override
  String get onboardingLookSubtitle => 'Kies een stijl. Je ziet hem meteen.';

  @override
  String get onboardingLookFooter =>
      'Meer opties later in Instellingen › Weergave.';

  @override
  String get onboardingGoalTitle => 'Je dagdoel';

  @override
  String get onboardingGoalSubtitle => 'Hoeveel wil je per dag drinken?';

  @override
  String onboardingGoalGlasses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ongeveer $count glazen van 250 ml',
      one: 'Ongeveer 1 glas van 250 ml',
    );
    return '$_temp0';
  }

  @override
  String get onboardingGoalNote =>
      'Ongeveer 2 liter per dag is een gangbare richtlijn. Als het warm is of je sport, heb je meer nodig. Alleen ter informatie, geen medisch advies.';

  @override
  String get onboardingRemindersTitle => 'Wanneer moeten we je herinneren?';

  @override
  String get onboardingIntervalTitle => 'Herinner me elke';

  @override
  String get onboardingRemindersFooter =>
      'Vakanties, vrije dagen en feestdagen stel je later in bij Instellingen.';

  @override
  String get onboardingPermissionsTitle => 'Zodat herinneringen aankomen';

  @override
  String get onboardingPermissionsSubtitle =>
      'Android vraagt je hierom. We vragen alleen wat herinneringen nodig hebben.';

  @override
  String get onboardingPermissionsFooter =>
      'Je kunt dit allemaal later wijzigen in Instellingen › Machtigingen.';

  @override
  String get onboardingDoneTitle => 'Je bent er klaar voor';

  @override
  String onboardingFirstReminder(String time) {
    return 'Eerste herinnering: $time';
  }

  @override
  String get onboardingSummaryLook => 'Stijl';

  @override
  String get onboardingSummaryReminders => 'Herinneringen';

  @override
  String get onboardingSummaryInterval => 'Elke';

  @override
  String get onboardingScheduleCustom => 'Eigen schema';

  @override
  String get onboardingMoreLater =>
      'Meer nodig? Altijd later in Instellingen: feestdagen, Health Connect-synchronisatie en het profiel voor de alcoholschatting.';

  @override
  String get settingsShowIntroAgain => 'Introductie opnieuw tonen';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get onboardingLater => 'Later';

  @override
  String get onboardingSetUpSchedule => 'Schema instellen';

  @override
  String get onboardingWhatsNewVersion => 'Versie 1.4';

  @override
  String get onboardingWhatsNewTitle => 'Wat is er nieuw';

  @override
  String get onboardingWhatsNewSubtitle =>
      'Herinneringen die bij je week passen.';

  @override
  String get onboardingWhatsNewScheduleTitle => 'Weekschema';

  @override
  String get onboardingWhatsNewScheduleBody =>
      'Andere tijden per dag, of alleen op werkdagen.';

  @override
  String get onboardingWhatsNewDaysOffTitle => 'Vakanties en vrije dagen';

  @override
  String get onboardingWhatsNewDaysOffBody =>
      'Pauzeer herinneringen voor een dag of een hele reis.';

  @override
  String get onboardingWhatsNewHolidaysTitle => 'Feestdagen';

  @override
  String get onboardingWhatsNewHolidaysBody =>
      'Duitsland, Frankrijk en Nederland, berekend op je telefoon.';

  @override
  String get onboardingWhatsNewPermissionsTitle => 'Minder toestemmingsvragen';

  @override
  String get onboardingWhatsNewPermissionsBody =>
      'Eén keer gevraagd, met uitleg. Status in Instellingen.';

  @override
  String get onboardingWhatsNewFooter =>
      'Je huidige instellingen blijven zoals ze zijn.';

  @override
  String get onboardingWelcomeBackTitle => 'Welkom terug!';

  @override
  String onboardingWelcomeBackAway(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Je was $days dagen weg.',
      one: 'Je was 1 dag weg.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingWelcomeBackPermissions =>
      'Terwijl je weg was, heeft Android BetterDrink misschien gepauzeerd of een toestemming ingetrokken.';

  @override
  String get onboardingWelcomeBackRescheduled =>
      'Herinneringen staan weer ingepland';

  @override
  String onboardingNextReminder(String time) {
    return 'Volgende herinnering: $time';
  }

  @override
  String get onboardingStillYourSchedule => 'Klopt je schema nog?';

  @override
  String onboardingEveryMinutes(int minutes) {
    return 'elke $minutes min';
  }

  @override
  String get onboardingChangeSchedule => 'Wijzigen';

  @override
  String get habitsTitle => 'Gewoontes';

  @override
  String get habitsDescription =>
      'Kies waar je wilt minderen. Bij elke keuze krijg je een tip van de dag op het tabblad van dat drankje.';

  @override
  String get habitDrinkAlcohol => 'Alcohol';

  @override
  String get habitDrinkSugar => 'Suikerhoudende dranken';

  @override
  String get habitDrinkCoffee => 'Koffie';

  @override
  String get habitGoalNone => 'Nee';

  @override
  String get habitGoalLess => 'Minder';

  @override
  String get habitGoalStop => 'Stoppen';

  @override
  String get habitAlcoholStopWarning =>
      'Drink je elke dag veel, praat dan met een arts voordat je stopt. Plotseling stoppen kan gevaarlijk zijn.';

  @override
  String get habitCoffeeStopNote =>
      'Doe het liefst geleidelijk: in één keer stoppen geeft vaak hoofdpijn.';

  @override
  String get onboardingHabitsTitle => 'Wil je ergens op minderen?';

  @override
  String get onboardingHabitsSubtitle =>
      'Optioneel. Je krijgt een tip van de dag op het bijbehorende tabblad.';

  @override
  String get onboardingHabitsFooter =>
      'Steunende tips, geen medisch advies. Altijd te wijzigen in Instellingen › Gewoontes.';

  @override
  String get onboardingSummaryHabits => 'Minderen';

  @override
  String habitSummaryItem(String drink, String goal) {
    return '$drink: $goal';
  }

  @override
  String get habitSummaryNone => 'Niets';

  @override
  String get tipOfTheDayTitle => 'Tip van de dag';

  @override
  String get tipHideToday => 'Verbergen voor vandaag';

  @override
  String get tipGetHelp => 'Hulp zoeken';

  @override
  String get onboardingWhatsNewTipsTitle => 'Tips om te minderen';

  @override
  String get onboardingWhatsNewTipsBody =>
      'Optioneel: elke dag een tip voor alcohol, suikerhoudende dranken of koffie.';

  @override
  String get tipAlcoholLess1 =>
      'Plan elke week een paar alcoholvrije dagen en zet ze in je agenda.';

  @override
  String get tipAlcoholLess2 =>
      'Drink een glas water tussen alcoholische drankjes.';

  @override
  String get tipAlcoholLess3 =>
      'Kies kleinere glazen of flesjes. Een fluitje in plaats van een vaasje telt op.';

  @override
  String get tipAlcoholLess4 =>
      'Bepaal voordat je uitgaat hoeveel drankjes je neemt, en houd je eraan.';

  @override
  String get tipAlcoholLess5 =>
      'Probeer bij het volgende rondje een alcoholvrij bier, alcoholvrije wijn of een mocktail.';

  @override
  String get tipAlcoholLess6 =>
      'Eet voor en tijdens het drinken, en drink langzaam.';

  @override
  String get tipAlcoholLess7 =>
      'Houd hier elk drankje bij. Het weektotaal zien helpt vaak al.';

  @override
  String get tipAlcoholLess8 =>
      'Let op wanneer je uit gewoonte drinkt, zoals na het werk, en plan voor dat moment iets anders.';

  @override
  String get tipAlcoholLess9 =>
      'Lichtere dranken helpen ook: kijk naar het percentage op het etiket.';

  @override
  String get tipAlcoholLess10 =>
      'Je mag gewoon \"nee, dank je\" zeggen. Uitleggen hoeft niet.';

  @override
  String get tipAlcoholStop1 =>
      'Voordat je begint: als je veel hebt gedronken, kan een arts je helpen om veilig te stoppen.';

  @override
  String get tipAlcoholStop2 =>
      'Vertel iemand die je vertrouwt dat je stopt. Steun maakt het makkelijker.';

  @override
  String get tipAlcoholStop3 =>
      'Haal de alcohol uit huis, zodat het niet de makkelijkste keuze is.';

  @override
  String get tipAlcoholStop4 =>
      'Zorg voor een alcoholvrij lievelingsdrankje voor de momenten waarop je anders zou drinken.';

  @override
  String get tipAlcoholStop5 =>
      'De trek gaat meestal na een tijdje over. Een wandeling of een glas water helpt je erdoorheen.';

  @override
  String get tipAlcoholStop6 =>
      'Bedenk in welke situaties je zin krijgt om te drinken, en plan hoe je daarmee omgaat.';

  @override
  String get tipAlcoholStop7 =>
      'Tel je alcoholvrije dagen. Elke dag is vooruitgang.';

  @override
  String get tipAlcoholStop8 =>
      'Een misstap maakt je vooruitgang niet ongedaan. Begin de volgende dag gewoon opnieuw.';

  @override
  String get tipAlcoholStop9 =>
      'Veel mensen merken na een paar weken dat ze beter slapen en meer energie hebben. Let erop.';

  @override
  String get tipAlcoholStop10 =>
      'Je hoeft het niet alleen te doen: bij \"Hulp zoeken\" staan hulpdiensten.';

  @override
  String get tipSugarLess1 =>
      'Vervang elke dag één frisdrank door water of bruiswater.';

  @override
  String get tipSugarLess2 =>
      'Ongezoete thee, warm of koud, is een goed alternatief voor zoete dranken.';

  @override
  String get tipSugarLess3 =>
      'Verdun vruchtensap met water, om te beginnen half om half.';

  @override
  String get tipSugarLess4 =>
      'Doe citroen, munt of komkommer in je water: smaak zonder suiker.';

  @override
  String get tipSugarLess5 =>
      'Lees de etiketten: veel dranken bevatten meer suiker dan je denkt.';

  @override
  String get tipSugarLess6 =>
      'Kies de kleinere maat als je een zoet drankje koopt.';

  @override
  String get tipSugarLess7 =>
      'Doe wat minder suiker in je koffie of thee. Je smaak went er binnen een paar weken aan.';

  @override
  String get tipSugarLess8 =>
      'Neem een fles water mee, zodat niet alleen een zoet drankje binnen handbereik is.';

  @override
  String get tipSugarLess9 =>
      'Smoothies en \"gezonde\" drankjes kunnen ook veel suiker bevatten. Kijk naar de grammen.';

  @override
  String get tipSugarLess10 =>
      'Houd je zoete drankjes hier bij om te zien waar de meeste suiker vandaan komt.';

  @override
  String get tipSugarStop1 =>
      'Kies je vervanger: bruiswater, ongezoete thee of water met fruit.';

  @override
  String get tipSugarStop2 =>
      'Houd geen zoete dranken in huis, dan is water de makkelijke keuze.';

  @override
  String get tipSugarStop3 =>
      'De trek in zoete dranken neemt vaak na een paar weken af.';

  @override
  String get tipSugarStop4 =>
      'Gezoete koffiedranken tellen ook. Probeer de jouwe zonder siroop of suiker.';

  @override
  String get tipSugarStop5 =>
      'Mis je de prik? Bruiswater met een schijfje limoen komt in de buurt.';

  @override
  String get tipSugarStop6 =>
      'Voor sommigen zijn lightdranken een handige tussenstap.';

  @override
  String get tipSugarStop7 =>
      'Heb je zin in iets zoets, drink dan eerst een glas water.';

  @override
  String get tipSugarStop8 =>
      'Vertel het vrienden en familie, zodat ze je iets anders aanbieden.';

  @override
  String get tipSugarStop9 =>
      'Bereid je voor op plekken waar overal zoete dranken zijn, zoals feestjes.';

  @override
  String get tipSugarStop10 =>
      'Elke dag zonder zoete dranken telt. Ga zo door.';

  @override
  String get tipCoffeeLess1 =>
      'Minder geleidelijk, ongeveer om de paar dagen een kopje minder, om hoofdpijn te voorkomen.';

  @override
  String get tipCoffeeLess2 =>
      'Probeer half-om-half: gewone koffie gemengd met cafeïnevrije.';

  @override
  String get tipCoffeeLess3 =>
      'Geen koffie meer na het begin van de middag helpt je beter slapen.';

  @override
  String get tipCoffeeLess4 =>
      'Kies een klein kopje in plaats van een grote beker.';

  @override
  String get tipCoffeeLess5 =>
      'Drink een glas water voor je koffie. Dorst kan voelen als moeheid.';

  @override
  String get tipCoffeeLess6 => 'Maak je tweede of derde kopje cafeïnevrij.';

  @override
  String get tipCoffeeLess7 => 'Vervang elke dag één koffie door kruidenthee.';

  @override
  String get tipCoffeeLess8 =>
      'Een korte wandeling of wat frisse lucht maakt je ook wakker.';

  @override
  String get tipCoffeeLess9 =>
      'Energiedrankjes, cola en zwarte of groene thee bevatten ook cafeïne.';

  @override
  String get tipCoffeeLess10 =>
      'Let op welke kopjes je echt lekker vindt, en houd die.';

  @override
  String get tipCoffeeStop1 =>
      'Stop geleidelijk in plaats van in één keer: plotseling stoppen geeft vaak een paar dagen hoofdpijn.';

  @override
  String get tipCoffeeStop2 =>
      'Vervang één kopje tegelijk door cafeïnevrije koffie.';

  @override
  String get tipCoffeeStop3 =>
      'Hoofdpijn en moeheid door minder cafeïne zakken meestal binnen ongeveer een week.';

  @override
  String get tipCoffeeStop4 =>
      'Drink genoeg water terwijl je mindert. Dat kan helpen tegen hoofdpijn.';

  @override
  String get tipCoffeeStop5 =>
      'Houd een warm drankje voor je koffiemomenten: kruidenthee, rooibos of warme melk.';

  @override
  String get tipCoffeeStop6 => 'Ga de eerste weken wat eerder naar bed.';

  @override
  String get tipCoffeeStop7 =>
      'Let op cafeïne in thee, cola, energiedrankjes en chocolade.';

  @override
  String get tipCoffeeStop8 =>
      'Houd je koffieritueel en verander alleen wat er in het kopje zit: cafeïnevrij smaakt bijna hetzelfde.';

  @override
  String get tipCoffeeStop9 =>
      'Daglicht en wat beweging \'s ochtends helpen je wakker te worden zonder koffie.';

  @override
  String get tipCoffeeStop10 =>
      'Veel mensen merken na een paar weken zonder cafeïne dat ze beter slapen.';
}
