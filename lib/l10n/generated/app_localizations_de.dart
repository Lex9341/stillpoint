// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Stillpoint';

  @override
  String get home => 'Start';

  @override
  String get focus => 'Fokus';

  @override
  String get stats => 'Statistik';

  @override
  String get statsLoadFailed => 'Statistik konnte nicht geladen werden.';

  @override
  String get account => 'Konto';

  @override
  String get themes => 'Designs';

  @override
  String get settings => 'Einstellungen';

  @override
  String get start => 'Starten';

  @override
  String get pause => 'Pausieren';

  @override
  String get resume => 'Fortsetzen';

  @override
  String get clear => 'Stoppen und speichern';

  @override
  String get done => 'Fertig';

  @override
  String get today => 'Heute';

  @override
  String get week => 'Letzte 7 Tage';

  @override
  String get month => 'Monat';

  @override
  String get allTime => 'Gesamt';

  @override
  String get recentSessions => 'Letzte Sitzungen';

  @override
  String get latestSessions => 'Neueste Sitzungen';

  @override
  String get partial => 'Teilweise';

  @override
  String get finished => 'Abgeschlossen';

  @override
  String get completed => 'Abgeschlossen';

  @override
  String get freePlan => 'Kostenloser Plan';

  @override
  String get free => 'GRATIS';

  @override
  String get vip => 'VIP';

  @override
  String get sound => 'Ton';

  @override
  String get testSound => 'Ton testen';

  @override
  String get soundSoftBell => 'Sanfte Glocke';

  @override
  String get soundDigitalPing => 'Digitaler Ping';

  @override
  String get soundCalmChime => 'Ruhiges Glockenspiel';

  @override
  String get soundSilent => 'Lautlos';

  @override
  String get vibration => 'Vibration';

  @override
  String get keepScreenAwake => 'Bildschirm anlassen';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get language => 'Sprache';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get english => 'English';

  @override
  String get russian => 'Русский';

  @override
  String get timer => 'Timer';

  @override
  String get breakLabel => 'Pause';

  @override
  String get cycles => 'Zyklen';

  @override
  String get chooseTimeDescription =>
      'Wähle eine Zeit und schenke ihr deine volle Aufmerksamkeit.';

  @override
  String get custom => 'Eigene';

  @override
  String get customTime => 'Eigene Zeit';

  @override
  String get minutesInput => 'Minuten';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get set => 'Übernehmen';

  @override
  String get completedTimeEmpty => 'Hier erscheint deine abgeschlossene Zeit.';

  @override
  String get focusDescription =>
      'Pomodoro-Zyklen: Fokuszeit, gefolgt von einer kurzen Pause.';

  @override
  String get sessionPlan => 'Sitzungsplan';

  @override
  String cycleProgress(int current, int total) {
    return 'Zyklus $current von $total';
  }

  @override
  String get sessionComplete => 'Sitzung abgeschlossen';

  @override
  String get focusComplete => 'Fokus abgeschlossen';

  @override
  String get statsDescription =>
      'Zeit, wie sie war. Nicht mehr, nicht weniger.';

  @override
  String get bestDay => 'Bester Tag';

  @override
  String bestDayWithDate(String date) {
    return 'Bester Tag · $date';
  }

  @override
  String get averagePerActiveDay => 'Durchschnitt pro aktivem Tag';

  @override
  String get sessions => 'Sitzungen';

  @override
  String get partialSessions => 'Teilsitzungen';

  @override
  String get noSessionsYet => 'Noch keine Sitzungen.';

  @override
  String get flipFocusUser => 'Stillpoint-Nutzer';

  @override
  String get personalize => 'Personalisieren';

  @override
  String get darkGrey => 'Dunkelgrau';

  @override
  String get softLight => 'Sanftes Licht';

  @override
  String get cleanGrey => 'Klares Grau';

  @override
  String get amberGold => 'Bernsteingold';

  @override
  String get vipThemeCollection => 'Stillpoint VIP';

  @override
  String get upgradeToVip => 'VIP freischalten';

  @override
  String get vipUnlocked => 'VIP freigeschaltet';

  @override
  String get vipDescriptionReal =>
      'Einmalkauf. Schaltet detaillierte Statistik, Fokus-Klänge, Serienschutz, Premium-Designs, zusätzliche Töne und unbegrenzte Labels frei.';

  @override
  String get vipUnlockedDescription =>
      'Jahres-Heatmap und Bericht findest du in der Statistik, Fokus-Klänge unter Einstellungen → Ton, Designs unter Personalisieren → Designs. Der Serienschutz arbeitet automatisch.';

  @override
  String get signInToUpgrade =>
      'Melde dich zuerst in deinem Konto an, um VIP zu kaufen.';

  @override
  String get purchasePending => 'Kauf wird abgeschlossen...';

  @override
  String get localDataOnly => 'Nur lokale Daten';

  @override
  String get privacyIntro =>
      'Diese Erklärung beschreibt, wie Stillpoint in der aktuellen Version mit Daten umgeht.';

  @override
  String get privacyAccountsOptional =>
      'Ein Konto ist optional. Stillpoint funktioniert auch ohne Konto vollständig offline.';

  @override
  String get privacyLocalStorage =>
      'Timer- und Fokussitzungen, Statistik, Design, Sprache und Einstellungen bleiben immer zuerst auf dem Gerät, ob mit oder ohne Konto.';

  @override
  String get privacyDataStoredOnServer =>
      'Wenn du ein Konto erstellst, speichert der Server deine E-Mail-Adresse, ein gehashtes Passwort (nie das Klartext-Passwort), deinen Verlauf der Timer- und Fokussitzungen inklusive der Sitzungs-Labels und – nur wenn du VIP kaufst – dein Kauf-Token, die Produkt-ID und den Freischaltungsstatus.';

  @override
  String get privacyBackendSync =>
      'Bei angemeldetem Konto werden Sitzungen mit unserem Server synchronisiert, damit dein Verlauf auch auf anderen Geräten verfügbar ist. Das passiert nur, nachdem du ausdrücklich ein Konto erstellt oder dich angemeldet hast.';

  @override
  String get privacyAccountDeletion =>
      'Du kannst dein Konto und alle zugehörigen Serverdaten jederzeit unter Konto -> Konto löschen dauerhaft löschen.';

  @override
  String get privacyVipPurchase =>
      'Stillpoint bietet einen einzigen optionalen Einmalkauf (VIP auf Lebenszeit) über Google Play an. Google Play wickelt die Zahlung direkt ab – Stillpoint sieht deine Kartendaten nie. Der Kauf wird vor der Freischaltung von VIP mit den Servern von Google Play geprüft. Es gibt keine Abos.';

  @override
  String get privacyNoAnalytics =>
      'Die App enthält keine Analysen und keine Absturzberichte.';

  @override
  String get privacyLocalDeviceApis =>
      'Ton, Vibration, Bildschirm-anlassen, Benachrichtigungen, das Startbildschirm-Widget und der Bewegungssensor (für den Umdrehen-Modus) nutzen lokale Geräteschnittstellen. Bewegungsdaten werden nur während einer Sitzung im Umdrehen-Modus gelesen (unter Android auch bei ausgeschaltetem Bildschirm, über einen Hintergrunddienst, der immer eine Benachrichtigung zeigt), auf dem Gerät verarbeitet und nie gespeichert oder gesendet.';

  @override
  String get privacyFutureFeatures =>
      'Falls jemals Analysen oder Absturzberichte hinzukommen, wird diese Erklärung vorher aktualisiert.';

  @override
  String get privacyNoSale => 'Die App verkauft keine personenbezogenen Daten.';

  @override
  String get privacyFutureUpdate =>
      'Du kannst die lokalen Daten auf diesem Gerät löschen, indem du die App-Daten löschst oder die App deinstallierst; das ist unabhängig vom Löschen deines Kontos auf dem Server.';

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Min.',
      one: '1 Min.',
      zero: '0 Min.',
    );
    return '$_temp0';
  }

  @override
  String get currentStreak => 'Aktuelle Serie';

  @override
  String get bestStreak => 'Beste Serie';

  @override
  String streakDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
      zero: '0 Tage',
    );
    return '$_temp0';
  }

  @override
  String get dailyFocusTime => 'Tägliche Fokuszeit (30 Tage)';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Std.',
      one: '1 Std.',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String minutesValue(int count) {
    return '$count Min.';
  }

  @override
  String get customTimeInvalid => 'Gib eine Zahl zwischen 1 und 1440 ein.';

  @override
  String get history => 'Verlauf';

  @override
  String get viewAll => 'Alle anzeigen';

  @override
  String get delete => 'Löschen';

  @override
  String get deleteAll => 'Alle löschen';

  @override
  String get deleteSessionConfirmTitle => 'Diese Sitzung löschen?';

  @override
  String get deleteSessionConfirmMessage =>
      'Die Sitzung wird aus deinem lokalen Verlauf entfernt. Das kann nicht rückgängig gemacht werden.';

  @override
  String get deleteAllConfirmTitle => 'Alle Sitzungen löschen?';

  @override
  String get deleteAllConfirmMessage =>
      'Der gesamte lokale Timer- und Fokusverlauf wird entfernt. Das kann nicht rückgängig gemacht werden.';

  @override
  String get sessionDeleted => 'Sitzung gelöscht';

  @override
  String get allSessionsDeleted => 'Alle Sitzungen gelöscht';

  @override
  String get historyEmpty =>
      'Noch keine Sitzungen. Abgeschlossene und gestoppte Sitzungen erscheinen hier.';

  @override
  String get historyFilterEmpty => 'Keine Sitzungen passen zu diesen Filtern.';

  @override
  String get export => 'Exportieren';

  @override
  String get import => 'Importieren';

  @override
  String get exportSuccess => 'Sitzungen exportiert.';

  @override
  String get exportFailed => 'Export fehlgeschlagen.';

  @override
  String get importConfirmTitle => 'Sitzungen importieren?';

  @override
  String get importConfirmMessage =>
      'Die Sitzungen aus der gewählten Datei werden deinem lokalen Verlauf hinzugefügt. Bereits vorhandene Sitzungen (nach ID) werden übersprungen.';

  @override
  String importSuccess(int imported, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported Sitzungen importiert',
      one: '1 Sitzung importiert',
      zero: 'Keine neuen Sitzungen importiert',
    );
    return '$_temp0, $skipped übersprungen.';
  }

  @override
  String get importFailed => 'Import fehlgeschlagen.';

  @override
  String get importCancelled => 'Import abgebrochen.';

  @override
  String get addPreset => 'Vorgabe hinzufügen';

  @override
  String get presetAlreadyExists => 'Diese Vorgabe gibt es schon.';

  @override
  String get presetRemoved => 'Vorgabe entfernt.';

  @override
  String get undo => 'Rückgängig';

  @override
  String get resumeSessionTitle => 'Sitzung fortsetzen?';

  @override
  String get resumeSessionMessage =>
      'Stillpoint hat eine unvollendete Sitzung gefunden, die beim letzten Mal nicht gespeichert wurde.';

  @override
  String get resumeAction => 'Fortsetzen';

  @override
  String get discardAction => 'Verwerfen';

  @override
  String get email => 'E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get signIn => 'Anmelden';

  @override
  String get createAccount => 'Konto erstellen';

  @override
  String get alreadyHaveAccount => 'Schon ein Konto? Anmelden';

  @override
  String get needAccount => 'Noch kein Konto? Jetzt erstellen';

  @override
  String signedInAs(String email) {
    return 'Angemeldet als $email';
  }

  @override
  String get signOut => 'Abmelden';

  @override
  String get accountSyncNote =>
      'Ab jetzt gespeicherte Sitzungen werden mit deinem Konto auf allen Geräten synchronisiert.';

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String get deleteAccountConfirmTitle => 'Konto löschen?';

  @override
  String get deleteAccountConfirmMessage =>
      'Dein Konto und alle auf dem Server gespeicherten Sitzungen werden dauerhaft gelöscht. Der lokale Verlauf auf diesem Gerät bleibt erhalten, außer du löschst ihn auch im Verlauf. Gib zur Bestätigung dein Passwort ein.';

  @override
  String get accountDeleted => 'Konto gelöscht.';

  @override
  String get notifTimerRunningTitle => 'Timer läuft';

  @override
  String get notifFocusRunningTitle => 'Fokus läuft';

  @override
  String get notifBreakRunningTitle => 'Pause läuft';

  @override
  String get notifRunningBody => 'Tippen, um zu Stillpoint zurückzukehren';

  @override
  String notifBreakStartedTitle(int cycle, int total) {
    return 'Fokusblock $cycle von $total geschafft';
  }

  @override
  String get notifBreakStartedBody =>
      'Zeit für eine Pause: aufstehen, strecken, durchatmen.';

  @override
  String notifFocusStartedTitle(int cycle, int total) {
    return 'Pause vorbei: Fokusblock $cycle von $total';
  }

  @override
  String get notifFocusStartedBody =>
      'Leg das Handy mit dem Display nach unten und mach weiter.';

  @override
  String get notifFinishedTitle => 'Sitzung abgeschlossen';

  @override
  String get notifFinishedBody =>
      'Gut gemacht! Deine Fokuszeit ist gespeichert.';

  @override
  String get reminderTitle => 'Zeit für Fokus';

  @override
  String get reminderBody =>
      'Eine kurze Fokussitzung heute hält die Gewohnheit am Leben.';

  @override
  String reminderGoalBody(int minutes) {
    return 'Heutiges Ziel: $minutes Min. Fokus.';
  }

  @override
  String reminderStreakBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Halte deine Serie von $days Tagen!',
      one: 'Halte deine Serie von 1 Tag!',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSetting => 'Sitzungsbenachrichtigungen';

  @override
  String get notificationsSettingSubtitle =>
      'Countdown und Hinweise, wenn die App im Hintergrund ist';

  @override
  String get exactAlarmsSetting => 'Exakte Hinweise';

  @override
  String get exactAlarmsOn => 'Hinweise kommen pünktlich';

  @override
  String get exactAlarmsOff =>
      'Erlauben, damit der Energiesparmodus Hinweise nicht verzögert';

  @override
  String get exactAlarmDialogTitle => 'Hinweise auf die Sekunde';

  @override
  String get exactAlarmDialogBody =>
      'Um Akku zu sparen, kann Android den Hinweis zum Sitzungsende um einige Minuten verzögern. Erlaube „Wecker und Erinnerungen“ für Stillpoint, damit er pünktlich klingelt.';

  @override
  String get allowAction => 'Erlauben';

  @override
  String get notNowAction => 'Nicht jetzt';

  @override
  String get flipModeSetting => 'Umdrehen zum Fokussieren';

  @override
  String get flipModeSettingSubtitle =>
      'Startet, wenn das Handy mit dem Display nach unten liegt, und pausiert beim Hochnehmen';

  @override
  String get dailyGoalSetting => 'Tagesziel';

  @override
  String get dailyGoalOff => 'Aus';

  @override
  String get remindersSetting => 'Tägliche Erinnerung';

  @override
  String get reminderTimeSetting => 'Uhrzeit der Erinnerung';

  @override
  String get flipToStartTitle => 'Dreh dein Handy um';

  @override
  String get flipToStartBody =>
      'Der Timer startet, sobald das Display zum Tisch zeigt.';

  @override
  String get startWithoutFlip => 'Ohne Umdrehen starten';

  @override
  String get phonePickedUpTitle => 'Handy hochgenommen';

  @override
  String get phonePickedUpBody =>
      'Der Fokus ist pausiert. Leg das Handy wieder um, um weiterzumachen.';

  @override
  String interruptionsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Unterbrechungen',
      one: '1 Unterbrechung',
      zero: 'Keine Unterbrechungen',
    );
    return '$_temp0';
  }

  @override
  String goalProgress(int done, int goal) {
    return '$done von $goal Min.';
  }

  @override
  String get goalReached => 'Ziel erreicht!';

  @override
  String goalRemaining(int minutes) {
    return 'Noch $minutes Min.';
  }

  @override
  String focusedTodayValue(int minutes) {
    return 'Heute $minutes Min. Fokus';
  }

  @override
  String get setDailyGoal => 'Tagesziel festlegen';

  @override
  String get tagLabel => 'Label';

  @override
  String get tagNone => 'Kein Label';

  @override
  String get tagWork => 'Arbeit';

  @override
  String get tagStudy => 'Lernen';

  @override
  String get tagReading => 'Lesen';

  @override
  String get addTag => 'Neues Label';

  @override
  String get tagNameHint => 'Name des Labels';

  @override
  String get tagDuplicate => 'Dieses Label gibt es schon';

  @override
  String get tagInvalid => 'Gib 1 bis 24 Zeichen ein';

  @override
  String tagLimitReached(int limit) {
    return 'Die kostenlose Version erlaubt bis zu $limit Labels. VIP hebt die Grenze auf.';
  }

  @override
  String removeTagTitle(String name) {
    return 'Label „$name“ entfernen?';
  }

  @override
  String get removeTagMessage => 'Frühere Sitzungen behalten ihr Label.';

  @override
  String get removeAction => 'Entfernen';

  @override
  String get byTagTitle => 'Nach Label';

  @override
  String get achievementsTitle => 'Erfolge';

  @override
  String achievementUnlocked(String name) {
    return 'Erfolg freigeschaltet: $name';
  }

  @override
  String achievementsProgress(int unlocked, int total) {
    return '$unlocked von $total';
  }

  @override
  String get achFirstFocus => 'Erster Fokus';

  @override
  String get achFirstFocusDesc => 'Schließe deine erste Sitzung ab';

  @override
  String get achSessions10 => 'Warmlaufen';

  @override
  String get achSessions10Desc => 'Schließe 10 Sitzungen ab';

  @override
  String get achSessions50 => 'Beständigkeit';

  @override
  String get achSessions50Desc => 'Schließe 50 Sitzungen ab';

  @override
  String get achSessions100 => 'Zenturio';

  @override
  String get achSessions100Desc => 'Schließe 100 Sitzungen ab';

  @override
  String get achHours1 => 'Erste Stunde';

  @override
  String get achHours1Desc => 'Sammle insgesamt 1 Stunde Fokus';

  @override
  String get achHours10 => 'Zehn Stunden';

  @override
  String get achHours10Desc => 'Sammle insgesamt 10 Stunden Fokus';

  @override
  String get achHours50 => 'Tiefentaucher';

  @override
  String get achHours50Desc => 'Sammle insgesamt 50 Stunden Fokus';

  @override
  String get achHours100 => 'Fokus-Meister';

  @override
  String get achHours100Desc => 'Sammle insgesamt 100 Stunden Fokus';

  @override
  String get achStreak3 => 'Im Fluss';

  @override
  String get achStreak3Desc => 'Fokussiere 3 Tage in Folge';

  @override
  String get achStreak7 => 'Starke Woche';

  @override
  String get achStreak7Desc => 'Fokussiere 7 Tage in Folge';

  @override
  String get achStreak30 => 'Unaufhaltsam';

  @override
  String get achStreak30Desc => 'Fokussiere 30 Tage in Folge';

  @override
  String get achDeepWork => 'Deep Work';

  @override
  String get achDeepWorkDesc =>
      'Schließe eine einzelne Sitzung ab 60 Minuten ab';

  @override
  String get achEarlyBird => 'Frühaufsteher';

  @override
  String get achEarlyBirdDesc => 'Schließe eine Sitzung vor 9 Uhr ab';

  @override
  String get achNightOwl => 'Nachteule';

  @override
  String get achNightOwlDesc => 'Schließe eine Sitzung nach 22 Uhr ab';

  @override
  String get achGoalWeek => 'Zielstrebig';

  @override
  String get achGoalWeekDesc => 'Erreiche dein Tagesziel an 7 Tagen';

  @override
  String get shareWeek => 'Meine Woche teilen';

  @override
  String get shareAction => 'Teilen';

  @override
  String get shareCardTitle => 'Meine Fokuswoche';

  @override
  String get shareCardFooter => 'Stillpoint · Pomodoro- und Fokus-Timer';

  @override
  String shareText(String hours) {
    return 'Meine Fokuswoche in Stillpoint: $hours. Probier es aus:';
  }

  @override
  String get shareFailed => 'Teilen ist gerade nicht möglich';

  @override
  String get forestNight => 'Waldnacht';

  @override
  String get oceanDeep => 'Tiefsee';

  @override
  String get soundSingingBowl => 'Klangschale';

  @override
  String get soundWoodBlock => 'Holzblock';

  @override
  String get vipOnly => 'Mit VIP verfügbar';

  @override
  String get vipBenefitThemes => '3 Premium-Designs';

  @override
  String get vipBenefitSounds => '2 zusätzliche Abschlusstöne';

  @override
  String get vipBenefitTags => 'Unbegrenzte Sitzungs-Labels';

  @override
  String widgetStart(int minutes) {
    return '$minutes Min. starten';
  }

  @override
  String get restorePurchases => 'Käufe wiederherstellen';

  @override
  String get vipPendingPayment =>
      'Zahlung ausstehend. VIP wird freigeschaltet, sobald Google sie bestätigt.';

  @override
  String get vipNotFound => 'Kein VIP-Kauf in diesem Google-Konto gefunden.';

  @override
  String upgradeToVipPrice(String price) {
    return 'VIP freischalten · $price';
  }

  @override
  String get storeUnavailable =>
      'Google Play ist auf diesem Gerät nicht verfügbar.';

  @override
  String get vipUnavailable => 'VIP ist noch nicht käuflich.';

  @override
  String get vipOneTime => 'Einmalkauf. Kein Abo.';

  @override
  String get purchaseFailed => 'Der Kauf ist fehlgeschlagen.';

  @override
  String get modeCountdown => 'Timer';

  @override
  String get modeStopwatch => 'Stoppuhr';

  @override
  String get modePomodoro => 'Pomodoro';

  @override
  String get modeInterval => 'Intervalle';

  @override
  String get modeMulti => 'Multi-Timer';

  @override
  String get modeScenario => 'Ablauf';

  @override
  String get stageTimer => 'Timer';

  @override
  String get stagePrepare => 'Vorbereiten';

  @override
  String get stageWork => 'Arbeit';

  @override
  String get stageRest => 'Pause';

  @override
  String get stageLongRest => 'Lange Pause';

  @override
  String get stageCooldown => 'Cool-down';

  @override
  String get stageWarmUp => 'Aufwärmen';

  @override
  String get stageLearn => 'Lernen';

  @override
  String get stageReview => 'Wiederholen';

  @override
  String get stageSet => 'Satz';

  @override
  String get stageInhale => 'Einatmen';

  @override
  String get stageHold => 'Halten';

  @override
  String get stageExhale => 'Ausatmen';

  @override
  String get stageSettle => 'Ankommen';

  @override
  String get stageMeditate => 'Meditieren';

  @override
  String get stageReturn => 'Zurückkommen';

  @override
  String get stageStretch => 'Dehnen';

  @override
  String get stagePlanDay => 'Tag planen';

  @override
  String get stageRead => 'Lesen';

  @override
  String get stageRound => 'Runde';

  @override
  String get categoryWork => 'Arbeit';

  @override
  String get categoryStudy => 'Lernen';

  @override
  String get categorySport => 'Sport';

  @override
  String get categoryCooking => 'Kochen';

  @override
  String get categoryRest => 'Erholung';

  @override
  String get categorySleep => 'Schlaf';

  @override
  String get categoryMeditation => 'Meditation';

  @override
  String get categoryGames => 'Spiele';

  @override
  String get categoryHome => 'Zuhause';

  @override
  String get categoryOther => 'Sonstiges';

  @override
  String get statusReady => 'Bereit';

  @override
  String get statusRunning => 'Läuft';

  @override
  String get statusPaused => 'Pausiert';

  @override
  String get statusWaiting => 'Wartet auf dich';

  @override
  String get statusFinished => 'Beendet';

  @override
  String get reasonCompleted => 'Abgeschlossen';

  @override
  String get reasonStopped => 'Vorzeitig gestoppt';

  @override
  String get tplPomodoro => 'Klassisches Pomodoro';

  @override
  String get tplPomodoroDesc =>
      '4 × 25 Min. Arbeit mit 5 Min. Pausen, dann 15 Min. Pause';

  @override
  String get tplDeepWork => 'Deep Work';

  @override
  String get tplDeepWorkDesc => '3 × 50 Min. Fokus mit 10 Min. Pausen';

  @override
  String get tplStudy => 'Lerneinheit';

  @override
  String get tplStudyDesc => '3 × 45 Min. Lernblöcke und 15 Min. Wiederholung';

  @override
  String get tplHiit => 'HIIT';

  @override
  String get tplHiitDesc =>
      'Aufwärmen, 10 Runden 40 s Arbeit / 20 s Pause, Cool-down';

  @override
  String get tplTabata => 'Tabata';

  @override
  String get tplTabataDesc => '8 Runden 20 s Vollgas / 10 s Pause';

  @override
  String get tplStrength => 'Kraftsätze';

  @override
  String get tplStrengthDesc =>
      '5 Sätze mit 90 s Pause; wartet nach jedem Satz auf dich';

  @override
  String get tplEggs => 'Gekochte Eier';

  @override
  String get tplEggsDesc => 'Wachsweich; Erinnerung eine Minute vorher';

  @override
  String get tplTea => 'Tee';

  @override
  String get tplPasta => 'Pasta';

  @override
  String get tplBreathing => 'Box-Atmung';

  @override
  String get tplBreathingDesc =>
      'Einatmen, halten, ausatmen, halten – je 4 s, 8 Runden';

  @override
  String get tplMeditation => 'Meditation';

  @override
  String get tplMeditationDesc => '10 Minuten mit sanftem Anfang und Ende';

  @override
  String get tplNap => 'Powernap';

  @override
  String get tplNapDesc => '20 Minuten, damit du erholt aufwachst';

  @override
  String get tplSleep => 'Runterkommen';

  @override
  String get tplSleepDesc => '30 Minuten zum Entspannen vor dem Schlafen';

  @override
  String get tplMorning => 'Morgenroutine';

  @override
  String get tplMorningDesc => 'Dehnen, Tag planen, lesen';

  @override
  String get tplGameRounds => 'Spielrunden';

  @override
  String get tplGameRoundsDesc =>
      '3 Runden à 3 Min.; wartet zwischen den Runden';

  @override
  String get tplCleaning => 'Schnell aufräumen';

  @override
  String get tplCleaningDesc => '15 Minuten konzentriert aufräumen';

  @override
  String timeRemaining(String time) {
    return 'Noch $time';
  }

  @override
  String elapsedTime(String time) {
    return '$time vergangen';
  }

  @override
  String get resetAction => 'Zurücksetzen';

  @override
  String get resetTimerTitle => 'Timer zurücksetzen?';

  @override
  String get resetTimerMessage =>
      'Er beginnt von vorn. Die bisherige Zeit wird im Verlauf gespeichert.';

  @override
  String get finishAction => 'Beenden';

  @override
  String get finishTimerTitle => 'Jetzt beenden?';

  @override
  String get finishTimerMessage =>
      'Der Timer stoppt und wird im Verlauf als vorzeitig gestoppt gespeichert.';

  @override
  String get nextAction => 'Weiter';

  @override
  String get repeatAction => 'Wiederholen';

  @override
  String get lapAction => 'Runde';

  @override
  String get minusMinute => '−1 Min.';

  @override
  String get plusMinute => '+1 Min.';

  @override
  String get plusFiveMinutes => '+5 Min.';

  @override
  String get skipStage => 'Überspringen';

  @override
  String get fullscreen => 'Vollbild';

  @override
  String get exitFullscreen => 'Vollbild verlassen';

  @override
  String get holdToReset => 'Zum Zurücksetzen gedrückt halten';

  @override
  String pomodoroSessionOf(int current, int total) {
    return 'Einheit $current von $total';
  }

  @override
  String pomodoroDone(int count) {
    return '$count Einheiten geschafft';
  }

  @override
  String roundOf(int current, int total) {
    return 'Runde $current von $total';
  }

  @override
  String cycleOf(int current, int total) {
    return 'Zyklus $current von $total';
  }

  @override
  String cycleNumber(int current) {
    return 'Zyklus $current';
  }

  @override
  String nextStage(String name, String duration) {
    return 'Als Nächstes: $name, $duration';
  }

  @override
  String get overallProgress => 'Gesamtfortschritt';

  @override
  String totalLeft(String time) {
    return 'Insgesamt noch $time';
  }

  @override
  String lapNumber(int number) {
    return 'Runde $number';
  }

  @override
  String lapsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Runden',
      one: '1 Runde',
    );
    return '$_temp0';
  }

  @override
  String get lapTime => 'Runde';

  @override
  String get lapTotal => 'Gesamt';

  @override
  String get lapDiff => 'Differenz';

  @override
  String get lapBest => 'Beste';

  @override
  String get lapWorst => 'Langsamste';

  @override
  String get lapAverage => 'Durchschnitt';

  @override
  String get noLapsYet => 'Tippe auf Runde, um Zwischenzeiten zu speichern.';

  @override
  String get sortByNumber => 'Nach Nummer sortieren';

  @override
  String get sortByLapTime => 'Nach Rundenzeit sortieren';

  @override
  String get copyAction => 'Kopieren';

  @override
  String get copied => 'Kopiert';

  @override
  String get renameAction => 'Umbenennen';

  @override
  String get timerNameHint => 'Name (optional)';

  @override
  String get save => 'Speichern';

  @override
  String get ok => 'OK';

  @override
  String get timerGone => 'Dieser Timer läuft nicht mehr.';

  @override
  String get tooManyTimers => 'Zu viele Timer. Entferne zuerst beendete.';

  @override
  String durationSeconds(int count) {
    return '$count s';
  }

  @override
  String get unitHours => 'Std.';

  @override
  String get unitMinutes => 'Min.';

  @override
  String get unitSeconds => 'Sek.';

  @override
  String get increase => 'Erhöhen';

  @override
  String get decrease => 'Verringern';

  @override
  String get tapToType => 'Tippen, um eine Dauer einzugeben';

  @override
  String get enterDuration => 'Dauer eingeben';

  @override
  String get typeDigits => 'Ziffern eingeben';

  @override
  String get keypadHint => 'Ziffern füllen sich von rechts: 1 5 3 0 = 15:30';

  @override
  String get clearAction => 'Löschen';

  @override
  String get deleteDigit => 'Ziffer löschen';

  @override
  String timerDoneTitle(String name) {
    return '$name ist fertig';
  }

  @override
  String get timerDoneBody =>
      'Öffne die App, um zu wiederholen, zu verlängern oder zu schließen.';

  @override
  String stageEndedTitle(String name) {
    return '$name: Abschnitt vorbei';
  }

  @override
  String get stageWaitingBody =>
      'Tippe in der App auf Weiter, um fortzufahren.';

  @override
  String get nextStageStarted => 'Nächster Abschnitt gestartet';

  @override
  String get packMinimal => 'Minimal';

  @override
  String get packDigital => 'Digital';

  @override
  String get packSoft => 'Sanft';

  @override
  String get packSport => 'Sport';

  @override
  String get eventStart => 'Start';

  @override
  String get eventWarning => 'Warnung vor dem Ende';

  @override
  String get eventLastSeconds => 'Letzte 3 Sekunden';

  @override
  String get eventFinish => 'Ende';

  @override
  String get eventWorkStart => 'Arbeit beginnt';

  @override
  String get eventRestStart => 'Pause beginnt';

  @override
  String get ringThin => 'Dünn';

  @override
  String get ringThick => 'Dick';

  @override
  String get ringDouble => 'Doppelt';

  @override
  String get ringMinimal => 'Minimal';

  @override
  String get ringGlow => 'Leuchten';

  @override
  String get timersTab => 'Timer';

  @override
  String get activeSessionsAction => 'Aktive Timer';

  @override
  String get libraryAction => 'Bibliothek';

  @override
  String get historyStatsAction => 'Timer-Verlauf & Statistik';

  @override
  String get timerSettingsAction => 'Timer-Einstellungen';

  @override
  String get importExportAction => 'Import / Export';

  @override
  String get newTimerAction => 'Neuer Timer';

  @override
  String get quickPresetsTitle => 'Schnellauswahl';

  @override
  String get editPresetsAction => 'Bearbeiten';

  @override
  String get addPresetAction => 'Vorgabe hinzufügen';

  @override
  String get presetLabelHint => 'Bezeichnung (optional)';

  @override
  String get presetLimitReached => 'Du kannst bis zu 30 Vorgaben speichern.';

  @override
  String get suggestedTitle => 'Für dich';

  @override
  String suggestionReason(int count) {
    return '$count-mal gestartet';
  }

  @override
  String get suggestionsExplain =>
      'Vorschläge entstehen nur aus Timern, die du hier startest, und bleiben auf diesem Gerät.';

  @override
  String get nameLabel => 'Name';

  @override
  String get categoryLabel => 'Kategorie';

  @override
  String get repeatLabel => 'Wiederholen';

  @override
  String get repeatOnce => 'Einmal';

  @override
  String repeatTimes(int count) {
    return '$count-mal';
  }

  @override
  String get repeatForever => 'Bis zum Stopp';

  @override
  String get warningsLabel => 'Vor dem Ende warnen';

  @override
  String get customWarning => 'Eigene…';

  @override
  String get setDurationFirst => 'Lege zuerst eine Dauer fest.';

  @override
  String get pomodoroWorkLabel => 'Arbeit';

  @override
  String get pomodoroShortLabel => 'Kurze Pause';

  @override
  String get pomodoroLongLabel => 'Lange Pause';

  @override
  String get pomodoroBeforeLongLabel => 'Einheiten bis zur langen Pause';

  @override
  String get pomodoroCyclesLabel => 'Zyklen';

  @override
  String get autoStartNextLabel => 'Nächsten Abschnitt automatisch starten';

  @override
  String get projectLabel => 'Projekt';

  @override
  String get taskLabel => 'Aktuelle Aufgabe';

  @override
  String todayWork(String duration) {
    return 'Heute: $duration Arbeit';
  }

  @override
  String get skipBreakAction => 'Pause überspringen';

  @override
  String get endCycleAction => 'Zyklus beenden';

  @override
  String get workoutsTitle => 'Workouts';

  @override
  String get newWorkoutAction => 'Neues Workout';

  @override
  String stagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Abschnitte',
      one: '1 Abschnitt',
    );
    return '$_temp0';
  }

  @override
  String get foreverLabel => 'wiederholt bis zum Stopp';

  @override
  String get multiEmpty =>
      'Noch keine Timer. Füge mehrere hinzu, um sie parallel laufen zu lassen – jeder ist unabhängig.';

  @override
  String get addTimerAction => 'Timer hinzufügen';

  @override
  String get searchTimersHint => 'Timer suchen';

  @override
  String get pauseAllAction => 'Alle pausieren';

  @override
  String get colorLabel => 'Farbe';

  @override
  String get showAllTimers => 'Zurück zur Einrichtung';

  @override
  String get currentTimerTitle => 'Aktueller Timer';

  @override
  String otherRunningCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Timer laufen',
      one: '1 weiterer Timer läuft',
    );
    return '$_temp0';
  }

  @override
  String get activeSessionsTitle => 'Aktive Timer';

  @override
  String get noActiveTimers => 'Gerade läuft nichts.';

  @override
  String nextToFinish(String name, String time) {
    return 'Als Nächstes fertig: $name in $time';
  }

  @override
  String activeSummary(int running, int paused) {
    return '$running laufen · $paused pausiert';
  }

  @override
  String get sortByEndTime => 'Nach Endzeit sortieren';

  @override
  String get groupByCategory => 'Nach Kategorie gruppieren';

  @override
  String get clearFinishedAction => 'Beendete entfernen';

  @override
  String get libraryTitle => 'Bibliothek';

  @override
  String get templatesTitle => 'Vorlagen';

  @override
  String get myProgramsTitle => 'Meine Programme';

  @override
  String get favoritesTitle => 'Favoriten';

  @override
  String get allFilter => 'Alle';

  @override
  String get searchProgramsHint => 'Nach Namen suchen';

  @override
  String get newProgramAction => 'Neues Programm';

  @override
  String get editAction => 'Bearbeiten';

  @override
  String get duplicateAction => 'Duplizieren';

  @override
  String deleteProgramTitle(String name) {
    return '„$name“ löschen?';
  }

  @override
  String get deleteProgramMessage =>
      'Bereits laufende Timer daraus laufen weiter.';

  @override
  String get addFavoriteAction => 'Zu Favoriten';

  @override
  String get removeFavoriteAction => 'Aus Favoriten entfernen';

  @override
  String copyName(String name) {
    return '$name (Kopie)';
  }

  @override
  String get emptyLibrary =>
      'Nichts gefunden. Versuche eine andere Suche oder Kategorie.';

  @override
  String get saveAsProgramAction => 'Als Programm speichern';

  @override
  String get programSaved => 'In der Bibliothek gespeichert';

  @override
  String get moveAction => 'Kategorie ändern';

  @override
  String get editorNewTitle => 'Neues Programm';

  @override
  String get editorEditTitle => 'Programm bearbeiten';

  @override
  String get descriptionLabel => 'Beschreibung';

  @override
  String get iconLabel => 'Symbol';

  @override
  String get typeLabel => 'Typ';

  @override
  String get addBlockAction => 'Block hinzufügen';

  @override
  String get addStageAction => 'Abschnitt hinzufügen';

  @override
  String blockTitle(int number) {
    return 'Block $number';
  }

  @override
  String get blockRepeatLabel => 'Block wiederholen';

  @override
  String get stageNameHint => 'Name des Abschnitts (optional)';

  @override
  String get programRepeatLabel => 'Ganzes Programm wiederholen';

  @override
  String get autoAdvanceLabel => 'Automatisch fortfahren';

  @override
  String get autoAdvanceHint =>
      'Wenn aus, wartet es am Ende jedes Abschnitts auf dich.';

  @override
  String get previewTitle => 'Vorschau';

  @override
  String totalDurationLabel(String duration) {
    return 'Gesamt: $duration';
  }

  @override
  String get nameRequired => 'Gib einen Namen ein.';

  @override
  String get discardChangesTitle => 'Änderungen verwerfen?';

  @override
  String get removeStageAction => 'Abschnitt entfernen';

  @override
  String get removeBlockAction => 'Block entfernen';

  @override
  String get moveUpAction => 'Nach oben';

  @override
  String get moveDownAction => 'Nach unten';

  @override
  String get startNowAction => 'Jetzt starten';

  @override
  String get editorIntro =>
      'Ein Programm ist eine Liste von Abschnitten. Fasse Abschnitte zu einem Block zusammen, um sie zu wiederholen, z. B. 40 s Arbeit + 20 s Pause × 10.';

  @override
  String timerFinishedTitle(String name) {
    return '$name beendet';
  }

  @override
  String get howDidItGo => 'Wie lief es? (optional, nur für dich)';

  @override
  String get noteHint => 'Notiz hinzufügen';

  @override
  String get closeAction => 'Schließen';

  @override
  String rateValue(int rating) {
    return '$rating von 5';
  }

  @override
  String get activityTitle => 'Timer-Verlauf';

  @override
  String get overviewTab => 'Übersicht';

  @override
  String get historyTab => 'Verlauf';

  @override
  String get totalTimeLabel => 'Gesamtzeit';

  @override
  String get completedLabel => 'Abgeschlossen';

  @override
  String get stoppedLabel => 'Vorzeitig gestoppt';

  @override
  String get averageLabel => 'Durchschnitt';

  @override
  String get longestLabel => 'Längste';

  @override
  String get byModeTitle => 'Nach Modus';

  @override
  String get byCategoryTitle => 'Nach Kategorie';

  @override
  String get dailyTitle => '14 Tage';

  @override
  String get weeklyTitle => '8 Wochen';

  @override
  String get monthlyTitle => '6 Monate';

  @override
  String get periodCompareTitle => 'Diese Woche vs. letzte Woche';

  @override
  String get topProgramsTitle => 'Am häufigsten';

  @override
  String get noActivityYet =>
      'Noch leer. Beendete und gestoppte Timer erscheinen hier.';

  @override
  String get completedFilter => 'Abgeschlossen';

  @override
  String get stoppedFilter => 'Gestoppt';

  @override
  String get newestSort => 'Neueste';

  @override
  String get longestSort => 'Längste';

  @override
  String get searchHistoryHint => 'Verlauf durchsuchen';

  @override
  String get deleteEntryTitle => 'Eintrag löschen?';

  @override
  String get clearActivityTitle => 'Gesamten Timer-Verlauf löschen?';

  @override
  String get clearActivityMessage =>
      'Alle Einträge im Timer-Verlauf werden von diesem Gerät gelöscht. Fokus-Sitzungen bleiben erhalten.';

  @override
  String get plannedLabel => 'Geplant';

  @override
  String get actualLabel => 'Tatsächlich';

  @override
  String get startedLabel => 'Begonnen';

  @override
  String get endedLabel => 'Beendet';

  @override
  String get resultLabel => 'Ergebnis';

  @override
  String get stagesLabel => 'Abschnitte';

  @override
  String get workTimeLabel => 'Arbeitszeit';

  @override
  String get exportCsvAction => 'CSV exportieren';

  @override
  String get ratingLabel => 'Deine Bewertung';

  @override
  String get noteLabel => 'Notiz';

  @override
  String changeUp(int percent) {
    return '+$percent % zur Vorwoche';
  }

  @override
  String changeDown(int percent) {
    return '−$percent % zur Vorwoche';
  }

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sitzungen',
      one: '1 Sitzung',
    );
    return '$_temp0';
  }

  @override
  String skippedEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge waren unlesbar und wurden übersprungen.',
      one: '1 Eintrag war unlesbar und wurde übersprungen.',
    );
    return '$_temp0';
  }

  @override
  String get soundsSection => 'Töne';

  @override
  String get soundPackLabel => 'Tonset';

  @override
  String get volumeLabel => 'Lautstärke';

  @override
  String get previewAction => 'Anhören';

  @override
  String get vibrationSection => 'Vibration';

  @override
  String get appearanceSection => 'Darstellung';

  @override
  String get ringStyleLabel => 'Fortschrittsbalken';

  @override
  String get ringThicknessLabel => 'Balkenstärke';

  @override
  String get digitSizeLabel => 'Ziffergröße';

  @override
  String get showHundredthsLabel => 'Hundertstel auf der Stoppuhr';

  @override
  String get reduceMotionLabel => 'Bewegung reduzieren';

  @override
  String get suggestionsSection => 'Vorschläge';

  @override
  String get smartSuggestionsLabel => 'Häufig genutzte Timer vorschlagen';

  @override
  String get clearSuggestionsAction => 'Vorschlagsverlauf löschen';

  @override
  String get dataSection => 'Daten';

  @override
  String get resetToolkitSettings => 'Timer-Einstellungen zurücksetzen';

  @override
  String get resetToolkitMessage =>
      'Töne, Vorgaben und Darstellung werden auf Standard gesetzt. Verlauf und Programme bleiben.';

  @override
  String get deleteActivityAction => 'Timer-Verlauf löschen';

  @override
  String get soundSystemNote =>
      'Töne folgen der Lautstärke des Telefons und dem Lautlos-/Nicht-stören-Modus.';

  @override
  String get vipPackNote => 'Die Sets Sanft und Sport gehören zu VIP.';

  @override
  String get exportWhatTitle => 'Was exportieren';

  @override
  String get exportEverything => 'Alles';

  @override
  String get exportSettingsOnly => 'Einstellungen';

  @override
  String get exportPresetsOnly => 'Schnellauswahl';

  @override
  String get exportProgramsOnly => 'Programme';

  @override
  String get exportHistoryOnly => 'Verlauf';

  @override
  String get exportPeriodLabel => 'Zeitraum des Verlaufs';

  @override
  String get periodAll => 'Gesamter Zeitraum';

  @override
  String get periodLast30 => 'Letzte 30 Tage';

  @override
  String get periodLast7 => 'Letzte 7 Tage';

  @override
  String get exportSaved => 'Gespeichert.';

  @override
  String get importPreviewTitle => 'Diese Datei importieren?';

  @override
  String importPreviewPrograms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Programme',
      one: '1 Programm',
    );
    return '$_temp0';
  }

  @override
  String importPreviewRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Verlaufseinträge',
      one: '1 Verlaufseintrag',
    );
    return '$_temp0';
  }

  @override
  String get importPreviewSettings =>
      'Timer-Einstellungen und Vorgaben (ersetzen die aktuellen)';

  @override
  String importPreviewInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente sind ungültig und werden übersprungen',
      one: '1 Element ist ungültig und wird übersprungen',
    );
    return '$_temp0';
  }

  @override
  String importDone(int added, int skipped) {
    return 'Importiert: $added, übersprungen: $skipped.';
  }

  @override
  String get importInvalidFile =>
      'Diese Datei ist kein Stillpoint-Timer-Export oder beschädigt.';

  @override
  String get importAction => 'Importieren';

  @override
  String get nothingToImport =>
      'In dieser Datei gibt es nichts zu importieren.';

  @override
  String get themeMidnight => 'Mitternacht';

  @override
  String get themeAmoled => 'AMOLED-Schwarz';

  @override
  String get themeViolet => 'Violett';

  @override
  String get themeMono => 'Monochrom';

  @override
  String get themeMint => 'Minze';

  @override
  String get moreOptions => 'Weitere Optionen';

  @override
  String get restoreDefaultsAction => 'Standard wiederherstellen';

  @override
  String get themeSystem => 'Wie im System';

  @override
  String get themeSystemHint =>
      'Signal-Palette, hell oder dunkel wie dein Gerät';

  @override
  String endsAt(String time) {
    return 'Endet um $time';
  }

  @override
  String get moreActions => 'Mehr';

  @override
  String get stopAction => 'Stopp';

  @override
  String get settingsSectionTimer => 'Timer';

  @override
  String get settingsSectionSound => 'Ton & Vibration';

  @override
  String get settingsSectionNotifications => 'Benachrichtigungen';

  @override
  String get settingsSectionAppearance => 'Darstellung';

  @override
  String get settingsSectionAbout => 'Über die App';

  @override
  String get timerSettingsHint =>
      'Fortschrittsbalken, Ziffern, Sounds pro Ereignis, Daten';

  @override
  String get tapToShowControls => 'Tippen, um Steuerung zu zeigen';

  @override
  String get soundBloom => 'Blüte';

  @override
  String get packSignal => 'Signal';

  @override
  String get finishSoundLabel => 'Endsignal';

  @override
  String get stageSoundsLabel => 'Phasen-Sounds';

  @override
  String get stageSoundsHint => 'Start, nächste Phase, letzte Sekunden';

  @override
  String get perEventSoundsLabel => 'Sounds pro Ereignis';

  @override
  String get strictModeSetting => 'Strenger Modus';

  @override
  String strictModeSettingSubtitle(int seconds) {
    return 'Hältst du das Handy länger als $seconds s in der Hand, scheitert die Sitzung und ihre Zeit zählt nicht';
  }

  @override
  String strictGraceTitle(int seconds) {
    return 'Leg es zurück: $seconds s';
  }

  @override
  String get strictGraceBody =>
      'Leg das Handy wieder mit dem Display nach unten, sonst scheitert die Sitzung und die Fokuszeit geht verloren.';

  @override
  String get strictGiveUp => 'Aufgeben';

  @override
  String get strictFailedTitle => 'Sitzung gescheitert';

  @override
  String get strictFailedBody =>
      'Das Handy war zu lange in deiner Hand. Diese Zeit zählt nicht für Statistik und Serie.';

  @override
  String get reasonFailed => 'Gescheitert (strenger Modus)';

  @override
  String get ambientSoundLabel => 'Fokus-Klang';

  @override
  String get ambientSoundHint =>
      'Läuft während des Fokus, pausiert in Pausen. Mischt sich mit deiner Musik.';

  @override
  String get ambientOff => 'Aus';

  @override
  String get ambientRain => 'Regen';

  @override
  String get ambientWaves => 'Wellen';

  @override
  String get ambientFireplace => 'Kaminfeuer';

  @override
  String get ambientBrownNoise => 'Braunes Rauschen';

  @override
  String get ambientPinkNoise => 'Rosa Rauschen';

  @override
  String get yearHeatmapTitle => 'Dein Jahr';

  @override
  String get yearHeatmapHint =>
      'Jedes Feld ist ein Tag; je kräftiger, desto mehr Fokus. Violette Tage hat der Serienschutz gerettet.';

  @override
  String get yearHeatmapLocked =>
      'VIP: ein Jahr Fokus auf einen Blick, Monatsbericht und Serienschutz.';

  @override
  String get exportReport => 'Monatsbericht (CSV)';

  @override
  String get reportFailed => 'Bericht konnte nicht erstellt werden.';

  @override
  String get streakProtected =>
      'Der Serienschutz hat einen verpassten Tag gerettet';

  @override
  String get vipBenefitStats => 'Jahres-Heatmap und Monatsbericht';

  @override
  String get vipBenefitAmbient =>
      'Fokus-Klänge: Regen, Wellen, Kamin, Rauschen';

  @override
  String get vipBenefitFreeze =>
      'Serienschutz: ein verpasster Tag pro Woche wird verziehen';

  @override
  String flipStartingIn(int seconds) {
    return 'Start in $seconds…';
  }

  @override
  String pickupsCount(int count) {
    return 'Aufgenommen: $count';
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
      other: 'Handy $countString-mal aufgenommen',
      one: 'Handy einmal aufgenommen',
      zero: 'Handy nie aufgenommen',
    );
    return '$_temp0';
  }

  @override
  String get strictModeBadge => 'Strenger Modus';

  @override
  String get restartSession => 'Neu starten';

  @override
  String get flipIntroTitle1 => 'Leg das Handy mit dem Display nach unten';

  @override
  String get flipIntroBody1 =>
      'Der Timer läuft nur, solange der Bildschirm zum Tisch zeigt. Probier es jetzt aus.';

  @override
  String get flipIntroSensorWaiting => 'Warte aufs Umdrehen…';

  @override
  String get flipIntroSensorOk =>
      'Sensor funktioniert – das Handy liegt mit dem Display nach unten';

  @override
  String get flipIntroNoSensor =>
      'Der Sensor antwortet nicht (eine Klapphülle kann ihn verdecken). Du kannst Sitzungen trotzdem von Hand starten.';

  @override
  String get flipIntroTitle2 => 'Hochnehmen – Fokus pausiert';

  @override
  String get flipIntroBody2 =>
      'Jedes Hochnehmen pausiert den Timer und wird gezählt. Leg das Handy wieder hin, dann läuft er weiter.';

  @override
  String get flipIntroTitle3 => 'Was zählt';

  @override
  String get flipIntroBody3 =>
      'Nur die Zeit mit dem Display nach unten zählt für Statistik und Serie. Pausen brauchen kein Umdrehen. Im strengen Modus hast du 10 Sekunden, um das Handy zurückzulegen, sonst scheitert die Sitzung.';

  @override
  String get flipIntroDone => 'Verstanden';

  @override
  String get flipIntroSkip => 'Überspringen';

  @override
  String get flipIntroSetting => 'So funktioniert das Umdrehen';

  @override
  String get flipIntroSettingSubtitle => 'Kurze Tour mit Sensortest';

  @override
  String get breakNoFlip => 'Mach Pause – du darfst das Handy nehmen';
}
