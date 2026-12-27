// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get navHydration => 'Hydratation';

  @override
  String get navSugar => 'Sucre';

  @override
  String get navAlcohol => 'Alcool';

  @override
  String get navLeaderboard => 'Classement';

  @override
  String get navSettings => 'Réglages';

  @override
  String get homeAppBarTitle => 'BetterDrink';

  @override
  String get homeReminderDue => 'c\'est l\'heure de boire';

  @override
  String get homeUntilNextReminder => 'avant le prochain rappel';

  @override
  String get homeNow => 'Maintenant';

  @override
  String homeTodayMl(int ml) {
    return '$ml ml aujourd\'hui';
  }

  @override
  String homeTodayPouredNote(int ml) {
    return 'sur $ml ml de boissons';
  }

  @override
  String homeAchievementUnlocked(String titles) {
    return 'Succès débloqué : $titles';
  }

  @override
  String get trends => 'Tendances';

  @override
  String get noTrendDataYet =>
      'Pas encore de données — enregistrez quelques jours pour voir votre tendance.';

  @override
  String get cancel => 'Annuler';

  @override
  String get add => 'Ajouter';

  @override
  String get save => 'Enregistrer';

  @override
  String get mlUnit => 'ml';

  @override
  String get customButton => 'Personnalisé';

  @override
  String addBeverageDialogTitle(String beverage) {
    return 'Ajouter : $beverage';
  }

  @override
  String get addWaterHint => 'ex. 330';

  @override
  String get editWaterDialogTitle => 'Modifier la quantité';

  @override
  String get noWaterLoggedYet => 'Aucune boisson enregistrée pour l\'instant.';

  @override
  String mlAmount(int ml) {
    return '$ml ml';
  }

  @override
  String get beverageWater => 'Eau';

  @override
  String get beverageCoffee => 'Café';

  @override
  String get beverageTea => 'Thé';

  @override
  String beverageCreditedNote(int ml) {
    return '$ml ml comptabilisés';
  }

  @override
  String beverageFactorNoteCoffee(int percent) {
    return 'Le café compte pour $percent % de liquide — la caféine est légèrement diurétique.';
  }

  @override
  String beverageFactorNoteTea(int percent) {
    return 'Le thé noir et le thé vert comptent pour $percent % de liquide — enregistrez les infusions aux plantes ou aux fruits comme de l\'eau.';
  }

  @override
  String beverageHistorySubtitle(String beverage, String relTime) {
    return '$beverage · $relTime';
  }

  @override
  String get servingEspresso => 'Expresso';

  @override
  String get servingCup => 'Tasse';

  @override
  String get servingMug => 'Mug';

  @override
  String get servingPot => 'Théière';

  @override
  String get servingGlass => 'Verre';

  @override
  String get servingBottle => 'Bouteille';

  @override
  String get servingLargeBottle => 'Grande bouteille';

  @override
  String get alcoholTabTitle => 'Alcool';

  @override
  String get getHelpTooltip => 'Obtenir de l\'aide';

  @override
  String get alcoholWarningBanner =>
      'L\'alcool est une drogue. Il peut créer une dépendance et nuire à votre santé. Appuyez sur l\'icône d\'aide ci-dessus si vous souhaitez du soutien.';

  @override
  String get bacSoberLabel => '0,0 ‰ · sobre';

  @override
  String get bacSoberHint =>
      'Enregistrez un verre ci-dessous pour commencer le suivi.';

  @override
  String bacUntilZero(String bac) {
    return '$bac ‰ · jusqu\'à 0,0 ‰';
  }

  @override
  String get bacDisclaimer =>
      'Estimation uniquement — ce n\'est pas un avis médical. Ne conduisez jamais après avoir bu.';

  @override
  String get logADrink => 'Enregistrer un verre';

  @override
  String get historyTitle => 'Historique';

  @override
  String get customDrinkButton => 'Boisson personnalisée';

  @override
  String get customDrinkDialogTitle => 'Boisson personnalisée';

  @override
  String get customDrinkNameHint => 'ex. IPA';

  @override
  String get volumeHint => 'Volume';

  @override
  String get abvSuffix => '% vol.';

  @override
  String get abvHint => 'Teneur en alcool';

  @override
  String get defaultDrinkName => 'Boisson';

  @override
  String get drinkBeer => 'Bière';

  @override
  String get drinkSmallBeer => 'Petite bière';

  @override
  String get drinkWine => 'Vin';

  @override
  String get drinkSparklingWine => 'Vin mousseux';

  @override
  String get drinkShotSpirit => 'Shot / spiritueux';

  @override
  String get drinkMixedDrink => 'Cocktail long';

  @override
  String get drinkCocktail => 'Cocktail';

  @override
  String get sugarTabTitle => 'Sucre';

  @override
  String sugarTodayGrams(String g) {
    return '$g g de sucre aujourd\'hui';
  }

  @override
  String sugarLimitWarning(String limit) {
    return 'Vous avez dépassé la limite quotidienne de sucre recommandée par l\'OMS de $limit g.';
  }

  @override
  String get logASugarDrink => 'Enregistrer une boisson sucrée';

  @override
  String get customSugarDrinkButton => 'Boisson personnalisée';

  @override
  String get customSugarDrinkDialogTitle => 'Boisson personnalisée';

  @override
  String get customSugarDrinkNameHint => 'ex. Café glacé';

  @override
  String get sugarPer100mlSuffix => 'g/100ml';

  @override
  String get sugarPer100mlHint => 'Teneur en sucre';

  @override
  String get noSugarDrinksLoggedYet =>
      'Aucune boisson sucrée enregistrée pour l\'instant.';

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
  String get drinkEnergyDrink => 'Boisson énergisante';

  @override
  String get drinkOrangeJuice => 'Jus d\'orange';

  @override
  String get drinkIcedTea => 'Thé glacé';

  @override
  String get drinkSportsDrink => 'Boisson pour sportifs';

  @override
  String get helpSheetTitle => 'Besoin de soutien ?';

  @override
  String get helpSheetIntro =>
      'Si contrôler votre consommation d\'alcool est difficile, vous n\'êtes pas seul·e — voici quelques pistes. En cas de danger immédiat, contactez les services d\'urgence locaux.';

  @override
  String get copyLinkTooltip => 'Copier le lien';

  @override
  String get copiedToClipboard => 'Copié dans le presse-papiers';

  @override
  String get resourceAaDetail => 'Réunions d\'entraide dans le monde entier';

  @override
  String get resourceSamhsaDetail =>
      'Gratuit, confidentiel, 24h/24 — 1-800-662-4357';

  @override
  String get resourceDhsDetail => 'Conseil et informations sur les addictions';

  @override
  String get noDrinksLoggedYet => 'Aucune boisson enregistrée pour l\'instant.';

  @override
  String drinkHistorySubtitle(
    String volumeMl,
    String abvPercent,
    String relTime,
  ) {
    return '$volumeMl ml · $abvPercent% · $relTime';
  }

  @override
  String get relativeTimeJustNow => 'à l\'instant';

  @override
  String relativeTimeMinutesAgo(int m) {
    return 'il y a $m min';
  }

  @override
  String relativeTimeHoursAgo(int h) {
    return 'il y a $h h';
  }

  @override
  String get achievementStreak3Title => 'Série de 3 jours';

  @override
  String get achievementStreak3Desc =>
      'Enregistrez une boisson 3 jours de suite.';

  @override
  String get achievementStreak7Title => 'Série de 7 jours';

  @override
  String get achievementStreak7Desc =>
      'Enregistrez une boisson 7 jours de suite.';

  @override
  String get achievementStreak30Title => 'Série de 30 jours';

  @override
  String get achievementStreak30Desc =>
      'Enregistrez une boisson 30 jours de suite.';

  @override
  String get achievementGoalHit5Title => 'Objectif atteint';

  @override
  String get achievementGoalHit5Desc =>
      'Atteignez votre objectif d\'hydratation quotidien 5 fois.';

  @override
  String get achievementGoalHit30Title => 'Maître de l\'objectif';

  @override
  String get achievementGoalHit30Desc =>
      'Atteignez votre objectif d\'hydratation quotidien 30 fois.';

  @override
  String get achievementDrinksLogged50Title => 'Bien hydraté·e';

  @override
  String get achievementDrinksLogged50Desc =>
      'Enregistrez 50 boissons au total.';

  @override
  String get leaderboardTitle => 'Classement';

  @override
  String get shareStreakTooltip => 'Partager votre série';

  @override
  String get addFriendTooltip => 'Ajouter un ami';

  @override
  String get yourStreaks => 'Vos séries';

  @override
  String get currentStreakLabel => 'Série actuelle';

  @override
  String get bestStreakLabel => 'Meilleure série';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jours',
      one: '$n jour',
    );
    return '$_temp0';
  }

  @override
  String get achievementsTitle => 'Succès';

  @override
  String get friendsTitle => 'Amis';

  @override
  String get friendsDescription =>
      'Comparez vos séries en partageant un code — rien ne se synchronise automatiquement ici, repartagez pour actualiser.';

  @override
  String get noFriendsImportedYet => 'Aucun ami importé pour l\'instant.';

  @override
  String friendSubtitle(int current, int best, String importedRel) {
    return 'actuelle : $current · meilleure : $best · importé $importedRel';
  }

  @override
  String get exportSheetTitle => 'Partager votre série';

  @override
  String get exportSheetDescription =>
      'Génère un code texte que vous pouvez envoyer à un ami via n\'importe quelle app. Rien ne quitte cet appareil sauf si vous le partagez vous-même.';

  @override
  String get yourNameLabel => 'Votre nom';

  @override
  String get copyCodeTooltip => 'Copier le code';

  @override
  String get codeCopiedSnackbar => 'Code copié';

  @override
  String get importSheetTitle => 'Ajouter un ami';

  @override
  String get importSheetDescription =>
      'Collez le code qu\'un ami a partagé avec vous.';

  @override
  String get pasteCodeHint => 'Collez le code ici';

  @override
  String get invalidCodeError =>
      'Ce code ne semble pas correct — vérifiez-le et réessayez.';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get reminderIntervalTitle => 'Intervalle de rappel';

  @override
  String get reminderIntervalChangeNote => 'Cela va bientôt changer.';

  @override
  String get minutesUnit => 'minutes';

  @override
  String get intervalHint => 'ex. 45';

  @override
  String get fromLabel => 'De';

  @override
  String get untilLabel => 'À';

  @override
  String get dailyGoalTitle => 'Objectif d\'hydratation quotidien';

  @override
  String get dailyGoalDescription =>
      'Utilisé pour suivre les succès liés à l\'objectif dans l\'onglet Classement.';

  @override
  String get dailyGoalHint => 'ex. 2000 (500-10000)';

  @override
  String get notificationMessageTitle => 'Message de notification';

  @override
  String get showOnLockScreenTitle => 'Afficher sur l\'écran de verrouillage';

  @override
  String get showOnLockScreenDescription =>
      'Si désactivé, les rappels et leur bouton « J\'ai bu » n\'apparaissent qu\'une fois l\'appareil déverrouillé.';

  @override
  String get alcoholProfileTitle => 'Profil alcool';

  @override
  String get alcoholProfileDescription =>
      'Utilisé uniquement pour personnaliser l\'estimation d\'alcoolémie dans l\'onglet Alcool — ne quitte jamais votre appareil.';

  @override
  String get maleLabel => 'Homme';

  @override
  String get femaleLabel => 'Femme';

  @override
  String get otherLabel => 'Autre';

  @override
  String get sexLabel => 'Sexe';

  @override
  String get ageLabel => 'Âge';

  @override
  String get yearsUnit => 'ans';

  @override
  String get weightLabel => 'Poids';

  @override
  String get kgUnit => 'kg';

  @override
  String get appearanceTitle => 'Apparence';

  @override
  String get themeModeTitle => 'Thème';

  @override
  String get themeModeSystem => 'Système';

  @override
  String get themeModeLight => 'Clair';

  @override
  String get themeModeDark => 'Sombre';

  @override
  String get useDynamicColorTitle =>
      'Utiliser la couleur d\'accent de l\'appareil';

  @override
  String get useDynamicColorDescription =>
      'Colore l\'application avec la couleur d\'accent de votre fond d\'écran (Android 12+) au lieu du turquoise intégré.';

  @override
  String get appStyleTitle => 'Style de l\'application';

  @override
  String get appStyleMaterial => 'Material';

  @override
  String get appStyleCupertino => 'Cupertino';

  @override
  String get appStyleGlassDeck => 'Glass Deck';

  @override
  String get appStyleMaterialDescription =>
      'Le style d\'origine : de grandes cartes arrondies qui peuvent suivre la couleur d\'accent de votre appareil.';

  @override
  String get appStyleCupertinoDescription =>
      'Épuré et plat, inspiré d\'iOS : fond gris, cartes blanches et touches de bleu.';

  @override
  String get appStyleGlassDeckDescription =>
      'Style matériel chaleureux : fond crème, cartes teintées aux ombres douces, boutons en relief et bande de couleur.';

  @override
  String get useDynamicColorUnavailable =>
      'Disponible uniquement avec le style Material. Les autres styles ont leurs propres couleurs fixes.';

  @override
  String get fontFamilyTitle => 'Police';

  @override
  String get fontFamilyDefault => 'Par défaut';

  @override
  String get fontFamilySerif => 'Serif';

  @override
  String get fontFamilyCondensed => 'Condensée';

  @override
  String get fontFamilyMonospace => 'Monospace';

  @override
  String get healthConnectTitle => 'Health Connect';

  @override
  String get healthConnectDescription =>
      'Transférer automatiquement les boissons enregistrées vers Google Health Connect sous forme d\'entrées d\'hydratation.';

  @override
  String get healthConnectSyncTitle =>
      'Synchroniser les boissons avec Health Connect';

  @override
  String get healthConnectNeedsInstallMessage =>
      'Health Connect n\'est pas installé ou doit être mis à jour. Installez/mettez à jour l\'application, puis réessayez.';

  @override
  String get healthConnectPermissionDeniedMessage =>
      'L\'autorisation pour Health Connect a été refusée.';

  @override
  String get settingsSaved => 'Réglages enregistrés';

  @override
  String get errorEnterInterval => 'Entrez un intervalle de rappel en minutes';

  @override
  String get errorActiveWindowOrder =>
      'L\'heure de début doit précéder l\'heure de fin';

  @override
  String errorDailyGoalRange(int min, int max) {
    return 'Entrez un objectif d\'hydratation quotidien entre $min et $max ml';
  }

  @override
  String get errorAgeWeight => 'Entrez un âge et un poids valides';

  @override
  String get importFromHealthConnect => 'Importer depuis Health Connect';

  @override
  String get importFromHealthConnectDescription =>
      'Chargez votre poids depuis Google Health Connect pour personnaliser votre estimation d\'alcoolémie.';

  @override
  String get healthConnectProfileImportSuccess =>
      'Profil importé depuis Health Connect';

  @override
  String get healthConnectProfileImportFailed =>
      'Échec de l\'importation du profil depuis Health Connect';

  @override
  String get healthConnectProfileNoData =>
      'Aucune donnée de profil disponible dans Health Connect';

  @override
  String get import => 'Importer';

  @override
  String get notificationTitle => 'Restez hydraté·e 💧';

  @override
  String get notificationDefaultMessage => 'Il est temps de boire de l\'eau 💧';

  @override
  String get notificationActionLabel => 'J\'ai bu 💧';

  @override
  String get notificationChannelDescription => 'Rappels pour boire de l\'eau';

  @override
  String get scheduleTitle => 'Planning des rappels';

  @override
  String get scheduleDescription =>
      'Les rappels n\'arrivent que les jours et aux heures que tu choisis.';

  @override
  String get schedulePresetEveryDay => 'Tous les jours';

  @override
  String get schedulePresetWorkdays => 'Jours ouvrés';

  @override
  String get schedulePresetWeekend => 'Week-end';

  @override
  String scheduleRemindersPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rappels',
      one: '1 rappel',
    );
    return '$_temp0';
  }

  @override
  String get scheduleNoReminders => 'Aucun rappel';

  @override
  String get scheduleAlsoApplyTo => 'Appliquer aussi à';

  @override
  String schedulePreview(int count, int interval) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rappels par jour',
      one: '1 rappel par jour',
    );
    return '$_temp0, toutes les $interval min';
  }

  @override
  String get done => 'Terminé';

  @override
  String get daysOffTitle => 'Jours de repos';

  @override
  String get pauseRemindersButton => 'Mettre les rappels en pause…';

  @override
  String get pauseSheetTitle => 'Mettre les rappels en pause';

  @override
  String get pauseJustToday => 'Aujourd\'hui seulement';

  @override
  String get pauseJustTodaySubtitle => 'De retour demain';

  @override
  String get pauseUntilDate => 'Jusqu\'à une date';

  @override
  String get pauseUntilDateSubtitle =>
      'Choisis le jour où les rappels reviennent';

  @override
  String get pauseVacation => 'Vacances';

  @override
  String get pauseVacationSubtitle => 'Du – au, se termine tout seul';

  @override
  String get pauseBackOnLabel => 'Retour le';

  @override
  String get onTheseDaysLabel => 'Ces jours-là';

  @override
  String get behaviorNoReminders => 'Aucun rappel';

  @override
  String get behaviorSundaySchedule => 'Comme un dimanche';

  @override
  String pauseSummary(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours de repos',
      one: '1 jour de repos',
    );
    return '$_temp0 · retour le $date';
  }

  @override
  String get dayOffKindVacation => 'Vacances';

  @override
  String get dayOffKindSingle => 'Jour de repos';

  @override
  String get dayOffKindPause => 'En pause';

  @override
  String get removeTooltip => 'Supprimer';

  @override
  String get daysOffHint =>
      'Les jours de repos et les jours fériés passent avant le planning de la semaine. Les jours passés sont supprimés automatiquement.';

  @override
  String get publicHolidaysTitle => 'Jours fériés';

  @override
  String get holidaysSkipToggle => 'Tenir compte des jours fériés';

  @override
  String get holidaysCountryLabel => 'Pays';

  @override
  String get holidaysRegionLabel => 'Région';

  @override
  String get holidaysRegionNone => 'Jours fériés nationaux seulement';

  @override
  String get countryGermany => 'Allemagne';

  @override
  String get countryFrance => 'France';

  @override
  String get countryNetherlands => 'Pays-Bas';

  @override
  String get onHolidaysLabel => 'Les jours fériés';

  @override
  String get nextHolidaysTitle => 'Prochains jours fériés';

  @override
  String get holidayRegionalBadge => 'Certaines régions';

  @override
  String get holidaysOfflineNote =>
      'Calculé sur ton téléphone. Pas de connexion Internet, rien n\'est envoyé.';

  @override
  String get holidaysOff => 'Désactivé';

  @override
  String holidaysNext(String date, String name) {
    return 'Prochain : $date $name';
  }

  @override
  String get holidaySettingsLink => 'Réglages des jours fériés';

  @override
  String get homeNextReminder => 'prochain rappel';

  @override
  String get homeNoRemindersPlanned => 'aucun rappel prévu';

  @override
  String get homeStatusWeekdayOff => 'Pas de rappels aujourd\'hui';

  @override
  String homeStatusVacation(String date) {
    return 'En vacances jusqu\'au $date';
  }

  @override
  String get homeStatusPausedToday => 'Rappels en pause aujourd\'hui';

  @override
  String homeStatusPausedUntil(String date) {
    return 'Rappels en pause jusqu\'au $date';
  }

  @override
  String get homeStatusDayOff => 'Jour de repos aujourd\'hui';

  @override
  String homeStatusHoliday(String name) {
    return '$name · jour férié';
  }

  @override
  String get homeEndDayOffNow => 'Terminer maintenant';

  @override
  String get permissionsTitle => 'Autorisations';

  @override
  String get permissionsDescription =>
      'Ce dont les rappels ont besoin d\'Android. Vérifié à chaque retour dans l\'appli.';

  @override
  String get permissionNotificationsTitle => 'Notifications';

  @override
  String get permissionNotificationsDescription =>
      'Nécessaires pour que les rappels s\'affichent.';

  @override
  String get permissionExactTimingTitle => 'Heure exacte';

  @override
  String get permissionExactTimingDescription =>
      'Pour que les rappels arrivent à l\'heure. Sans cela, Android peut les distribuer en retard.';

  @override
  String get permissionKeepRunningTitle => 'Garder les rappels actifs';

  @override
  String get permissionKeepRunningDescription =>
      'Android met en pause les applis que vous n\'ouvrez pas pendant des mois, et leurs rappels avec. Désactivez cela pour BetterDrink.';

  @override
  String get permissionHealthConnectDescription =>
      'Enregistre l\'eau consignée dans Health Connect. Activez-le ou désactivez-le dans la section Health Connect.';

  @override
  String get permissionStatusAllowed => 'Autorisé';

  @override
  String get permissionStatusOff => 'Désactivé';

  @override
  String get permissionStatusOn => 'Activé';

  @override
  String get permissionStatusNeverPaused => 'Jamais mise en pause';

  @override
  String get permissionStatusMayBePaused => 'Peut être mise en pause';

  @override
  String get permissionAllow => 'Autoriser';

  @override
  String get permissionOpenSettings => 'Ouvrir les réglages';

  @override
  String get permissionNotificationsStillOff =>
      'Les notifications sont toujours désactivées.';

  @override
  String get homeRemindersBlockedTitle =>
      'Les rappels ne peuvent pas vous parvenir';

  @override
  String get homeRemindersBlockedBody => 'Les notifications sont désactivées.';

  @override
  String get homeRemindersBlockedFix => 'Corriger';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingBack => 'Retour';

  @override
  String get onboardingContinue => 'Continuer';

  @override
  String get onboardingGetStarted => 'Commencer';

  @override
  String get onboardingStart => 'C\'est parti';

  @override
  String get onboardingWelcomeTitle => 'Bienvenue dans BetterDrink';

  @override
  String get onboardingWelcomeSubtitle =>
      'Buvez assez d\'eau et gardez un œil sur le sucre et l\'alcool.';

  @override
  String get onboardingFeatureRemindersTitle => 'Des rappels en douceur';

  @override
  String get onboardingFeatureRemindersBody =>
      'Les jours et aux heures que vous choisissez';

  @override
  String get onboardingFeatureTrackTitle =>
      'Suivez l\'eau, le sucre et l\'alcool';

  @override
  String get onboardingFeatureTrackBody =>
      'Avec des totaux quotidiens et des tendances';

  @override
  String get onboardingFeaturePrivateTitle => 'Tout reste sur votre téléphone';

  @override
  String get onboardingFeaturePrivateBody =>
      'Pas de compte, pas de pub, pas d\'internet';

  @override
  String get onboardingTakesAMinute => 'Environ une minute';

  @override
  String get onboardingLookTitle => 'Personnalisez l\'appli';

  @override
  String get onboardingLookSubtitle =>
      'Choisissez un style. Vous le voyez tout de suite.';

  @override
  String get onboardingLookFooter =>
      'Plus d\'options plus tard dans Réglages › Apparence.';

  @override
  String get onboardingGoalTitle => 'Votre objectif quotidien';

  @override
  String get onboardingGoalSubtitle => 'Combien voulez-vous boire par jour ?';

  @override
  String onboardingGoalGlasses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Environ $count verres de 250 ml',
      one: 'Environ 1 verre de 250 ml',
    );
    return '$_temp0';
  }

  @override
  String get onboardingGoalNote =>
      'Environ 2 litres par jour est une recommandation courante. Il en faut plus quand il fait chaud ou que vous faites du sport. À titre informatif uniquement, pas un avis médical.';

  @override
  String get onboardingRemindersTitle => 'Quand devons-nous vous le rappeler ?';

  @override
  String get onboardingIntervalTitle => 'Me rappeler toutes les';

  @override
  String get onboardingRemindersFooter =>
      'Vacances, jours de congé et jours fériés se règlent plus tard dans les Réglages.';

  @override
  String get onboardingPermissionsTitle =>
      'Pour que les rappels vous parviennent';

  @override
  String get onboardingPermissionsSubtitle =>
      'Android vous le demande. Nous ne demandons que ce dont les rappels ont besoin.';

  @override
  String get onboardingPermissionsFooter =>
      'Vous pourrez tout modifier plus tard dans Réglages › Autorisations.';

  @override
  String get onboardingDoneTitle => 'Tout est prêt';

  @override
  String onboardingFirstReminder(String time) {
    return 'Premier rappel : $time';
  }

  @override
  String get onboardingSummaryLook => 'Style';

  @override
  String get onboardingSummaryReminders => 'Rappels';

  @override
  String get onboardingSummaryInterval => 'Toutes les';

  @override
  String get onboardingScheduleCustom => 'Planning personnalisé';

  @override
  String get onboardingMoreLater =>
      'Envie de plus ? À tout moment dans les Réglages : jours fériés, synchronisation Health Connect et profil pour l\'estimation d\'alcool.';

  @override
  String get settingsShowIntroAgain => 'Revoir l\'introduction';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get onboardingLater => 'Plus tard';

  @override
  String get onboardingSetUpSchedule => 'Configurer le planning';

  @override
  String get onboardingWhatsNewVersion => 'Version 1.4';

  @override
  String get onboardingWhatsNewTitle => 'Nouveautés';

  @override
  String get onboardingWhatsNewSubtitle =>
      'Des rappels adaptés à votre semaine.';

  @override
  String get onboardingWhatsNewScheduleTitle => 'Planning hebdomadaire';

  @override
  String get onboardingWhatsNewScheduleBody =>
      'Des horaires différents chaque jour, ou seulement en semaine.';

  @override
  String get onboardingWhatsNewDaysOffTitle => 'Vacances et jours de congé';

  @override
  String get onboardingWhatsNewDaysOffBody =>
      'Mettez les rappels en pause pour un jour ou tout un voyage.';

  @override
  String get onboardingWhatsNewHolidaysTitle => 'Jours fériés';

  @override
  String get onboardingWhatsNewHolidaysBody =>
      'Allemagne, France et Pays-Bas, calculés sur votre téléphone.';

  @override
  String get onboardingWhatsNewPermissionsTitle =>
      'Moins de demandes d\'autorisation';

  @override
  String get onboardingWhatsNewPermissionsBody =>
      'Demandées une fois, avec une raison. État dans les Réglages.';

  @override
  String get onboardingWhatsNewFooter =>
      'Vos réglages actuels restent inchangés.';

  @override
  String get onboardingWelcomeBackTitle => 'Bon retour !';

  @override
  String onboardingWelcomeBackAway(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Dernière ouverture il y a $days jours.',
      one: 'Dernière ouverture il y a 1 jour.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingWelcomeBackPermissions =>
      'Pendant votre absence, Android a peut-être mis BetterDrink en pause ou retiré une autorisation.';

  @override
  String get onboardingWelcomeBackRescheduled =>
      'Les rappels sont de nouveau programmés';

  @override
  String onboardingNextReminder(String time) {
    return 'Prochain rappel : $time';
  }

  @override
  String get onboardingStillYourSchedule =>
      'Votre planning vous convient toujours ?';

  @override
  String onboardingEveryMinutes(int minutes) {
    return 'toutes les $minutes min';
  }

  @override
  String get onboardingChangeSchedule => 'Modifier';

  @override
  String get habitsTitle => 'Habitudes';

  @override
  String get habitsDescription =>
      'Choisissez ce que vous aimeriez réduire. Chaque choix affiche un conseil du jour dans l\'onglet de la boisson.';

  @override
  String get habitDrinkAlcohol => 'Alcool';

  @override
  String get habitDrinkSugar => 'Boissons sucrées';

  @override
  String get habitDrinkCoffee => 'Café';

  @override
  String get habitGoalNone => 'Non';

  @override
  String get habitGoalLess => 'Moins';

  @override
  String get habitGoalStop => 'Arrêter';

  @override
  String get habitAlcoholStopWarning =>
      'Si vous buvez beaucoup chaque jour, parlez-en à un médecin avant d\'arrêter. Arrêter brutalement peut être dangereux.';

  @override
  String get habitCoffeeStopNote =>
      'Mieux vaut y aller progressivement : arrêter d\'un coup provoque souvent des maux de tête.';

  @override
  String get onboardingHabitsTitle => 'Envie de réduire quelque chose ?';

  @override
  String get onboardingHabitsSubtitle =>
      'Facultatif. Vous recevrez un conseil du jour dans l\'onglet correspondant.';

  @override
  String get onboardingHabitsFooter =>
      'Des conseils bienveillants, pas un avis médical. Modifiable à tout moment dans Réglages › Habitudes.';

  @override
  String get onboardingSummaryHabits => 'À réduire';

  @override
  String habitSummaryItem(String drink, String goal) {
    return '$drink : $goal';
  }

  @override
  String get habitSummaryNone => 'Rien';

  @override
  String get tipOfTheDayTitle => 'Conseil du jour';

  @override
  String get tipHideToday => 'Masquer pour aujourd\'hui';

  @override
  String get tipGetHelp => 'Trouver de l\'aide';

  @override
  String get onboardingWhatsNewTipsTitle => 'Des conseils pour réduire';

  @override
  String get onboardingWhatsNewTipsBody =>
      'Facultatif : un conseil par jour pour l\'alcool, les boissons sucrées ou le café.';

  @override
  String get tipAlcoholLess1 =>
      'Prévoyez quelques jours sans alcool chaque semaine et notez-les dans votre agenda.';

  @override
  String get tipAlcoholLess2 =>
      'Buvez un verre d\'eau entre deux boissons alcoolisées.';

  @override
  String get tipAlcoholLess3 =>
      'Choisissez des verres ou des bouteilles plus petits. Un demi plutôt qu\'une pinte, ça compte.';

  @override
  String get tipAlcoholLess4 =>
      'Décidez avant de sortir combien de verres vous prendrez, et tenez-vous-y.';

  @override
  String get tipAlcoholLess5 =>
      'Essayez une bière, un vin sans alcool ou un mocktail pour la prochaine tournée.';

  @override
  String get tipAlcoholLess6 =>
      'Mangez avant et pendant que vous buvez, et buvez lentement.';

  @override
  String get tipAlcoholLess7 =>
      'Notez chaque verre ici. Voir le total de la semaine aide souvent à lui seul.';

  @override
  String get tipAlcoholLess8 =>
      'Repérez quand vous buvez par habitude, par exemple après le travail, et prévoyez autre chose pour ce moment-là.';

  @override
  String get tipAlcoholLess9 =>
      'Les boissons moins fortes aident aussi : regardez le % sur l\'étiquette.';

  @override
  String get tipAlcoholLess10 =>
      'Vous pouvez simplement dire « non merci ». Pas besoin de vous justifier.';

  @override
  String get tipAlcoholStop1 =>
      'Avant de commencer : si vous avez beaucoup bu, un médecin peut vous aider à arrêter en toute sécurité.';

  @override
  String get tipAlcoholStop2 =>
      'Dites à une personne de confiance que vous arrêtez. Être soutenu rend les choses plus faciles.';

  @override
  String get tipAlcoholStop3 =>
      'Retirez l\'alcool de chez vous, pour qu\'il ne soit pas l\'option la plus simple.';

  @override
  String get tipAlcoholStop4 =>
      'Gardez une boisson sans alcool que vous aimez pour les moments où vous buviez d\'habitude.';

  @override
  String get tipAlcoholStop5 =>
      'L\'envie passe généralement au bout d\'un moment. Une promenade ou un verre d\'eau aident à tenir.';

  @override
  String get tipAlcoholStop6 =>
      'Réfléchissez aux situations qui vous donnent envie de boire, et préparez votre façon d\'y faire face.';

  @override
  String get tipAlcoholStop7 =>
      'Comptez vos jours sans alcool. Chacun est un progrès.';

  @override
  String get tipAlcoholStop8 =>
      'Un écart n\'efface pas vos progrès. Recommencez simplement le lendemain.';

  @override
  String get tipAlcoholStop9 =>
      'Beaucoup de gens remarquent un meilleur sommeil et plus d\'énergie après quelques semaines. Soyez-y attentif.';

  @override
  String get tipAlcoholStop10 =>
      'Vous n\'êtes pas obligé de le faire seul : « Trouver de l\'aide » liste des services de soutien.';

  @override
  String get tipSugarLess1 =>
      'Remplacez une boisson gazeuse par jour par de l\'eau plate ou gazeuse.';

  @override
  String get tipSugarLess2 =>
      'Le thé non sucré, chaud ou glacé, est une bonne alternative aux boissons sucrées.';

  @override
  String get tipSugarLess3 =>
      'Coupez le jus de fruits avec de l\'eau, moitié-moitié pour commencer.';

  @override
  String get tipSugarLess4 =>
      'Ajoutez du citron, de la menthe ou du concombre à votre eau : du goût sans sucre.';

  @override
  String get tipSugarLess5 =>
      'Lisez les étiquettes : beaucoup de boissons contiennent plus de sucre qu\'on ne le pense.';

  @override
  String get tipSugarLess6 =>
      'Prenez le petit format quand vous achetez une boisson sucrée.';

  @override
  String get tipSugarLess7 =>
      'Mettez un peu moins de sucre dans votre café ou votre thé. Le goût s\'habitue en quelques semaines.';

  @override
  String get tipSugarLess8 =>
      'Ayez une bouteille d\'eau sur vous, pour ne pas avoir qu\'une boisson sucrée sous la main.';

  @override
  String get tipSugarLess9 =>
      'Les smoothies et les boissons « santé » peuvent aussi être très sucrés. Regardez les grammes.';

  @override
  String get tipSugarLess10 =>
      'Notez vos boissons sucrées ici pour voir d\'où vient la plus grande partie du sucre.';

  @override
  String get tipSugarStop1 =>
      'Choisissez votre remplaçant : eau gazeuse, thé non sucré ou eau aux fruits.';

  @override
  String get tipSugarStop2 =>
      'Ne gardez pas de boissons sucrées chez vous : l\'eau devient le choix facile.';

  @override
  String get tipSugarStop3 =>
      'L\'envie de boissons sucrées diminue souvent après quelques semaines.';

  @override
  String get tipSugarStop4 =>
      'Les boissons au café sucrées comptent aussi. Essayez la vôtre sans sirop ni sucre.';

  @override
  String get tipSugarStop5 =>
      'Les bulles vous manquent ? Une eau gazeuse avec une rondelle de citron vert s\'en rapproche.';

  @override
  String get tipSugarStop6 =>
      'Pour certains, les boissons light sont une étape utile.';

  @override
  String get tipSugarStop7 =>
      'Quand vous avez envie de sucré, buvez d\'abord un verre d\'eau.';

  @override
  String get tipSugarStop8 =>
      'Parlez-en à vos amis et à votre famille, pour qu\'ils vous proposent autre chose.';

  @override
  String get tipSugarStop9 =>
      'Anticipez les endroits où les boissons sucrées sont partout, comme les fêtes.';

  @override
  String get tipSugarStop10 =>
      'Chaque jour sans boisson sucrée compte. Continuez.';

  @override
  String get tipCoffeeLess1 =>
      'Réduisez progressivement, environ une tasse de moins tous les quelques jours, pour éviter les maux de tête.';

  @override
  String get tipCoffeeLess2 =>
      'Essayez le moitié-moitié : café normal mélangé à du décaféiné.';

  @override
  String get tipCoffeeLess3 =>
      'Pas de café après le début de l\'après-midi, pour mieux dormir.';

  @override
  String get tipCoffeeLess4 => 'Prenez une petite tasse plutôt qu\'une grande.';

  @override
  String get tipCoffeeLess5 =>
      'Buvez un verre d\'eau avant votre café. La soif peut ressembler à de la fatigue.';

  @override
  String get tipCoffeeLess6 =>
      'Faites de la deuxième ou troisième tasse un décaféiné.';

  @override
  String get tipCoffeeLess7 => 'Remplacez un café par jour par une tisane.';

  @override
  String get tipCoffeeLess8 =>
      'Une courte marche ou un peu d\'air frais réveillent aussi.';

  @override
  String get tipCoffeeLess9 =>
      'Les boissons énergisantes, le cola et le thé noir ou vert contiennent aussi de la caféine.';

  @override
  String get tipCoffeeLess10 =>
      'Repérez les tasses que vous appréciez vraiment, et gardez celles-là.';

  @override
  String get tipCoffeeStop1 =>
      'Arrêtez progressivement plutôt que d\'un coup : un arrêt brutal provoque souvent quelques jours de maux de tête.';

  @override
  String get tipCoffeeStop2 =>
      'Remplacez une tasse à la fois par du décaféiné.';

  @override
  String get tipCoffeeStop3 =>
      'Les maux de tête et la fatigue liés à l\'arrêt de la caféine passent généralement en une semaine environ.';

  @override
  String get tipCoffeeStop4 =>
      'Buvez assez d\'eau pendant que vous réduisez. Cela peut aider contre les maux de tête.';

  @override
  String get tipCoffeeStop5 =>
      'Gardez une boisson chaude pour vos moments café : tisane, rooibos ou lait chaud.';

  @override
  String get tipCoffeeStop6 =>
      'Couchez-vous un peu plus tôt pendant les premières semaines.';

  @override
  String get tipCoffeeStop7 =>
      'Attention à la caféine dans le thé, le cola, les boissons énergisantes et le chocolat.';

  @override
  String get tipCoffeeStop8 =>
      'Gardez votre rituel du café et changez seulement le contenu de la tasse : le décaféiné a presque le même goût.';

  @override
  String get tipCoffeeStop9 =>
      'La lumière du jour et un peu de mouvement le matin aident à se réveiller sans café.';

  @override
  String get tipCoffeeStop10 =>
      'Beaucoup de gens remarquent qu\'ils dorment mieux après quelques semaines sans caféine.';
}
