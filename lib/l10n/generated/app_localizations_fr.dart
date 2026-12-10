// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Stillpoint';

  @override
  String get home => 'Accueil';

  @override
  String get focus => 'Focus';

  @override
  String get stats => 'Statistiques';

  @override
  String get statsLoadFailed => 'Impossible de charger les statistiques.';

  @override
  String get account => 'Compte';

  @override
  String get themes => 'Thèmes';

  @override
  String get settings => 'Réglages';

  @override
  String get start => 'Démarrer';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Reprendre';

  @override
  String get clear => 'Arrêter et enregistrer';

  @override
  String get done => 'Terminé';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get week => '7 derniers jours';

  @override
  String get month => 'Mois';

  @override
  String get allTime => 'Total';

  @override
  String get recentSessions => 'Sessions récentes';

  @override
  String get latestSessions => 'Dernières sessions';

  @override
  String get partial => 'Partielle';

  @override
  String get finished => 'Terminée';

  @override
  String get completed => 'Terminé';

  @override
  String get freePlan => 'Offre gratuite';

  @override
  String get free => 'GRATUIT';

  @override
  String get vip => 'VIP';

  @override
  String get sound => 'Son';

  @override
  String get testSound => 'Tester le son';

  @override
  String get soundSoftBell => 'Cloche douce';

  @override
  String get soundDigitalPing => 'Ping numérique';

  @override
  String get soundCalmChime => 'Carillon apaisant';

  @override
  String get soundSilent => 'Silencieux';

  @override
  String get vibration => 'Vibration';

  @override
  String get keepScreenAwake => 'Garder l\'écran allumé';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get language => 'Langue';

  @override
  String get systemDefault => 'Langue du système';

  @override
  String get english => 'English';

  @override
  String get russian => 'Русский';

  @override
  String get timer => 'Minuteur';

  @override
  String get breakLabel => 'Pause';

  @override
  String get cycles => 'Cycles';

  @override
  String get chooseTimeDescription =>
      'Choisissez une durée et accordez-lui toute votre attention.';

  @override
  String get custom => 'Personnalisé';

  @override
  String get customTime => 'Durée personnalisée';

  @override
  String get minutesInput => 'Minutes';

  @override
  String get cancel => 'Annuler';

  @override
  String get set => 'Valider';

  @override
  String get completedTimeEmpty => 'Votre temps terminé apparaîtra ici.';

  @override
  String get focusDescription =>
      'Cycles Pomodoro : du temps de concentration suivi d\'une courte pause.';

  @override
  String get sessionPlan => 'Plan de la session';

  @override
  String cycleProgress(int current, int total) {
    return 'Cycle $current sur $total';
  }

  @override
  String get sessionComplete => 'Session terminée';

  @override
  String get focusComplete => 'Focus terminé';

  @override
  String get statsDescription =>
      'Le temps tel qu\'il s\'est écoulé. Ni plus, ni moins.';

  @override
  String get bestDay => 'Meilleur jour';

  @override
  String bestDayWithDate(String date) {
    return 'Meilleur jour · $date';
  }

  @override
  String get averagePerActiveDay => 'Moyenne par jour actif';

  @override
  String get sessions => 'Sessions';

  @override
  String get partialSessions => 'Sessions partielles';

  @override
  String get noSessionsYet => 'Aucune session pour l\'instant.';

  @override
  String get flipFocusUser => 'Utilisateur Stillpoint';

  @override
  String get personalize => 'Personnaliser';

  @override
  String get darkGrey => 'Gris foncé';

  @override
  String get softLight => 'Lumière douce';

  @override
  String get cleanGrey => 'Gris épuré';

  @override
  String get amberGold => 'Or ambré';

  @override
  String get vipThemeCollection => 'Stillpoint VIP';

  @override
  String get upgradeToVip => 'Débloquer VIP';

  @override
  String get vipUnlocked => 'VIP débloqué';

  @override
  String get vipDescriptionReal =>
      'Achat unique. Débloque les statistiques détaillées, les sons de concentration, la protection de série, les thèmes premium, des sons supplémentaires et les étiquettes illimitées.';

  @override
  String get vipUnlockedDescription =>
      'La carte de l\'année et le rapport sont dans Statistiques, les sons de concentration dans Réglages → Son, les thèmes dans Personnaliser → Thèmes. La protection de série fonctionne automatiquement.';

  @override
  String get signInToUpgrade =>
      'Connectez-vous d\'abord à votre compte pour acheter VIP.';

  @override
  String get purchasePending => 'Finalisation de l\'achat...';

  @override
  String get localDataOnly => 'Données locales uniquement';

  @override
  String get privacyIntro =>
      'Cette politique décrit comment Stillpoint traite les données dans la version actuelle.';

  @override
  String get privacyAccountsOptional =>
      'La création d\'un compte est facultative. Stillpoint fonctionne entièrement hors ligne sans compte.';

  @override
  String get privacyLocalStorage =>
      'Les sessions de minuteur et de focus, les statistiques, le thème, la langue et les réglages restent toujours d\'abord sur l\'appareil, avec ou sans compte.';

  @override
  String get privacyDataStoredOnServer =>
      'Si vous créez un compte, le serveur conserve votre adresse e-mail, un mot de passe haché (jamais le mot de passe en clair), l\'historique de vos sessions de minuteur et de focus avec leurs étiquettes et, uniquement si vous achetez VIP, votre jeton d\'achat, l\'identifiant du produit et l\'état de l\'accès.';

  @override
  String get privacyBackendSync =>
      'Une fois connecté, vos sessions sont synchronisées avec notre serveur pour que votre historique soit disponible sur un autre appareil. Cela n\'a lieu qu\'après avoir explicitement créé un compte ou vous être connecté.';

  @override
  String get privacyAccountDeletion =>
      'Vous pouvez supprimer définitivement votre compte et toutes ses données sur le serveur à tout moment via Compte -> Supprimer le compte.';

  @override
  String get privacyVipPurchase =>
      'Stillpoint propose un seul achat facultatif et unique (VIP à vie) via Google Play. Google Play traite le paiement directement : Stillpoint ne voit jamais les données de votre carte. L\'achat est vérifié auprès des serveurs de Google Play avant le déblocage de VIP. Aucun abonnement n\'est proposé.';

  @override
  String get privacyNoAnalytics =>
      'L\'application n\'inclut ni outil d\'analyse ni rapport de plantage.';

  @override
  String get privacyLocalDeviceApis =>
      'Le son, la vibration, l\'écran allumé, les notifications, le widget d\'écran d\'accueil et le capteur de mouvement (pour le mode retournement) utilisent des API locales de l\'appareil. Les données de mouvement ne sont lues que pendant une séance en mode retournement (sur Android aussi écran éteint, via un service en arrière-plan qui affiche toujours une notification), sont traitées sur l\'appareil et ne sont jamais enregistrées ni envoyées.';

  @override
  String get privacyFutureFeatures =>
      'Si des outils d\'analyse ou des rapports de plantage sont un jour ajoutés, cette politique sera mise à jour au préalable.';

  @override
  String get privacyNoSale =>
      'L\'application ne vend aucune donnée personnelle.';

  @override
  String get privacyFutureUpdate =>
      'Vous pouvez supprimer les données locales de cet appareil en effaçant les données de l\'application ou en la désinstallant ; c\'est indépendant de la suppression de votre compte sur le serveur.';

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
      zero: '0 min',
    );
    return '$_temp0';
  }

  @override
  String get currentStreak => 'Série actuelle';

  @override
  String get bestStreak => 'Meilleure série';

  @override
  String streakDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
      zero: '0 jour',
    );
    return '$_temp0';
  }

  @override
  String get dailyFocusTime => 'Temps de focus quotidien (30 jours)';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h',
      one: '1 h',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String minutesValue(int count) {
    return '$count min';
  }

  @override
  String get customTimeInvalid => 'Saisissez un nombre entre 1 et 1440.';

  @override
  String get history => 'Historique';

  @override
  String get viewAll => 'Tout voir';

  @override
  String get delete => 'Supprimer';

  @override
  String get deleteAll => 'Tout supprimer';

  @override
  String get deleteSessionConfirmTitle => 'Supprimer cette session ?';

  @override
  String get deleteSessionConfirmMessage =>
      'La session sera retirée de votre historique local. Cette action est irréversible.';

  @override
  String get deleteAllConfirmTitle => 'Supprimer toutes les sessions ?';

  @override
  String get deleteAllConfirmMessage =>
      'Tout l\'historique local du minuteur et du focus sera supprimé. Cette action est irréversible.';

  @override
  String get sessionDeleted => 'Session supprimée';

  @override
  String get allSessionsDeleted => 'Toutes les sessions supprimées';

  @override
  String get historyEmpty =>
      'Aucune session pour l\'instant. Les sessions terminées et arrêtées apparaissent ici.';

  @override
  String get historyFilterEmpty =>
      'Aucune session ne correspond à ces filtres.';

  @override
  String get export => 'Exporter';

  @override
  String get import => 'Importer';

  @override
  String get exportSuccess => 'Sessions exportées.';

  @override
  String get exportFailed => 'Échec de l\'export.';

  @override
  String get importConfirmTitle => 'Importer des sessions ?';

  @override
  String get importConfirmMessage =>
      'Les sessions du fichier choisi seront ajoutées à votre historique local. Les sessions déjà présentes (par identifiant) sont ignorées.';

  @override
  String importSuccess(int imported, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported sessions importées',
      one: '1 session importée',
      zero: 'Aucune nouvelle session importée',
    );
    return '$_temp0, $skipped ignorée(s).';
  }

  @override
  String get importFailed => 'Échec de l\'import.';

  @override
  String get importCancelled => 'Import annulé.';

  @override
  String get addPreset => 'Ajouter un préréglage';

  @override
  String get presetAlreadyExists => 'Ce préréglage existe déjà.';

  @override
  String get presetRemoved => 'Préréglage supprimé.';

  @override
  String get undo => 'Annuler';

  @override
  String get resumeSessionTitle => 'Reprendre votre session ?';

  @override
  String get resumeSessionMessage =>
      'Stillpoint a trouvé une session inachevée qui n\'a pas été enregistrée la dernière fois.';

  @override
  String get resumeAction => 'Reprendre';

  @override
  String get discardAction => 'Abandonner';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get signIn => 'Se connecter';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get alreadyHaveAccount => 'Déjà un compte ? Se connecter';

  @override
  String get needAccount => 'Pas de compte ? En créer un';

  @override
  String signedInAs(String email) {
    return 'Connecté en tant que $email';
  }

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get accountSyncNote =>
      'Les sessions enregistrées à partir de maintenant seront synchronisées avec votre compte sur tous vos appareils.';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get deleteAccountConfirmTitle => 'Supprimer votre compte ?';

  @override
  String get deleteAccountConfirmMessage =>
      'Votre compte et toutes les sessions stockées sur le serveur seront définitivement supprimés. L\'historique local de cet appareil n\'est pas affecté, sauf si vous l\'effacez aussi depuis l\'Historique. Saisissez votre mot de passe pour confirmer.';

  @override
  String get accountDeleted => 'Compte supprimé.';

  @override
  String get notifTimerRunningTitle => 'Minuteur en cours';

  @override
  String get notifFocusRunningTitle => 'Focus en cours';

  @override
  String get notifBreakRunningTitle => 'Pause en cours';

  @override
  String get notifRunningBody => 'Touchez pour revenir à Stillpoint';

  @override
  String notifBreakStartedTitle(int cycle, int total) {
    return 'Bloc de focus $cycle sur $total terminé';
  }

  @override
  String get notifBreakStartedBody =>
      'C\'est l\'heure de la pause : levez-vous, étirez-vous, respirez.';

  @override
  String notifFocusStartedTitle(int cycle, int total) {
    return 'Fin de la pause : bloc de focus $cycle sur $total';
  }

  @override
  String get notifFocusStartedBody =>
      'Retournez votre téléphone écran vers le bas et reprenez.';

  @override
  String get notifFinishedTitle => 'Session terminée';

  @override
  String get notifFinishedBody =>
      'Bravo ! Votre temps de focus est enregistré.';

  @override
  String get reminderTitle => 'C\'est l\'heure du focus';

  @override
  String get reminderBody =>
      'Une courte session aujourd\'hui entretient l\'habitude.';

  @override
  String reminderGoalBody(int minutes) {
    return 'Objectif du jour : $minutes min de focus.';
  }

  @override
  String reminderStreakBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Gardez votre série de $days jours !',
      one: 'Gardez votre série de 1 jour !',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSetting => 'Notifications de session';

  @override
  String get notificationsSettingSubtitle =>
      'Compte à rebours et alertes quand l\'application est en arrière-plan';

  @override
  String get exactAlarmsSetting => 'Alertes précises';

  @override
  String get exactAlarmsOn => 'Les alertes arrivent à l\'heure';

  @override
  String get exactAlarmsOff =>
      'Autorisez pour que l\'économie de batterie ne retarde pas les alertes';

  @override
  String get exactAlarmDialogTitle => 'Des alertes pile à l\'heure';

  @override
  String get exactAlarmDialogBody =>
      'Pour économiser la batterie, Android peut retarder de plusieurs minutes l\'alerte de fin de session. Autorisez « Alarmes et rappels » pour Stillpoint afin qu\'elle sonne à l\'heure.';

  @override
  String get allowAction => 'Autoriser';

  @override
  String get notNowAction => 'Pas maintenant';

  @override
  String get flipModeSetting => 'Retourner pour se concentrer';

  @override
  String get flipModeSettingSubtitle =>
      'Démarre quand le téléphone est retourné, se met en pause si vous le soulevez';

  @override
  String get dailyGoalSetting => 'Objectif quotidien';

  @override
  String get dailyGoalOff => 'Désactivé';

  @override
  String get remindersSetting => 'Rappel quotidien';

  @override
  String get reminderTimeSetting => 'Heure du rappel';

  @override
  String get flipToStartTitle => 'Retournez votre téléphone';

  @override
  String get flipToStartBody =>
      'Le minuteur démarre dès que l\'écran est tourné vers la table.';

  @override
  String get startWithoutFlip => 'Démarrer sans retourner';

  @override
  String get phonePickedUpTitle => 'Téléphone soulevé';

  @override
  String get phonePickedUpBody =>
      'Le focus est en pause. Retournez de nouveau le téléphone pour continuer.';

  @override
  String interruptionsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count interruptions',
      one: '1 interruption',
      zero: 'Aucune interruption',
    );
    return '$_temp0';
  }

  @override
  String goalProgress(int done, int goal) {
    return '$done sur $goal min';
  }

  @override
  String get goalReached => 'Objectif atteint !';

  @override
  String goalRemaining(int minutes) {
    return 'Encore $minutes min';
  }

  @override
  String focusedTodayValue(int minutes) {
    return '$minutes min de focus aujourd\'hui';
  }

  @override
  String get setDailyGoal => 'Définir un objectif quotidien';

  @override
  String get tagLabel => 'Étiquette';

  @override
  String get tagNone => 'Sans étiquette';

  @override
  String get tagWork => 'Travail';

  @override
  String get tagStudy => 'Études';

  @override
  String get tagReading => 'Lecture';

  @override
  String get addTag => 'Nouvelle étiquette';

  @override
  String get tagNameHint => 'Nom de l\'étiquette';

  @override
  String get tagDuplicate => 'Cette étiquette existe déjà';

  @override
  String get tagInvalid => 'Saisissez de 1 à 24 caractères';

  @override
  String tagLimitReached(int limit) {
    return 'La version gratuite permet jusqu\'à $limit étiquettes. VIP supprime la limite.';
  }

  @override
  String removeTagTitle(String name) {
    return 'Supprimer l\'étiquette « $name » ?';
  }

  @override
  String get removeTagMessage => 'Les sessions passées gardent leur étiquette.';

  @override
  String get removeAction => 'Supprimer';

  @override
  String get byTagTitle => 'Par étiquette';

  @override
  String get achievementsTitle => 'Succès';

  @override
  String achievementUnlocked(String name) {
    return 'Succès débloqué : $name';
  }

  @override
  String achievementsProgress(int unlocked, int total) {
    return '$unlocked sur $total';
  }

  @override
  String get achFirstFocus => 'Premier focus';

  @override
  String get achFirstFocusDesc => 'Terminez votre première session';

  @override
  String get achSessions10 => 'Échauffement';

  @override
  String get achSessions10Desc => 'Terminez 10 sessions';

  @override
  String get achSessions50 => 'Régularité';

  @override
  String get achSessions50Desc => 'Terminez 50 sessions';

  @override
  String get achSessions100 => 'Centurion';

  @override
  String get achSessions100Desc => 'Terminez 100 sessions';

  @override
  String get achHours1 => 'Première heure';

  @override
  String get achHours1Desc => 'Cumulez 1 heure de focus';

  @override
  String get achHours10 => 'Dix heures';

  @override
  String get achHours10Desc => 'Cumulez 10 heures de focus';

  @override
  String get achHours50 => 'Plongée profonde';

  @override
  String get achHours50Desc => 'Cumulez 50 heures de focus';

  @override
  String get achHours100 => 'Maître du focus';

  @override
  String get achHours100Desc => 'Cumulez 100 heures de focus';

  @override
  String get achStreak3 => 'Sur la lancée';

  @override
  String get achStreak3Desc => 'Concentrez-vous 3 jours d\'affilée';

  @override
  String get achStreak7 => 'Semaine solide';

  @override
  String get achStreak7Desc => 'Concentrez-vous 7 jours d\'affilée';

  @override
  String get achStreak30 => 'Inarrêtable';

  @override
  String get achStreak30Desc => 'Concentrez-vous 30 jours d\'affilée';

  @override
  String get achDeepWork => 'Travail en profondeur';

  @override
  String get achDeepWorkDesc =>
      'Terminez une session unique de 60 minutes ou plus';

  @override
  String get achEarlyBird => 'Lève-tôt';

  @override
  String get achEarlyBirdDesc => 'Terminez une session avant 9 h';

  @override
  String get achNightOwl => 'Oiseau de nuit';

  @override
  String get achNightOwlDesc => 'Terminez une session après 22 h';

  @override
  String get achGoalWeek => 'Objectif en vue';

  @override
  String get achGoalWeekDesc => 'Atteignez votre objectif quotidien 7 jours';

  @override
  String get shareWeek => 'Partager ma semaine';

  @override
  String get shareAction => 'Partager';

  @override
  String get shareCardTitle => 'Ma semaine de focus';

  @override
  String get shareCardFooter => 'Stillpoint · minuteur Pomodoro et focus';

  @override
  String shareText(String hours) {
    return 'Ma semaine de focus dans Stillpoint : $hours. Essayez :';
  }

  @override
  String get shareFailed => 'Partage impossible pour le moment';

  @override
  String get forestNight => 'Nuit en forêt';

  @override
  String get oceanDeep => 'Océan profond';

  @override
  String get soundSingingBowl => 'Bol chantant';

  @override
  String get soundWoodBlock => 'Bloc de bois';

  @override
  String get vipOnly => 'Disponible avec VIP';

  @override
  String get vipBenefitThemes => '3 thèmes premium';

  @override
  String get vipBenefitSounds => '2 sons de fin supplémentaires';

  @override
  String get vipBenefitTags => 'Étiquettes de session illimitées';

  @override
  String widgetStart(int minutes) {
    return 'Démarrer $minutes min';
  }

  @override
  String get restorePurchases => 'Restaurer les achats';

  @override
  String get vipPendingPayment =>
      'Paiement en attente. Le VIP se débloquera dès que Google le confirmera.';

  @override
  String get vipNotFound => 'Aucun achat VIP trouvé sur ce compte Google.';

  @override
  String upgradeToVipPrice(String price) {
    return 'Débloquer VIP · $price';
  }

  @override
  String get storeUnavailable =>
      'Google Play n\'est pas disponible sur cet appareil.';

  @override
  String get vipUnavailable => 'Le VIP n\'est pas encore disponible.';

  @override
  String get vipOneTime => 'Achat unique. Sans abonnement.';

  @override
  String get purchaseFailed => 'L\'achat n\'a pas abouti.';

  @override
  String get modeCountdown => 'Minuteur';

  @override
  String get modeStopwatch => 'Chronomètre';

  @override
  String get modePomodoro => 'Pomodoro';

  @override
  String get modeInterval => 'Intervalles';

  @override
  String get modeMulti => 'Multi-minuteur';

  @override
  String get modeScenario => 'Programme';

  @override
  String get stageTimer => 'Minuteur';

  @override
  String get stagePrepare => 'Préparation';

  @override
  String get stageWork => 'Travail';

  @override
  String get stageRest => 'Repos';

  @override
  String get stageLongRest => 'Longue pause';

  @override
  String get stageCooldown => 'Retour au calme';

  @override
  String get stageWarmUp => 'Échauffement';

  @override
  String get stageLearn => 'Apprendre';

  @override
  String get stageReview => 'Révision';

  @override
  String get stageSet => 'Série';

  @override
  String get stageInhale => 'Inspirez';

  @override
  String get stageHold => 'Retenez';

  @override
  String get stageExhale => 'Expirez';

  @override
  String get stageSettle => 'Installez-vous';

  @override
  String get stageMeditate => 'Méditez';

  @override
  String get stageReturn => 'Revenez';

  @override
  String get stageStretch => 'Étirements';

  @override
  String get stagePlanDay => 'Planifier la journée';

  @override
  String get stageRead => 'Lecture';

  @override
  String get stageRound => 'Manche';

  @override
  String get categoryWork => 'Travail';

  @override
  String get categoryStudy => 'Études';

  @override
  String get categorySport => 'Sport';

  @override
  String get categoryCooking => 'Cuisine';

  @override
  String get categoryRest => 'Repos';

  @override
  String get categorySleep => 'Sommeil';

  @override
  String get categoryMeditation => 'Méditation';

  @override
  String get categoryGames => 'Jeux';

  @override
  String get categoryHome => 'Maison';

  @override
  String get categoryOther => 'Autre';

  @override
  String get statusReady => 'Prêt';

  @override
  String get statusRunning => 'En cours';

  @override
  String get statusPaused => 'En pause';

  @override
  String get statusWaiting => 'Vous attend';

  @override
  String get statusFinished => 'Terminé';

  @override
  String get reasonCompleted => 'Terminé';

  @override
  String get reasonStopped => 'Arrêté avant la fin';

  @override
  String get tplPomodoro => 'Pomodoro classique';

  @override
  String get tplPomodoroDesc =>
      '4 × 25 min de travail avec pauses de 5 min, puis 15 min de pause';

  @override
  String get tplDeepWork => 'Travail en profondeur';

  @override
  String get tplDeepWorkDesc =>
      '3 × 50 min de concentration avec pauses de 10 min';

  @override
  String get tplStudy => 'Séance d\'étude';

  @override
  String get tplStudyDesc => '3 blocs de 45 min et 15 min de révision';

  @override
  String get tplHiit => 'HIIT';

  @override
  String get tplHiitDesc =>
      'Échauffement, 10 tours de 40 s d\'effort / 20 s de repos, retour au calme';

  @override
  String get tplTabata => 'Tabata';

  @override
  String get tplTabataDesc => '8 tours de 20 s à fond / 10 s de repos';

  @override
  String get tplStrength => 'Séries de force';

  @override
  String get tplStrengthDesc =>
      '5 séries avec 90 s de repos ; vous attend après chaque série';

  @override
  String get tplEggs => 'Œufs durs';

  @override
  String get tplEggsDesc => 'Mollets ; rappel une minute avant';

  @override
  String get tplTea => 'Thé';

  @override
  String get tplPasta => 'Pâtes';

  @override
  String get tplBreathing => 'Respiration carrée';

  @override
  String get tplBreathingDesc =>
      'Inspirez, retenez, expirez, retenez — 4 s chacun, 8 tours';

  @override
  String get tplMeditation => 'Méditation';

  @override
  String get tplMeditationDesc =>
      '10 minutes avec un début et une fin en douceur';

  @override
  String get tplNap => 'Sieste éclair';

  @override
  String get tplNapDesc => '20 minutes pour se réveiller frais';

  @override
  String get tplSleep => 'Se détendre';

  @override
  String get tplSleepDesc => '30 minutes pour décompresser avant de dormir';

  @override
  String get tplMorning => 'Routine du matin';

  @override
  String get tplMorningDesc => 'S\'étirer, planifier la journée, lire';

  @override
  String get tplGameRounds => 'Manches de jeu';

  @override
  String get tplGameRoundsDesc =>
      '3 manches de 3 min ; attend entre les manches';

  @override
  String get tplCleaning => 'Rangement express';

  @override
  String get tplCleaningDesc => '15 minutes de ménage concentré';

  @override
  String timeRemaining(String time) {
    return 'Il reste $time';
  }

  @override
  String elapsedTime(String time) {
    return '$time écoulé';
  }

  @override
  String get resetAction => 'Réinitialiser';

  @override
  String get resetTimerTitle => 'Réinitialiser ce minuteur ?';

  @override
  String get resetTimerMessage =>
      'Il revient au début. Le temps déjà passé est enregistré dans l\'historique.';

  @override
  String get finishAction => 'Terminer';

  @override
  String get finishTimerTitle => 'Terminer maintenant ?';

  @override
  String get finishTimerMessage =>
      'Le minuteur s\'arrête et est enregistré comme arrêté avant la fin.';

  @override
  String get nextAction => 'Suivant';

  @override
  String get repeatAction => 'Recommencer';

  @override
  String get lapAction => 'Tour';

  @override
  String get minusMinute => '−1 min';

  @override
  String get plusMinute => '+1 min';

  @override
  String get plusFiveMinutes => '+5 min';

  @override
  String get skipStage => 'Passer';

  @override
  String get fullscreen => 'Plein écran';

  @override
  String get exitFullscreen => 'Quitter le plein écran';

  @override
  String get holdToReset => 'Maintenez appuyé pour réinitialiser';

  @override
  String pomodoroSessionOf(int current, int total) {
    return 'Séance $current sur $total';
  }

  @override
  String pomodoroDone(int count) {
    return '$count séances faites';
  }

  @override
  String roundOf(int current, int total) {
    return 'Tour $current sur $total';
  }

  @override
  String cycleOf(int current, int total) {
    return 'Cycle $current sur $total';
  }

  @override
  String cycleNumber(int current) {
    return 'Cycle $current';
  }

  @override
  String nextStage(String name, String duration) {
    return 'Ensuite : $name, $duration';
  }

  @override
  String get overallProgress => 'Progression totale';

  @override
  String totalLeft(String time) {
    return 'Il reste $time au total';
  }

  @override
  String lapNumber(int number) {
    return 'Tour $number';
  }

  @override
  String lapsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tours',
      one: '1 tour',
    );
    return '$_temp0';
  }

  @override
  String get lapTime => 'Tour';

  @override
  String get lapTotal => 'Total';

  @override
  String get lapDiff => 'Écart';

  @override
  String get lapBest => 'Meilleur';

  @override
  String get lapWorst => 'Plus lent';

  @override
  String get lapAverage => 'Moyenne';

  @override
  String get noLapsYet =>
      'Appuyez sur Tour pour enregistrer des temps intermédiaires.';

  @override
  String get sortByNumber => 'Trier par numéro';

  @override
  String get sortByLapTime => 'Trier par temps au tour';

  @override
  String get copyAction => 'Copier';

  @override
  String get copied => 'Copié';

  @override
  String get renameAction => 'Renommer';

  @override
  String get timerNameHint => 'Nom (facultatif)';

  @override
  String get save => 'Enregistrer';

  @override
  String get ok => 'OK';

  @override
  String get timerGone => 'Ce minuteur ne tourne plus.';

  @override
  String get tooManyTimers =>
      'Trop de minuteurs. Retirez d\'abord ceux qui sont terminés.';

  @override
  String durationSeconds(int count) {
    return '$count s';
  }

  @override
  String get unitHours => 'heures';

  @override
  String get unitMinutes => 'min';

  @override
  String get unitSeconds => 's';

  @override
  String get increase => 'Augmenter';

  @override
  String get decrease => 'Diminuer';

  @override
  String get tapToType => 'Touchez pour saisir une durée';

  @override
  String get enterDuration => 'Saisir la durée';

  @override
  String get typeDigits => 'Saisissez des chiffres';

  @override
  String get keypadHint =>
      'Les chiffres se remplissent par la droite : 1 5 3 0 = 15:30';

  @override
  String get clearAction => 'Effacer';

  @override
  String get deleteDigit => 'Effacer un chiffre';

  @override
  String timerDoneTitle(String name) {
    return '$name est terminé';
  }

  @override
  String get timerDoneBody =>
      'Ouvrez l\'app pour recommencer, prolonger ou fermer.';

  @override
  String stageEndedTitle(String name) {
    return '$name : étape terminée';
  }

  @override
  String get stageWaitingBody => 'Touchez Suivant dans l\'app pour continuer.';

  @override
  String get nextStageStarted => 'L\'étape suivante a commencé';

  @override
  String get packMinimal => 'Minimal';

  @override
  String get packDigital => 'Numérique';

  @override
  String get packSoft => 'Doux';

  @override
  String get packSport => 'Sport';

  @override
  String get eventStart => 'Départ';

  @override
  String get eventWarning => 'Avertissement avant la fin';

  @override
  String get eventLastSeconds => '3 dernières secondes';

  @override
  String get eventFinish => 'Fin';

  @override
  String get eventWorkStart => 'Début du travail';

  @override
  String get eventRestStart => 'Début du repos';

  @override
  String get ringThin => 'Fin';

  @override
  String get ringThick => 'Épais';

  @override
  String get ringDouble => 'Double';

  @override
  String get ringMinimal => 'Minimal';

  @override
  String get ringGlow => 'Lueur';

  @override
  String get timersTab => 'Minuteurs';

  @override
  String get activeSessionsAction => 'Minuteurs actifs';

  @override
  String get libraryAction => 'Bibliothèque';

  @override
  String get historyStatsAction => 'Historique et statistiques';

  @override
  String get timerSettingsAction => 'Réglages des minuteurs';

  @override
  String get importExportAction => 'Import / export';

  @override
  String get newTimerAction => 'Nouveau minuteur';

  @override
  String get quickPresetsTitle => 'Préréglages rapides';

  @override
  String get editPresetsAction => 'Modifier';

  @override
  String get addPresetAction => 'Ajouter un préréglage';

  @override
  String get presetLabelHint => 'Libellé (facultatif)';

  @override
  String get presetLimitReached =>
      'Vous pouvez garder jusqu\'à 30 préréglages.';

  @override
  String get suggestedTitle => 'Pour vous';

  @override
  String suggestionReason(int count) {
    return 'Lancé $count fois';
  }

  @override
  String get suggestionsExplain =>
      'Les suggestions viennent uniquement des minuteurs lancés ici et restent sur cet appareil.';

  @override
  String get nameLabel => 'Nom';

  @override
  String get categoryLabel => 'Catégorie';

  @override
  String get repeatLabel => 'Répéter';

  @override
  String get repeatOnce => 'Une fois';

  @override
  String repeatTimes(int count) {
    return '$count fois';
  }

  @override
  String get repeatForever => 'Jusqu\'à l\'arrêt';

  @override
  String get warningsLabel => 'Prévenir avant la fin';

  @override
  String get customWarning => 'Personnalisé…';

  @override
  String get setDurationFirst => 'Définissez d\'abord une durée.';

  @override
  String get pomodoroWorkLabel => 'Travail';

  @override
  String get pomodoroShortLabel => 'Courte pause';

  @override
  String get pomodoroLongLabel => 'Longue pause';

  @override
  String get pomodoroBeforeLongLabel => 'Séances avant la longue pause';

  @override
  String get pomodoroCyclesLabel => 'Cycles';

  @override
  String get autoStartNextLabel => 'Lancer l\'étape suivante automatiquement';

  @override
  String get projectLabel => 'Projet';

  @override
  String get taskLabel => 'Tâche en cours';

  @override
  String todayWork(String duration) {
    return 'Aujourd\'hui : $duration de travail';
  }

  @override
  String get skipBreakAction => 'Passer la pause';

  @override
  String get endCycleAction => 'Terminer le cycle';

  @override
  String get workoutsTitle => 'Entraînements';

  @override
  String get newWorkoutAction => 'Nouvel entraînement';

  @override
  String stagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étapes',
      one: '1 étape',
    );
    return '$_temp0';
  }

  @override
  String get foreverLabel => 'se répète jusqu\'à l\'arrêt';

  @override
  String get multiEmpty =>
      'Aucun minuteur pour l\'instant. Ajoutez-en plusieurs pour les faire tourner en parallèle — chacun est indépendant.';

  @override
  String get addTimerAction => 'Ajouter un minuteur';

  @override
  String get searchTimersHint => 'Rechercher des minuteurs';

  @override
  String get pauseAllAction => 'Tout mettre en pause';

  @override
  String get colorLabel => 'Couleur';

  @override
  String get showAllTimers => 'Retour aux réglages';

  @override
  String get currentTimerTitle => 'Minuteur actuel';

  @override
  String otherRunningCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres minuteurs en cours',
      one: '1 autre minuteur en cours',
    );
    return '$_temp0';
  }

  @override
  String get activeSessionsTitle => 'Minuteurs actifs';

  @override
  String get noActiveTimers => 'Rien ne tourne pour le moment.';

  @override
  String nextToFinish(String name, String time) {
    return 'Prochain à finir : $name dans $time';
  }

  @override
  String activeSummary(int running, int paused) {
    return '$running en cours · $paused en pause';
  }

  @override
  String get sortByEndTime => 'Trier par heure de fin';

  @override
  String get groupByCategory => 'Grouper par catégorie';

  @override
  String get clearFinishedAction => 'Retirer les terminés';

  @override
  String get libraryTitle => 'Bibliothèque';

  @override
  String get templatesTitle => 'Modèles';

  @override
  String get myProgramsTitle => 'Mes programmes';

  @override
  String get favoritesTitle => 'Favoris';

  @override
  String get allFilter => 'Tous';

  @override
  String get searchProgramsHint => 'Rechercher par nom';

  @override
  String get newProgramAction => 'Nouveau programme';

  @override
  String get editAction => 'Modifier';

  @override
  String get duplicateAction => 'Dupliquer';

  @override
  String deleteProgramTitle(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get deleteProgramMessage =>
      'Les minuteurs déjà lancés à partir de lui continuent.';

  @override
  String get addFavoriteAction => 'Ajouter aux favoris';

  @override
  String get removeFavoriteAction => 'Retirer des favoris';

  @override
  String copyName(String name) {
    return '$name (copie)';
  }

  @override
  String get emptyLibrary =>
      'Aucun résultat. Essayez une autre recherche ou catégorie.';

  @override
  String get saveAsProgramAction => 'Enregistrer comme programme';

  @override
  String get programSaved => 'Enregistré dans votre bibliothèque';

  @override
  String get moveAction => 'Changer de catégorie';

  @override
  String get editorNewTitle => 'Nouveau programme';

  @override
  String get editorEditTitle => 'Modifier le programme';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get iconLabel => 'Icône';

  @override
  String get typeLabel => 'Type';

  @override
  String get addBlockAction => 'Ajouter un bloc';

  @override
  String get addStageAction => 'Ajouter une étape';

  @override
  String blockTitle(int number) {
    return 'Bloc $number';
  }

  @override
  String get blockRepeatLabel => 'Répéter le bloc';

  @override
  String get stageNameHint => 'Nom de l\'étape (facultatif)';

  @override
  String get programRepeatLabel => 'Répéter tout le programme';

  @override
  String get autoAdvanceLabel => 'Continuer automatiquement';

  @override
  String get autoAdvanceHint =>
      'Désactivé, il vous attend à la fin de chaque étape.';

  @override
  String get previewTitle => 'Aperçu';

  @override
  String totalDurationLabel(String duration) {
    return 'Total : $duration';
  }

  @override
  String get nameRequired => 'Donnez-lui un nom.';

  @override
  String get discardChangesTitle => 'Abandonner les modifications ?';

  @override
  String get removeStageAction => 'Retirer l\'étape';

  @override
  String get removeBlockAction => 'Retirer le bloc';

  @override
  String get moveUpAction => 'Monter';

  @override
  String get moveDownAction => 'Descendre';

  @override
  String get startNowAction => 'Lancer maintenant';

  @override
  String get editorIntro =>
      'Un programme est une liste d\'étapes. Regroupez des étapes en bloc pour les répéter, par ex. 40 s d\'effort + 20 s de repos × 10.';

  @override
  String timerFinishedTitle(String name) {
    return '$name terminé';
  }

  @override
  String get howDidItGo =>
      'Comment ça s\'est passé ? (facultatif, pour vous seul)';

  @override
  String get noteHint => 'Ajouter une note';

  @override
  String get closeAction => 'Fermer';

  @override
  String rateValue(int rating) {
    return '$rating sur 5';
  }

  @override
  String get activityTitle => 'Historique des minuteurs';

  @override
  String get overviewTab => 'Aperçu';

  @override
  String get historyTab => 'Historique';

  @override
  String get totalTimeLabel => 'Temps total';

  @override
  String get completedLabel => 'Terminés';

  @override
  String get stoppedLabel => 'Arrêtés avant la fin';

  @override
  String get averageLabel => 'Moyenne';

  @override
  String get longestLabel => 'Le plus long';

  @override
  String get byModeTitle => 'Par mode';

  @override
  String get byCategoryTitle => 'Par catégorie';

  @override
  String get dailyTitle => '14 jours';

  @override
  String get weeklyTitle => '8 semaines';

  @override
  String get monthlyTitle => '6 mois';

  @override
  String get periodCompareTitle => 'Cette semaine vs la précédente';

  @override
  String get topProgramsTitle => 'Les plus utilisés';

  @override
  String get noActivityYet =>
      'Rien pour l\'instant. Les minuteurs terminés et arrêtés apparaissent ici.';

  @override
  String get completedFilter => 'Terminés';

  @override
  String get stoppedFilter => 'Arrêtés';

  @override
  String get newestSort => 'Plus récents';

  @override
  String get longestSort => 'Plus longs';

  @override
  String get searchHistoryHint => 'Rechercher dans l\'historique';

  @override
  String get deleteEntryTitle => 'Supprimer cette entrée ?';

  @override
  String get clearActivityTitle =>
      'Supprimer tout l\'historique des minuteurs ?';

  @override
  String get clearActivityMessage =>
      'Toutes les entrées de l\'historique des minuteurs seront supprimées de cet appareil. Les sessions de concentration ne sont pas touchées.';

  @override
  String get plannedLabel => 'Prévu';

  @override
  String get actualLabel => 'Réel';

  @override
  String get startedLabel => 'Début';

  @override
  String get endedLabel => 'Fin';

  @override
  String get resultLabel => 'Résultat';

  @override
  String get stagesLabel => 'Étapes';

  @override
  String get workTimeLabel => 'Temps de travail';

  @override
  String get exportCsvAction => 'Exporter en CSV';

  @override
  String get ratingLabel => 'Votre note';

  @override
  String get noteLabel => 'Note';

  @override
  String changeUp(int percent) {
    return '+$percent % vs la semaine dernière';
  }

  @override
  String changeDown(int percent) {
    return '−$percent % vs la semaine dernière';
  }

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séances',
      one: '1 séance',
    );
    return '$_temp0';
  }

  @override
  String skippedEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrées illisibles ont été ignorées.',
      one: '1 entrée illisible a été ignorée.',
    );
    return '$_temp0';
  }

  @override
  String get soundsSection => 'Sons';

  @override
  String get soundPackLabel => 'Jeu de sons';

  @override
  String get volumeLabel => 'Volume';

  @override
  String get previewAction => 'Écouter';

  @override
  String get vibrationSection => 'Vibration';

  @override
  String get appearanceSection => 'Apparence';

  @override
  String get ringStyleLabel => 'Barre de progression';

  @override
  String get ringThicknessLabel => 'Épaisseur de la barre';

  @override
  String get digitSizeLabel => 'Taille des chiffres';

  @override
  String get showHundredthsLabel => 'Centièmes sur le chronomètre';

  @override
  String get reduceMotionLabel => 'Réduire les animations';

  @override
  String get suggestionsSection => 'Suggestions';

  @override
  String get smartSuggestionsLabel => 'Suggérer les minuteurs fréquents';

  @override
  String get clearSuggestionsAction => 'Effacer l\'historique des suggestions';

  @override
  String get dataSection => 'Données';

  @override
  String get resetToolkitSettings => 'Réinitialiser les réglages des minuteurs';

  @override
  String get resetToolkitMessage =>
      'Sons, préréglages et apparence reviennent aux valeurs par défaut. L\'historique et les programmes sont conservés.';

  @override
  String get deleteActivityAction => 'Supprimer l\'historique des minuteurs';

  @override
  String get soundSystemNote =>
      'Les sons suivent le volume du téléphone et le mode silencieux / Ne pas déranger.';

  @override
  String get vipPackNote => 'Les jeux Doux et Sport font partie du VIP.';

  @override
  String get exportWhatTitle => 'Quoi exporter';

  @override
  String get exportEverything => 'Tout';

  @override
  String get exportSettingsOnly => 'Réglages';

  @override
  String get exportPresetsOnly => 'Préréglages rapides';

  @override
  String get exportProgramsOnly => 'Programmes';

  @override
  String get exportHistoryOnly => 'Historique';

  @override
  String get exportPeriodLabel => 'Période de l\'historique';

  @override
  String get periodAll => 'Depuis le début';

  @override
  String get periodLast30 => '30 derniers jours';

  @override
  String get periodLast7 => '7 derniers jours';

  @override
  String get exportSaved => 'Enregistré.';

  @override
  String get importPreviewTitle => 'Importer ce fichier ?';

  @override
  String importPreviewPrograms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count programmes',
      one: '1 programme',
    );
    return '$_temp0';
  }

  @override
  String importPreviewRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrées d\'historique',
      one: '1 entrée d\'historique',
    );
    return '$_temp0';
  }

  @override
  String get importPreviewSettings =>
      'Réglages et préréglages des minuteurs (remplacent les actuels)';

  @override
  String importPreviewInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments sont invalides et seront ignorés',
      one: '1 élément est invalide et sera ignoré',
    );
    return '$_temp0';
  }

  @override
  String importDone(int added, int skipped) {
    return 'Importés : $added, ignorés : $skipped.';
  }

  @override
  String get importInvalidFile =>
      'Ce fichier n\'est pas un export de minuteurs Stillpoint ou il est endommagé.';

  @override
  String get importAction => 'Importer';

  @override
  String get nothingToImport => 'Rien à importer dans ce fichier.';

  @override
  String get themeMidnight => 'Minuit';

  @override
  String get themeAmoled => 'Noir AMOLED';

  @override
  String get themeViolet => 'Violet';

  @override
  String get themeMono => 'Monochrome';

  @override
  String get themeMint => 'Menthe';

  @override
  String get moreOptions => 'Plus d\'options';

  @override
  String get restoreDefaultsAction => 'Rétablir les valeurs par défaut';

  @override
  String get themeSystem => 'Comme le système';

  @override
  String get themeSystemHint =>
      'Palette Signal, claire ou sombre comme l’appareil';

  @override
  String endsAt(String time) {
    return 'Se termine à $time';
  }

  @override
  String get moreActions => 'Plus';

  @override
  String get stopAction => 'Arrêter';

  @override
  String get settingsSectionTimer => 'Minuteur';

  @override
  String get settingsSectionSound => 'Son et vibration';

  @override
  String get settingsSectionNotifications => 'Notifications';

  @override
  String get settingsSectionAppearance => 'Apparence';

  @override
  String get settingsSectionAbout => 'À propos';

  @override
  String get timerSettingsHint =>
      'Barre de progression, chiffres, sons par événement, données';

  @override
  String get tapToShowControls => 'Touchez pour afficher les commandes';

  @override
  String get soundBloom => 'Éclosion';

  @override
  String get packSignal => 'Signal';

  @override
  String get finishSoundLabel => 'Son de fin';

  @override
  String get stageSoundsLabel => 'Sons des étapes';

  @override
  String get stageSoundsHint => 'Début, étape suivante, dernières secondes';

  @override
  String get perEventSoundsLabel => 'Sons par événement';

  @override
  String get strictModeSetting => 'Mode strict';

  @override
  String strictModeSettingSubtitle(int seconds) {
    return 'Si vous gardez le téléphone en main plus de $seconds s, la séance échoue et son temps ne compte pas';
  }

  @override
  String strictGraceTitle(int seconds) {
    return 'Reposez-le : $seconds s';
  }

  @override
  String get strictGraceBody =>
      'Retournez le téléphone écran vers le bas, sinon la séance échoue et le temps de concentration est perdu.';

  @override
  String get strictGiveUp => 'Abandonner';

  @override
  String get strictFailedTitle => 'Séance échouée';

  @override
  String get strictFailedBody =>
      'Le téléphone est resté trop longtemps en main. Ce temps ne compte ni dans vos statistiques ni dans votre série.';

  @override
  String get reasonFailed => 'Échouée (mode strict)';

  @override
  String get ambientSoundLabel => 'Son de concentration';

  @override
  String get ambientSoundHint =>
      'Joue pendant la concentration, se coupe pendant les pauses. Se mélange à votre musique.';

  @override
  String get ambientOff => 'Désactivé';

  @override
  String get ambientRain => 'Pluie';

  @override
  String get ambientWaves => 'Vagues';

  @override
  String get ambientFireplace => 'Feu de cheminée';

  @override
  String get ambientBrownNoise => 'Bruit brun';

  @override
  String get ambientPinkNoise => 'Bruit rose';

  @override
  String get yearHeatmapTitle => 'Votre année';

  @override
  String get yearHeatmapHint =>
      'Chaque case est un jour ; plus elle est vive, plus il y a de concentration. Les jours violets ont été sauvés par la protection de série.';

  @override
  String get yearHeatmapLocked =>
      'VIP : une année de concentration d\'un coup d\'œil, un rapport mensuel et la protection de série.';

  @override
  String get exportReport => 'Rapport mensuel (CSV)';

  @override
  String get reportFailed => 'Impossible de créer le rapport.';

  @override
  String get streakProtected => 'La protection de série a sauvé un jour manqué';

  @override
  String get vipBenefitStats => 'Carte de l\'année et rapport mensuel';

  @override
  String get vipBenefitAmbient =>
      'Sons de concentration : pluie, vagues, cheminée, bruit';

  @override
  String get vipBenefitFreeze =>
      'Protection de série : un jour manqué par semaine est pardonné';

  @override
  String flipStartingIn(int seconds) {
    return 'Début dans $seconds…';
  }

  @override
  String pickupsCount(int count) {
    return 'Reprises en main : $count';
  }

  @override
  String pickupsSummary(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Téléphone repris $countString fois',
      one: 'Téléphone repris une fois',
      zero: 'Téléphone jamais repris',
    );
    return '$_temp0';
  }

  @override
  String get strictModeBadge => 'Mode strict';

  @override
  String get restartSession => 'Recommencer';

  @override
  String get flipIntroTitle1 => 'Posez le téléphone écran vers le bas';

  @override
  String get flipIntroBody1 =>
      'Le minuteur ne tourne que lorsque l’écran est face à la table. Essayez maintenant.';

  @override
  String get flipIntroSensorWaiting => 'En attente du retournement…';

  @override
  String get flipIntroSensorOk =>
      'Le capteur fonctionne : le téléphone est face cachée';

  @override
  String get flipIntroNoSensor =>
      'Le capteur ne répond pas (un étui à rabat peut le masquer). Vous pouvez toujours lancer les sessions à la main.';

  @override
  String get flipIntroTitle2 => 'Le reprendre met en pause';

  @override
  String get flipIntroBody2 =>
      'Chaque reprise en main met le minuteur en pause et est comptée. Reposez le téléphone et il repart.';

  @override
  String get flipIntroTitle3 => 'Ce qui compte';

  @override
  String get flipIntroBody3 =>
      'Seul le temps face cachée compte pour vos statistiques et votre série. Les pauses n’exigent pas de retourner le téléphone. En mode strict, vous avez 10 secondes pour le reposer, sinon la session échoue.';

  @override
  String get flipIntroDone => 'Compris';

  @override
  String get flipIntroSkip => 'Passer';

  @override
  String get flipIntroSetting => 'Comment marche le retournement';

  @override
  String get flipIntroSettingSubtitle =>
      'Une courte visite avec test du capteur';

  @override
  String get breakNoFlip =>
      'Faites une pause : vous pouvez prendre le téléphone';
}
