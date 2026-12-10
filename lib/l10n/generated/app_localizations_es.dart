// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Stillpoint';

  @override
  String get home => 'Inicio';

  @override
  String get focus => 'Enfoque';

  @override
  String get stats => 'Estadísticas';

  @override
  String get statsLoadFailed => 'No se pudieron cargar las estadísticas.';

  @override
  String get account => 'Cuenta';

  @override
  String get themes => 'Temas';

  @override
  String get settings => 'Ajustes';

  @override
  String get start => 'Iniciar';

  @override
  String get pause => 'Pausar';

  @override
  String get resume => 'Reanudar';

  @override
  String get clear => 'Detener y guardar';

  @override
  String get done => 'Listo';

  @override
  String get today => 'Hoy';

  @override
  String get week => 'Últimos 7 días';

  @override
  String get month => 'Mes';

  @override
  String get allTime => 'Total';

  @override
  String get recentSessions => 'Sesiones recientes';

  @override
  String get latestSessions => 'Últimas sesiones';

  @override
  String get partial => 'Parcial';

  @override
  String get finished => 'Completada';

  @override
  String get completed => 'Completado';

  @override
  String get freePlan => 'Plan gratuito';

  @override
  String get free => 'GRATIS';

  @override
  String get vip => 'VIP';

  @override
  String get sound => 'Sonido';

  @override
  String get testSound => 'Probar sonido';

  @override
  String get soundSoftBell => 'Campana suave';

  @override
  String get soundDigitalPing => 'Ping digital';

  @override
  String get soundCalmChime => 'Carillón sereno';

  @override
  String get soundSilent => 'Silencio';

  @override
  String get vibration => 'Vibración';

  @override
  String get keepScreenAwake => 'Mantener la pantalla encendida';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get language => 'Idioma';

  @override
  String get systemDefault => 'Predeterminado del sistema';

  @override
  String get english => 'English';

  @override
  String get russian => 'Русский';

  @override
  String get timer => 'Temporizador';

  @override
  String get breakLabel => 'Descanso';

  @override
  String get cycles => 'Ciclos';

  @override
  String get chooseTimeDescription =>
      'Elige un tiempo y dale toda tu atención.';

  @override
  String get custom => 'Personalizado';

  @override
  String get customTime => 'Tiempo personalizado';

  @override
  String get minutesInput => 'Minutos';

  @override
  String get cancel => 'Cancelar';

  @override
  String get set => 'Aceptar';

  @override
  String get completedTimeEmpty => 'Aquí aparecerá tu tiempo completado.';

  @override
  String get focusDescription =>
      'Ciclos Pomodoro: tiempo de enfoque seguido de un breve descanso.';

  @override
  String get sessionPlan => 'Plan de la sesión';

  @override
  String cycleProgress(int current, int total) {
    return 'Ciclo $current de $total';
  }

  @override
  String get sessionComplete => 'Sesión completada';

  @override
  String get focusComplete => 'Enfoque completado';

  @override
  String get statsDescription => 'El tiempo tal como fue. Ni más, ni menos.';

  @override
  String get bestDay => 'Mejor día';

  @override
  String bestDayWithDate(String date) {
    return 'Mejor día · $date';
  }

  @override
  String get averagePerActiveDay => 'Promedio por día activo';

  @override
  String get sessions => 'Sesiones';

  @override
  String get partialSessions => 'Sesiones parciales';

  @override
  String get noSessionsYet => 'Aún no hay sesiones.';

  @override
  String get flipFocusUser => 'Usuario de Stillpoint';

  @override
  String get personalize => 'Personalizar';

  @override
  String get darkGrey => 'Gris oscuro';

  @override
  String get softLight => 'Luz suave';

  @override
  String get cleanGrey => 'Gris limpio';

  @override
  String get amberGold => 'Oro ámbar';

  @override
  String get vipThemeCollection => 'Stillpoint VIP';

  @override
  String get upgradeToVip => 'Desbloquear VIP';

  @override
  String get vipUnlocked => 'VIP desbloqueado';

  @override
  String get vipDescriptionReal =>
      'Compra única. Desbloquea estadísticas detalladas, sonidos de enfoque, protección de racha, temas premium, sonidos extra y etiquetas ilimitadas.';

  @override
  String get vipUnlockedDescription =>
      'El mapa del año y el informe están en Estadísticas, los sonidos de enfoque en Ajustes → Sonido y los temas en Personalizar → Temas. La protección de racha funciona sola.';

  @override
  String get signInToUpgrade =>
      'Primero inicia sesión en tu cuenta para comprar VIP.';

  @override
  String get purchasePending => 'Finalizando la compra...';

  @override
  String get localDataOnly => 'Solo datos locales';

  @override
  String get privacyIntro =>
      'Esta política describe cómo Stillpoint trata los datos en la versión actual.';

  @override
  String get privacyAccountsOptional =>
      'Crear una cuenta es opcional. Stillpoint funciona completamente sin conexión y sin cuenta.';

  @override
  String get privacyLocalStorage =>
      'Las sesiones de temporizador y de enfoque, las estadísticas, el tema, el idioma y los ajustes siempre se guardan primero en el dispositivo, tengas o no una cuenta.';

  @override
  String get privacyDataStoredOnServer =>
      'Si creas una cuenta, el servidor guarda tu correo electrónico, una contraseña cifrada con hash (nunca la contraseña en texto plano), tu historial de sesiones de temporizador y enfoque con sus etiquetas y, solo si compras VIP, tu token de compra, el id del producto y el estado del acceso.';

  @override
  String get privacyBackendSync =>
      'Con la sesión iniciada, las sesiones se sincronizan con nuestro servidor para que tu historial esté disponible en otro dispositivo. Esto solo ocurre después de que crees una cuenta o inicies sesión de forma explícita.';

  @override
  String get privacyAccountDeletion =>
      'Puedes eliminar de forma permanente tu cuenta y todos sus datos del servidor en cualquier momento desde Cuenta -> Eliminar cuenta.';

  @override
  String get privacyVipPurchase =>
      'Stillpoint ofrece una única compra opcional (VIP de por vida) a través de Google Play. Google Play gestiona el pago directamente: Stillpoint nunca ve los datos de tu tarjeta. La compra se verifica con los servidores de Google Play antes de desbloquear VIP. No hay suscripciones.';

  @override
  String get privacyNoAnalytics =>
      'La app no incluye analíticas ni informes de fallos.';

  @override
  String get privacyLocalDeviceApis =>
      'El sonido, la vibración, mantener la pantalla encendida, las notificaciones, el widget de la pantalla de inicio y el sensor de movimiento (para el modo volteo) usan APIs locales del dispositivo. Los datos de movimiento solo se leen durante una sesión en modo volteo (en Android también con la pantalla apagada, mediante un servicio en segundo plano que siempre muestra una notificación), se procesan en el dispositivo y nunca se guardan ni se envían.';

  @override
  String get privacyFutureFeatures =>
      'Si alguna vez se añaden analíticas o informes de fallos, esta política se actualizará antes.';

  @override
  String get privacyNoSale => 'La app no vende datos personales.';

  @override
  String get privacyFutureUpdate =>
      'Puedes borrar los datos locales de este dispositivo borrando los datos de la app o desinstalándola; esto es independiente de eliminar tu cuenta en el servidor.';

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
  String get currentStreak => 'Racha actual';

  @override
  String get bestStreak => 'Mejor racha';

  @override
  String streakDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
      zero: '0 días',
    );
    return '$_temp0';
  }

  @override
  String get dailyFocusTime => 'Tiempo de enfoque diario (30 días)';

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
  String get customTimeInvalid => 'Introduce un número entre 1 y 1440.';

  @override
  String get history => 'Historial';

  @override
  String get viewAll => 'Ver todo';

  @override
  String get delete => 'Eliminar';

  @override
  String get deleteAll => 'Eliminar todo';

  @override
  String get deleteSessionConfirmTitle => '¿Eliminar esta sesión?';

  @override
  String get deleteSessionConfirmMessage =>
      'La sesión se eliminará de tu historial local. No se puede deshacer.';

  @override
  String get deleteAllConfirmTitle => '¿Eliminar todas las sesiones?';

  @override
  String get deleteAllConfirmMessage =>
      'Se eliminará todo el historial local de temporizador y enfoque. No se puede deshacer.';

  @override
  String get sessionDeleted => 'Sesión eliminada';

  @override
  String get allSessionsDeleted => 'Todas las sesiones eliminadas';

  @override
  String get historyEmpty =>
      'Aún no hay sesiones. Aquí aparecerán las sesiones completadas y detenidas.';

  @override
  String get historyFilterEmpty => 'Ninguna sesión coincide con estos filtros.';

  @override
  String get export => 'Exportar';

  @override
  String get import => 'Importar';

  @override
  String get exportSuccess => 'Sesiones exportadas.';

  @override
  String get exportFailed => 'Error al exportar.';

  @override
  String get importConfirmTitle => '¿Importar sesiones?';

  @override
  String get importConfirmMessage =>
      'Las sesiones del archivo elegido se añadirán a tu historial local. Las sesiones que ya existen (por id) se omiten.';

  @override
  String importSuccess(int imported, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported sesiones importadas',
      one: '1 sesión importada',
      zero: 'Ninguna sesión nueva importada',
    );
    return '$_temp0, $skipped omitidas.';
  }

  @override
  String get importFailed => 'Error al importar.';

  @override
  String get importCancelled => 'Importación cancelada.';

  @override
  String get addPreset => 'Añadir preajuste';

  @override
  String get presetAlreadyExists => 'Ese preajuste ya existe.';

  @override
  String get presetRemoved => 'Preajuste eliminado.';

  @override
  String get undo => 'Deshacer';

  @override
  String get resumeSessionTitle => '¿Continuar tu sesión?';

  @override
  String get resumeSessionMessage =>
      'Stillpoint encontró una sesión sin terminar que no se guardó la última vez.';

  @override
  String get resumeAction => 'Continuar';

  @override
  String get discardAction => 'Descartar';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get alreadyHaveAccount => '¿Ya tienes cuenta? Inicia sesión';

  @override
  String get needAccount => '¿No tienes cuenta? Crea una';

  @override
  String signedInAs(String email) {
    return 'Sesión iniciada como $email';
  }

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get accountSyncNote =>
      'A partir de ahora, las sesiones guardadas se sincronizarán con tu cuenta en todos tus dispositivos.';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get deleteAccountConfirmTitle => '¿Eliminar tu cuenta?';

  @override
  String get deleteAccountConfirmMessage =>
      'Se eliminarán de forma permanente tu cuenta y todas las sesiones guardadas en el servidor. El historial local de este dispositivo no se ve afectado salvo que también lo borres desde Historial. Introduce tu contraseña para confirmar.';

  @override
  String get accountDeleted => 'Cuenta eliminada.';

  @override
  String get notifTimerRunningTitle => 'Temporizador en marcha';

  @override
  String get notifFocusRunningTitle => 'Enfoque en curso';

  @override
  String get notifBreakRunningTitle => 'Descanso en curso';

  @override
  String get notifRunningBody => 'Toca para volver a Stillpoint';

  @override
  String notifBreakStartedTitle(int cycle, int total) {
    return 'Bloque de enfoque $cycle de $total completado';
  }

  @override
  String get notifBreakStartedBody =>
      'Hora de descansar: levántate, estírate, respira.';

  @override
  String notifFocusStartedTitle(int cycle, int total) {
    return 'Fin del descanso: bloque de enfoque $cycle de $total';
  }

  @override
  String get notifFocusStartedBody => 'Pon el teléfono boca abajo y sigue.';

  @override
  String get notifFinishedTitle => 'Sesión completada';

  @override
  String get notifFinishedBody =>
      '¡Buen trabajo! Tu tiempo de enfoque está guardado.';

  @override
  String get reminderTitle => 'Hora de enfocarse';

  @override
  String get reminderBody => 'Una sesión corta hoy mantiene el hábito.';

  @override
  String reminderGoalBody(int minutes) {
    return 'Meta de hoy: $minutes min de enfoque.';
  }

  @override
  String reminderStreakBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '¡Mantén tu racha de $days días!',
      one: '¡Mantén tu racha de 1 día!',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSetting => 'Notificaciones de sesión';

  @override
  String get notificationsSettingSubtitle =>
      'Cuenta atrás y avisos con la app en segundo plano';

  @override
  String get exactAlarmsSetting => 'Avisos precisos';

  @override
  String get exactAlarmsOn => 'Los avisos llegan justo a tiempo';

  @override
  String get exactAlarmsOff =>
      'Permítelo para que el ahorro de batería no retrase los avisos';

  @override
  String get exactAlarmDialogTitle => 'Avisos justo a tiempo';

  @override
  String get exactAlarmDialogBody =>
      'Para ahorrar batería, Android puede retrasar varios minutos el aviso de fin de sesión. Permite «Alarmas y recordatorios» para Stillpoint para que suene a tiempo.';

  @override
  String get allowAction => 'Permitir';

  @override
  String get notNowAction => 'Ahora no';

  @override
  String get flipModeSetting => 'Voltea para enfocarte';

  @override
  String get flipModeSettingSubtitle =>
      'Empieza con el teléfono boca abajo y se pausa si lo levantas';

  @override
  String get dailyGoalSetting => 'Meta diaria';

  @override
  String get dailyGoalOff => 'Desactivada';

  @override
  String get remindersSetting => 'Recordatorio diario';

  @override
  String get reminderTimeSetting => 'Hora del recordatorio';

  @override
  String get flipToStartTitle => 'Pon el teléfono boca abajo';

  @override
  String get flipToStartBody =>
      'El temporizador empieza en cuanto la pantalla mira a la mesa.';

  @override
  String get startWithoutFlip => 'Empezar sin voltear';

  @override
  String get phonePickedUpTitle => 'Teléfono levantado';

  @override
  String get phonePickedUpBody =>
      'El enfoque está en pausa. Vuelve a poner el teléfono boca abajo para continuar.';

  @override
  String interruptionsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count interrupciones',
      one: '1 interrupción',
      zero: 'Sin interrupciones',
    );
    return '$_temp0';
  }

  @override
  String goalProgress(int done, int goal) {
    return '$done de $goal min';
  }

  @override
  String get goalReached => '¡Meta cumplida!';

  @override
  String goalRemaining(int minutes) {
    return 'Faltan $minutes min';
  }

  @override
  String focusedTodayValue(int minutes) {
    return '$minutes min de enfoque hoy';
  }

  @override
  String get setDailyGoal => 'Fija una meta diaria';

  @override
  String get tagLabel => 'Etiqueta';

  @override
  String get tagNone => 'Sin etiqueta';

  @override
  String get tagWork => 'Trabajo';

  @override
  String get tagStudy => 'Estudio';

  @override
  String get tagReading => 'Lectura';

  @override
  String get addTag => 'Nueva etiqueta';

  @override
  String get tagNameHint => 'Nombre de la etiqueta';

  @override
  String get tagDuplicate => 'Esa etiqueta ya existe';

  @override
  String get tagInvalid => 'Escribe entre 1 y 24 caracteres';

  @override
  String tagLimitReached(int limit) {
    return 'La versión gratuita permite hasta $limit etiquetas. VIP elimina el límite.';
  }

  @override
  String removeTagTitle(String name) {
    return '¿Eliminar la etiqueta «$name»?';
  }

  @override
  String get removeTagMessage =>
      'Las sesiones anteriores conservan su etiqueta.';

  @override
  String get removeAction => 'Eliminar';

  @override
  String get byTagTitle => 'Por etiqueta';

  @override
  String get achievementsTitle => 'Logros';

  @override
  String achievementUnlocked(String name) {
    return 'Logro desbloqueado: $name';
  }

  @override
  String achievementsProgress(int unlocked, int total) {
    return '$unlocked de $total';
  }

  @override
  String get achFirstFocus => 'Primer enfoque';

  @override
  String get achFirstFocusDesc => 'Completa tu primera sesión';

  @override
  String get achSessions10 => 'Calentando';

  @override
  String get achSessions10Desc => 'Completa 10 sesiones';

  @override
  String get achSessions50 => 'Constancia';

  @override
  String get achSessions50Desc => 'Completa 50 sesiones';

  @override
  String get achSessions100 => 'Centurión';

  @override
  String get achSessions100Desc => 'Completa 100 sesiones';

  @override
  String get achHours1 => 'Primera hora';

  @override
  String get achHours1Desc => 'Acumula 1 hora de enfoque';

  @override
  String get achHours10 => 'Diez horas';

  @override
  String get achHours10Desc => 'Acumula 10 horas de enfoque';

  @override
  String get achHours50 => 'Inmersión profunda';

  @override
  String get achHours50Desc => 'Acumula 50 horas de enfoque';

  @override
  String get achHours100 => 'Maestro del enfoque';

  @override
  String get achHours100Desc => 'Acumula 100 horas de enfoque';

  @override
  String get achStreak3 => 'En racha';

  @override
  String get achStreak3Desc => 'Enfócate 3 días seguidos';

  @override
  String get achStreak7 => 'Semana completa';

  @override
  String get achStreak7Desc => 'Enfócate 7 días seguidos';

  @override
  String get achStreak30 => 'Imparable';

  @override
  String get achStreak30Desc => 'Enfócate 30 días seguidos';

  @override
  String get achDeepWork => 'Trabajo profundo';

  @override
  String get achDeepWorkDesc => 'Completa una sesión de 60 minutos o más';

  @override
  String get achEarlyBird => 'Madrugador';

  @override
  String get achEarlyBirdDesc => 'Completa una sesión antes de las 9:00';

  @override
  String get achNightOwl => 'Ave nocturna';

  @override
  String get achNightOwlDesc => 'Completa una sesión después de las 22:00';

  @override
  String get achGoalWeek => 'A por la meta';

  @override
  String get achGoalWeekDesc => 'Cumple tu meta diaria 7 días';

  @override
  String get shareWeek => 'Compartir mi semana';

  @override
  String get shareAction => 'Compartir';

  @override
  String get shareCardTitle => 'Mi semana de enfoque';

  @override
  String get shareCardFooter =>
      'Stillpoint · temporizador Pomodoro y de enfoque';

  @override
  String shareText(String hours) {
    return 'Mi semana de enfoque en Stillpoint: $hours. Pruébalo:';
  }

  @override
  String get shareFailed => 'No se pudo compartir ahora';

  @override
  String get forestNight => 'Noche del bosque';

  @override
  String get oceanDeep => 'Océano profundo';

  @override
  String get soundSingingBowl => 'Cuenco tibetano';

  @override
  String get soundWoodBlock => 'Bloque de madera';

  @override
  String get vipOnly => 'Disponible con VIP';

  @override
  String get vipBenefitThemes => '3 temas premium';

  @override
  String get vipBenefitSounds => '2 sonidos de finalización extra';

  @override
  String get vipBenefitTags => 'Etiquetas de sesión ilimitadas';

  @override
  String widgetStart(int minutes) {
    return 'Iniciar $minutes min';
  }

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get vipPendingPayment =>
      'Pago pendiente. VIP se desbloqueará cuando Google lo confirme.';

  @override
  String get vipNotFound =>
      'No se encontró la compra VIP en esta cuenta de Google.';

  @override
  String upgradeToVipPrice(String price) {
    return 'Desbloquear VIP · $price';
  }

  @override
  String get storeUnavailable =>
      'Google Play no está disponible en este dispositivo.';

  @override
  String get vipUnavailable => 'VIP aún no está disponible.';

  @override
  String get vipOneTime => 'Compra única. Sin suscripción.';

  @override
  String get purchaseFailed => 'La compra no se completó.';

  @override
  String get modeCountdown => 'Temporizador';

  @override
  String get modeStopwatch => 'Cronómetro';

  @override
  String get modePomodoro => 'Pomodoro';

  @override
  String get modeInterval => 'Intervalos';

  @override
  String get modeMulti => 'Multitemporizador';

  @override
  String get modeScenario => 'Rutina';

  @override
  String get stageTimer => 'Temporizador';

  @override
  String get stagePrepare => 'Prepárate';

  @override
  String get stageWork => 'Trabajo';

  @override
  String get stageRest => 'Descanso';

  @override
  String get stageLongRest => 'Descanso largo';

  @override
  String get stageCooldown => 'Vuelta a la calma';

  @override
  String get stageWarmUp => 'Calentamiento';

  @override
  String get stageLearn => 'Aprender';

  @override
  String get stageReview => 'Repasar';

  @override
  String get stageSet => 'Serie';

  @override
  String get stageInhale => 'Inhala';

  @override
  String get stageHold => 'Mantén';

  @override
  String get stageExhale => 'Exhala';

  @override
  String get stageSettle => 'Acomódate';

  @override
  String get stageMeditate => 'Medita';

  @override
  String get stageReturn => 'Regresa';

  @override
  String get stageStretch => 'Estiramiento';

  @override
  String get stagePlanDay => 'Planificar el día';

  @override
  String get stageRead => 'Leer';

  @override
  String get stageRound => 'Ronda';

  @override
  String get categoryWork => 'Trabajo';

  @override
  String get categoryStudy => 'Estudio';

  @override
  String get categorySport => 'Deporte';

  @override
  String get categoryCooking => 'Cocina';

  @override
  String get categoryRest => 'Descanso';

  @override
  String get categorySleep => 'Sueño';

  @override
  String get categoryMeditation => 'Meditación';

  @override
  String get categoryGames => 'Juegos';

  @override
  String get categoryHome => 'Hogar';

  @override
  String get categoryOther => 'Otro';

  @override
  String get statusReady => 'Listo';

  @override
  String get statusRunning => 'En marcha';

  @override
  String get statusPaused => 'En pausa';

  @override
  String get statusWaiting => 'Te espera';

  @override
  String get statusFinished => 'Terminado';

  @override
  String get reasonCompleted => 'Completado';

  @override
  String get reasonStopped => 'Detenido antes';

  @override
  String get tplPomodoro => 'Pomodoro clásico';

  @override
  String get tplPomodoroDesc =>
      '4 × 25 min de trabajo con descansos de 5 min, luego 15 min';

  @override
  String get tplDeepWork => 'Trabajo profundo';

  @override
  String get tplDeepWorkDesc => '3 × 50 min de enfoque con descansos de 10 min';

  @override
  String get tplStudy => 'Sesión de estudio';

  @override
  String get tplStudyDesc => '3 bloques de 45 min y 15 min de repaso';

  @override
  String get tplHiit => 'HIIT';

  @override
  String get tplHiitDesc =>
      'Calentamiento, 10 rondas de 40 s trabajo / 20 s descanso, vuelta a la calma';

  @override
  String get tplTabata => 'Tabata';

  @override
  String get tplTabataDesc => '8 rondas de 20 s a tope / 10 s descanso';

  @override
  String get tplStrength => 'Series de fuerza';

  @override
  String get tplStrengthDesc =>
      '5 series con 90 s de descanso; te espera tras cada serie';

  @override
  String get tplEggs => 'Huevos cocidos';

  @override
  String get tplEggsDesc => 'Mollets; aviso un minuto antes';

  @override
  String get tplTea => 'Té';

  @override
  String get tplPasta => 'Pasta';

  @override
  String get tplBreathing => 'Respiración cuadrada';

  @override
  String get tplBreathingDesc =>
      'Inhala, mantén, exhala, mantén: 4 s cada uno, 8 rondas';

  @override
  String get tplMeditation => 'Meditación';

  @override
  String get tplMeditationDesc => '10 minutos con inicio y final suaves';

  @override
  String get tplNap => 'Siesta corta';

  @override
  String get tplNapDesc => '20 minutos para despertar fresco';

  @override
  String get tplSleep => 'Desconectar';

  @override
  String get tplSleepDesc => '30 minutos para relajarte antes de dormir';

  @override
  String get tplMorning => 'Rutina matutina';

  @override
  String get tplMorningDesc => 'Estirar, planificar el día, leer';

  @override
  String get tplGameRounds => 'Rondas de juego';

  @override
  String get tplGameRoundsDesc => '3 rondas de 3 min; espera entre rondas';

  @override
  String get tplCleaning => 'Orden rápido';

  @override
  String get tplCleaningDesc => '15 minutos de limpieza concentrada';

  @override
  String timeRemaining(String time) {
    return 'Quedan $time';
  }

  @override
  String elapsedTime(String time) {
    return 'Han pasado $time';
  }

  @override
  String get resetAction => 'Reiniciar';

  @override
  String get resetTimerTitle => '¿Reiniciar este temporizador?';

  @override
  String get resetTimerMessage =>
      'Vuelve al principio. El tiempo ya transcurrido se guarda en el historial.';

  @override
  String get finishAction => 'Terminar';

  @override
  String get finishTimerTitle => '¿Terminar ahora?';

  @override
  String get finishTimerMessage =>
      'El temporizador se detiene y se guarda en el historial como detenido antes.';

  @override
  String get nextAction => 'Siguiente';

  @override
  String get repeatAction => 'Repetir';

  @override
  String get lapAction => 'Vuelta';

  @override
  String get minusMinute => '−1 min';

  @override
  String get plusMinute => '+1 min';

  @override
  String get plusFiveMinutes => '+5 min';

  @override
  String get skipStage => 'Saltar';

  @override
  String get fullscreen => 'Pantalla completa';

  @override
  String get exitFullscreen => 'Salir de pantalla completa';

  @override
  String get holdToReset => 'Mantén pulsado para reiniciar';

  @override
  String pomodoroSessionOf(int current, int total) {
    return 'Sesión $current de $total';
  }

  @override
  String pomodoroDone(int count) {
    return '$count sesiones hechas';
  }

  @override
  String roundOf(int current, int total) {
    return 'Ronda $current de $total';
  }

  @override
  String cycleOf(int current, int total) {
    return 'Ciclo $current de $total';
  }

  @override
  String cycleNumber(int current) {
    return 'Ciclo $current';
  }

  @override
  String nextStage(String name, String duration) {
    return 'Siguiente: $name, $duration';
  }

  @override
  String get overallProgress => 'Progreso total';

  @override
  String totalLeft(String time) {
    return 'Quedan $time en total';
  }

  @override
  String lapNumber(int number) {
    return 'Vuelta $number';
  }

  @override
  String lapsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vueltas',
      one: '1 vuelta',
    );
    return '$_temp0';
  }

  @override
  String get lapTime => 'Vuelta';

  @override
  String get lapTotal => 'Total';

  @override
  String get lapDiff => 'Diferencia';

  @override
  String get lapBest => 'Mejor';

  @override
  String get lapWorst => 'Más lenta';

  @override
  String get lapAverage => 'Media';

  @override
  String get noLapsYet => 'Pulsa Vuelta para registrar tiempos parciales.';

  @override
  String get sortByNumber => 'Ordenar por número';

  @override
  String get sortByLapTime => 'Ordenar por tiempo de vuelta';

  @override
  String get copyAction => 'Copiar';

  @override
  String get copied => 'Copiado';

  @override
  String get renameAction => 'Cambiar nombre';

  @override
  String get timerNameHint => 'Nombre (opcional)';

  @override
  String get save => 'Guardar';

  @override
  String get ok => 'Aceptar';

  @override
  String get timerGone => 'Este temporizador ya no está en marcha.';

  @override
  String get tooManyTimers =>
      'Demasiados temporizadores. Quita primero los terminados.';

  @override
  String durationSeconds(int count) {
    return '$count s';
  }

  @override
  String get unitHours => 'horas';

  @override
  String get unitMinutes => 'min';

  @override
  String get unitSeconds => 'seg';

  @override
  String get increase => 'Aumentar';

  @override
  String get decrease => 'Disminuir';

  @override
  String get tapToType => 'Toca para escribir una duración';

  @override
  String get enterDuration => 'Introduce la duración';

  @override
  String get typeDigits => 'Escribe dígitos';

  @override
  String get keypadHint =>
      'Los dígitos se llenan desde la derecha: 1 5 3 0 = 15:30';

  @override
  String get clearAction => 'Borrar';

  @override
  String get deleteDigit => 'Borrar dígito';

  @override
  String timerDoneTitle(String name) {
    return '$name ha terminado';
  }

  @override
  String get timerDoneBody => 'Abre la app para repetir, prolongar o cerrar.';

  @override
  String stageEndedTitle(String name) {
    return '$name: etapa terminada';
  }

  @override
  String get stageWaitingBody => 'Pulsa Siguiente en la app para continuar.';

  @override
  String get nextStageStarted => 'Empezó la siguiente etapa';

  @override
  String get packMinimal => 'Minimalista';

  @override
  String get packDigital => 'Digital';

  @override
  String get packSoft => 'Suave';

  @override
  String get packSport => 'Deportivo';

  @override
  String get eventStart => 'Inicio';

  @override
  String get eventWarning => 'Aviso antes del final';

  @override
  String get eventLastSeconds => 'Últimos 3 segundos';

  @override
  String get eventFinish => 'Final';

  @override
  String get eventWorkStart => 'Empieza el trabajo';

  @override
  String get eventRestStart => 'Empieza el descanso';

  @override
  String get ringThin => 'Fino';

  @override
  String get ringThick => 'Grueso';

  @override
  String get ringDouble => 'Doble';

  @override
  String get ringMinimal => 'Mínimo';

  @override
  String get ringGlow => 'Brillo';

  @override
  String get timersTab => 'Temporizadores';

  @override
  String get activeSessionsAction => 'Temporizadores activos';

  @override
  String get libraryAction => 'Biblioteca';

  @override
  String get historyStatsAction => 'Historial y estadísticas';

  @override
  String get timerSettingsAction => 'Ajustes de temporizadores';

  @override
  String get importExportAction => 'Importar / exportar';

  @override
  String get newTimerAction => 'Nuevo temporizador';

  @override
  String get quickPresetsTitle => 'Ajustes rápidos';

  @override
  String get editPresetsAction => 'Editar';

  @override
  String get addPresetAction => 'Añadir ajuste';

  @override
  String get presetLabelHint => 'Etiqueta (opcional)';

  @override
  String get presetLimitReached => 'Puedes guardar hasta 30 ajustes.';

  @override
  String get suggestedTitle => 'Para ti';

  @override
  String suggestionReason(int count) {
    return 'Iniciado $count veces';
  }

  @override
  String get suggestionsExplain =>
      'Las sugerencias salen solo de los temporizadores que inicias aquí y se quedan en este dispositivo.';

  @override
  String get nameLabel => 'Nombre';

  @override
  String get categoryLabel => 'Categoría';

  @override
  String get repeatLabel => 'Repetir';

  @override
  String get repeatOnce => 'Una vez';

  @override
  String repeatTimes(int count) {
    return '$count veces';
  }

  @override
  String get repeatForever => 'Hasta detener';

  @override
  String get warningsLabel => 'Avisar antes del final';

  @override
  String get customWarning => 'Personalizado…';

  @override
  String get setDurationFirst => 'Primero establece una duración.';

  @override
  String get pomodoroWorkLabel => 'Trabajo';

  @override
  String get pomodoroShortLabel => 'Descanso corto';

  @override
  String get pomodoroLongLabel => 'Descanso largo';

  @override
  String get pomodoroBeforeLongLabel => 'Sesiones antes del descanso largo';

  @override
  String get pomodoroCyclesLabel => 'Ciclos';

  @override
  String get autoStartNextLabel => 'Iniciar la siguiente etapa automáticamente';

  @override
  String get projectLabel => 'Proyecto';

  @override
  String get taskLabel => 'Tarea actual';

  @override
  String todayWork(String duration) {
    return 'Hoy: $duration de trabajo';
  }

  @override
  String get skipBreakAction => 'Saltar descanso';

  @override
  String get endCycleAction => 'Terminar ciclo';

  @override
  String get workoutsTitle => 'Entrenamientos';

  @override
  String get newWorkoutAction => 'Nuevo entrenamiento';

  @override
  String stagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count etapas',
      one: '1 etapa',
    );
    return '$_temp0';
  }

  @override
  String get foreverLabel => 'se repite hasta detenerlo';

  @override
  String get multiEmpty =>
      'Aún no hay temporizadores. Añade varios para usarlos a la vez: cada uno es independiente.';

  @override
  String get addTimerAction => 'Añadir temporizador';

  @override
  String get searchTimersHint => 'Buscar temporizadores';

  @override
  String get pauseAllAction => 'Pausar todos';

  @override
  String get colorLabel => 'Color';

  @override
  String get showAllTimers => 'Volver a la configuración';

  @override
  String get currentTimerTitle => 'Temporizador actual';

  @override
  String otherRunningCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count temporizadores más en marcha',
      one: '1 temporizador más en marcha',
    );
    return '$_temp0';
  }

  @override
  String get activeSessionsTitle => 'Temporizadores activos';

  @override
  String get noActiveTimers => 'No hay nada en marcha.';

  @override
  String nextToFinish(String name, String time) {
    return 'El próximo en terminar: $name en $time';
  }

  @override
  String activeSummary(int running, int paused) {
    return '$running en marcha · $paused en pausa';
  }

  @override
  String get sortByEndTime => 'Ordenar por fin';

  @override
  String get groupByCategory => 'Agrupar por categoría';

  @override
  String get clearFinishedAction => 'Quitar terminados';

  @override
  String get libraryTitle => 'Biblioteca';

  @override
  String get templatesTitle => 'Plantillas';

  @override
  String get myProgramsTitle => 'Mis programas';

  @override
  String get favoritesTitle => 'Favoritos';

  @override
  String get allFilter => 'Todos';

  @override
  String get searchProgramsHint => 'Buscar por nombre';

  @override
  String get newProgramAction => 'Nuevo programa';

  @override
  String get editAction => 'Editar';

  @override
  String get duplicateAction => 'Duplicar';

  @override
  String deleteProgramTitle(String name) {
    return '¿Eliminar «$name»?';
  }

  @override
  String get deleteProgramMessage =>
      'Los temporizadores ya iniciados con él siguen funcionando.';

  @override
  String get addFavoriteAction => 'Añadir a favoritos';

  @override
  String get removeFavoriteAction => 'Quitar de favoritos';

  @override
  String copyName(String name) {
    return '$name (copia)';
  }

  @override
  String get emptyLibrary =>
      'No hay coincidencias. Prueba otra búsqueda o categoría.';

  @override
  String get saveAsProgramAction => 'Guardar como programa';

  @override
  String get programSaved => 'Guardado en tu biblioteca';

  @override
  String get moveAction => 'Cambiar categoría';

  @override
  String get editorNewTitle => 'Nuevo programa';

  @override
  String get editorEditTitle => 'Editar programa';

  @override
  String get descriptionLabel => 'Descripción';

  @override
  String get iconLabel => 'Icono';

  @override
  String get typeLabel => 'Tipo';

  @override
  String get addBlockAction => 'Añadir bloque';

  @override
  String get addStageAction => 'Añadir etapa';

  @override
  String blockTitle(int number) {
    return 'Bloque $number';
  }

  @override
  String get blockRepeatLabel => 'Repetir bloque';

  @override
  String get stageNameHint => 'Nombre de la etapa (opcional)';

  @override
  String get programRepeatLabel => 'Repetir todo el programa';

  @override
  String get autoAdvanceLabel => 'Continuar automáticamente';

  @override
  String get autoAdvanceHint =>
      'Si está desactivado, te espera al final de cada etapa.';

  @override
  String get previewTitle => 'Vista previa';

  @override
  String totalDurationLabel(String duration) {
    return 'Total: $duration';
  }

  @override
  String get nameRequired => 'Ponle un nombre.';

  @override
  String get discardChangesTitle => '¿Descartar los cambios?';

  @override
  String get removeStageAction => 'Quitar etapa';

  @override
  String get removeBlockAction => 'Quitar bloque';

  @override
  String get moveUpAction => 'Subir';

  @override
  String get moveDownAction => 'Bajar';

  @override
  String get startNowAction => 'Empezar ahora';

  @override
  String get editorIntro =>
      'Un programa es una lista de etapas. Agrupa etapas en un bloque para repetirlas, p. ej. 40 s trabajo + 20 s descanso × 10.';

  @override
  String timerFinishedTitle(String name) {
    return '$name terminado';
  }

  @override
  String get howDidItGo => '¿Qué tal fue? (opcional, solo para ti)';

  @override
  String get noteHint => 'Añadir una nota';

  @override
  String get closeAction => 'Cerrar';

  @override
  String rateValue(int rating) {
    return '$rating de 5';
  }

  @override
  String get activityTitle => 'Historial de temporizadores';

  @override
  String get overviewTab => 'Resumen';

  @override
  String get historyTab => 'Historial';

  @override
  String get totalTimeLabel => 'Tiempo total';

  @override
  String get completedLabel => 'Completados';

  @override
  String get stoppedLabel => 'Detenidos antes';

  @override
  String get averageLabel => 'Media';

  @override
  String get longestLabel => 'El más largo';

  @override
  String get byModeTitle => 'Por modo';

  @override
  String get byCategoryTitle => 'Por categoría';

  @override
  String get dailyTitle => '14 días';

  @override
  String get weeklyTitle => '8 semanas';

  @override
  String get monthlyTitle => '6 meses';

  @override
  String get periodCompareTitle => 'Esta semana frente a la anterior';

  @override
  String get topProgramsTitle => 'Más usados';

  @override
  String get noActivityYet =>
      'Aún no hay nada. Aquí aparecen los temporizadores terminados y detenidos.';

  @override
  String get completedFilter => 'Completados';

  @override
  String get stoppedFilter => 'Detenidos';

  @override
  String get newestSort => 'Más recientes';

  @override
  String get longestSort => 'Más largos';

  @override
  String get searchHistoryHint => 'Buscar en el historial';

  @override
  String get deleteEntryTitle => '¿Eliminar esta entrada?';

  @override
  String get clearActivityTitle =>
      '¿Eliminar todo el historial de temporizadores?';

  @override
  String get clearActivityMessage =>
      'Se eliminarán todas las entradas del historial de temporizadores de este dispositivo. Las sesiones de enfoque no se ven afectadas.';

  @override
  String get plannedLabel => 'Previsto';

  @override
  String get actualLabel => 'Real';

  @override
  String get startedLabel => 'Inicio';

  @override
  String get endedLabel => 'Fin';

  @override
  String get resultLabel => 'Resultado';

  @override
  String get stagesLabel => 'Etapas';

  @override
  String get workTimeLabel => 'Tiempo de trabajo';

  @override
  String get exportCsvAction => 'Exportar CSV';

  @override
  String get ratingLabel => 'Tu valoración';

  @override
  String get noteLabel => 'Nota';

  @override
  String changeUp(int percent) {
    return '+$percent % frente a la semana pasada';
  }

  @override
  String changeDown(int percent) {
    return '−$percent % frente a la semana pasada';
  }

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesiones',
      one: '1 sesión',
    );
    return '$_temp0';
  }

  @override
  String skippedEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se pudieron leer $count entradas y se omitieron.',
      one: 'No se pudo leer 1 entrada y se omitió.',
    );
    return '$_temp0';
  }

  @override
  String get soundsSection => 'Sonidos';

  @override
  String get soundPackLabel => 'Conjunto de sonidos';

  @override
  String get volumeLabel => 'Volumen';

  @override
  String get previewAction => 'Escuchar';

  @override
  String get vibrationSection => 'Vibración';

  @override
  String get appearanceSection => 'Apariencia';

  @override
  String get ringStyleLabel => 'Barra de progreso';

  @override
  String get ringThicknessLabel => 'Grosor de la barra';

  @override
  String get digitSizeLabel => 'Tamaño de los dígitos';

  @override
  String get showHundredthsLabel => 'Centésimas en el cronómetro';

  @override
  String get reduceMotionLabel => 'Reducir movimiento';

  @override
  String get suggestionsSection => 'Sugerencias';

  @override
  String get smartSuggestionsLabel =>
      'Sugerir temporizadores que usas a menudo';

  @override
  String get clearSuggestionsAction => 'Borrar historial de sugerencias';

  @override
  String get dataSection => 'Datos';

  @override
  String get resetToolkitSettings => 'Restablecer ajustes de temporizadores';

  @override
  String get resetToolkitMessage =>
      'Sonidos, ajustes rápidos y apariencia vuelven a los valores predeterminados. El historial y los programas se conservan.';

  @override
  String get deleteActivityAction => 'Eliminar historial de temporizadores';

  @override
  String get soundSystemNote =>
      'Los sonidos siguen el volumen del teléfono y el modo silencio / No molestar.';

  @override
  String get vipPackNote =>
      'Los conjuntos Suave y Deportivo forman parte de VIP.';

  @override
  String get exportWhatTitle => 'Qué exportar';

  @override
  String get exportEverything => 'Todo';

  @override
  String get exportSettingsOnly => 'Ajustes';

  @override
  String get exportPresetsOnly => 'Ajustes rápidos';

  @override
  String get exportProgramsOnly => 'Programas';

  @override
  String get exportHistoryOnly => 'Historial';

  @override
  String get exportPeriodLabel => 'Periodo del historial';

  @override
  String get periodAll => 'Todo';

  @override
  String get periodLast30 => 'Últimos 30 días';

  @override
  String get periodLast7 => 'Últimos 7 días';

  @override
  String get exportSaved => 'Guardado.';

  @override
  String get importPreviewTitle => '¿Importar este archivo?';

  @override
  String importPreviewPrograms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count programas',
      one: '1 programa',
    );
    return '$_temp0';
  }

  @override
  String importPreviewRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas de historial',
      one: '1 entrada de historial',
    );
    return '$_temp0';
  }

  @override
  String get importPreviewSettings =>
      'Ajustes de temporizadores y ajustes rápidos (reemplazan los actuales)';

  @override
  String importPreviewInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos no son válidos y se omitirán',
      one: '1 elemento no es válido y se omitirá',
    );
    return '$_temp0';
  }

  @override
  String importDone(int added, int skipped) {
    return 'Importados: $added, omitidos: $skipped.';
  }

  @override
  String get importInvalidFile =>
      'Este archivo no es una exportación de temporizadores de Stillpoint o está dañado.';

  @override
  String get importAction => 'Importar';

  @override
  String get nothingToImport => 'No hay nada que importar en este archivo.';

  @override
  String get themeMidnight => 'Medianoche';

  @override
  String get themeAmoled => 'Negro AMOLED';

  @override
  String get themeViolet => 'Violeta';

  @override
  String get themeMono => 'Monocromo';

  @override
  String get themeMint => 'Menta';

  @override
  String get moreOptions => 'Más opciones';

  @override
  String get restoreDefaultsAction => 'Restaurar predeterminados';

  @override
  String get themeSystem => 'Como el sistema';

  @override
  String get themeSystemHint =>
      'Paleta Signal, clara u oscura como tu dispositivo';

  @override
  String endsAt(String time) {
    return 'Termina a las $time';
  }

  @override
  String get moreActions => 'Más';

  @override
  String get stopAction => 'Parar';

  @override
  String get settingsSectionTimer => 'Temporizador';

  @override
  String get settingsSectionSound => 'Sonido y vibración';

  @override
  String get settingsSectionNotifications => 'Notificaciones';

  @override
  String get settingsSectionAppearance => 'Apariencia';

  @override
  String get settingsSectionAbout => 'Acerca de';

  @override
  String get timerSettingsHint =>
      'Barra de progreso, dígitos, sonidos por evento, datos';

  @override
  String get tapToShowControls => 'Toca para ver los controles';

  @override
  String get soundBloom => 'Florecer';

  @override
  String get packSignal => 'Señal';

  @override
  String get finishSoundLabel => 'Sonido final';

  @override
  String get stageSoundsLabel => 'Sonidos de etapas';

  @override
  String get stageSoundsHint => 'Inicio, siguiente etapa, últimos segundos';

  @override
  String get perEventSoundsLabel => 'Sonidos por evento';

  @override
  String get strictModeSetting => 'Modo estricto';

  @override
  String strictModeSettingSubtitle(int seconds) {
    return 'Si levantas el teléfono más de $seconds s, la sesión falla y su tiempo no cuenta';
  }

  @override
  String strictGraceTitle(int seconds) {
    return 'Déjalo de nuevo: $seconds s';
  }

  @override
  String get strictGraceBody =>
      'Vuelve a poner el teléfono boca abajo o la sesión fallará y perderás el tiempo de enfoque.';

  @override
  String get strictGiveUp => 'Rendirse';

  @override
  String get strictFailedTitle => 'Sesión fallida';

  @override
  String get strictFailedBody =>
      'El teléfono estuvo demasiado tiempo en tu mano. Este tiempo no cuenta para tus estadísticas ni tu racha.';

  @override
  String get reasonFailed => 'Fallida (modo estricto)';

  @override
  String get ambientSoundLabel => 'Sonido de enfoque';

  @override
  String get ambientSoundHint =>
      'Suena durante el enfoque y se pausa en los descansos. Se mezcla con tu música.';

  @override
  String get ambientOff => 'Apagado';

  @override
  String get ambientRain => 'Lluvia';

  @override
  String get ambientWaves => 'Olas';

  @override
  String get ambientFireplace => 'Chimenea';

  @override
  String get ambientBrownNoise => 'Ruido marrón';

  @override
  String get ambientPinkNoise => 'Ruido rosa';

  @override
  String get yearHeatmapTitle => 'Tu año';

  @override
  String get yearHeatmapHint =>
      'Cada cuadro es un día; cuanto más intenso, más enfoque. Los días morados los salvó la protección de racha.';

  @override
  String get yearHeatmapLocked =>
      'VIP: un año de enfoque de un vistazo, informe mensual y protección de racha.';

  @override
  String get exportReport => 'Informe mensual (CSV)';

  @override
  String get reportFailed => 'No se pudo crear el informe.';

  @override
  String get streakProtected => 'La protección de racha salvó un día perdido';

  @override
  String get vipBenefitStats => 'Mapa del año e informe mensual';

  @override
  String get vipBenefitAmbient =>
      'Sonidos de enfoque: lluvia, olas, chimenea, ruido';

  @override
  String get vipBenefitFreeze =>
      'Protección de racha: se perdona un día perdido por semana';

  @override
  String flipStartingIn(int seconds) {
    return 'Empieza en $seconds…';
  }

  @override
  String pickupsCount(int count) {
    return 'Levantamientos: $count';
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
      other: 'Levantaste el móvil $countString veces',
      one: 'Levantaste el móvil una vez',
      zero: 'No levantaste el móvil',
    );
    return '$_temp0';
  }

  @override
  String get strictModeBadge => 'Modo estricto';

  @override
  String get restartSession => 'Empezar de nuevo';

  @override
  String get flipIntroTitle1 => 'Pon el móvil boca abajo';

  @override
  String get flipIntroBody1 =>
      'El temporizador solo corre mientras la pantalla mira a la mesa. Pruébalo ahora.';

  @override
  String get flipIntroSensorWaiting => 'Esperando el giro…';

  @override
  String get flipIntroSensorOk =>
      'El sensor funciona: el móvil está boca abajo';

  @override
  String get flipIntroNoSensor =>
      'El sensor no responde (una funda tipo libro puede taparlo). Puedes iniciar las sesiones a mano.';

  @override
  String get flipIntroTitle2 => 'Si lo levantas, se pausa';

  @override
  String get flipIntroBody2 =>
      'Cada vez que lo levantas, el temporizador se pausa y se cuenta. Vuelve a dejarlo boca abajo y sigue.';

  @override
  String get flipIntroTitle3 => 'Qué cuenta';

  @override
  String get flipIntroBody3 =>
      'Solo el tiempo boca abajo cuenta para tus estadísticas y tu racha. Los descansos no necesitan girar el móvil. En modo estricto tienes 10 segundos para devolverlo o la sesión falla.';

  @override
  String get flipIntroDone => 'Entendido';

  @override
  String get flipIntroSkip => 'Omitir';

  @override
  String get flipIntroSetting => 'Cómo funciona el giro';

  @override
  String get flipIntroSettingSubtitle =>
      'Un recorrido breve con prueba del sensor';

  @override
  String get breakNoFlip => 'Descansa: puedes usar el móvil';
}
