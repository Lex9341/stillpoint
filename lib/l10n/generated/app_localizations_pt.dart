// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Stillpoint';

  @override
  String get home => 'Início';

  @override
  String get focus => 'Foco';

  @override
  String get stats => 'Estatísticas';

  @override
  String get statsLoadFailed => 'Não foi possível carregar as estatísticas.';

  @override
  String get account => 'Conta';

  @override
  String get themes => 'Temas';

  @override
  String get settings => 'Configurações';

  @override
  String get start => 'Iniciar';

  @override
  String get pause => 'Pausar';

  @override
  String get resume => 'Retomar';

  @override
  String get clear => 'Parar e salvar';

  @override
  String get done => 'Concluir';

  @override
  String get today => 'Hoje';

  @override
  String get week => 'Últimos 7 dias';

  @override
  String get month => 'Mês';

  @override
  String get allTime => 'Total';

  @override
  String get recentSessions => 'Sessões recentes';

  @override
  String get latestSessions => 'Últimas sessões';

  @override
  String get partial => 'Parcial';

  @override
  String get finished => 'Concluída';

  @override
  String get completed => 'Concluído';

  @override
  String get freePlan => 'Plano gratuito';

  @override
  String get free => 'GRÁTIS';

  @override
  String get vip => 'VIP';

  @override
  String get sound => 'Som';

  @override
  String get testSound => 'Testar som';

  @override
  String get soundSoftBell => 'Sino suave';

  @override
  String get soundDigitalPing => 'Ping digital';

  @override
  String get soundCalmChime => 'Carrilhão calmo';

  @override
  String get soundSilent => 'Silencioso';

  @override
  String get vibration => 'Vibração';

  @override
  String get keepScreenAwake => 'Manter a tela ligada';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get language => 'Idioma';

  @override
  String get systemDefault => 'Padrão do sistema';

  @override
  String get english => 'English';

  @override
  String get russian => 'Русский';

  @override
  String get timer => 'Timer';

  @override
  String get breakLabel => 'Pausa';

  @override
  String get cycles => 'Ciclos';

  @override
  String get chooseTimeDescription =>
      'Escolha um tempo e dê a ele toda a sua atenção.';

  @override
  String get custom => 'Personalizado';

  @override
  String get customTime => 'Tempo personalizado';

  @override
  String get minutesInput => 'Minutos';

  @override
  String get cancel => 'Cancelar';

  @override
  String get set => 'Definir';

  @override
  String get completedTimeEmpty => 'Seu tempo concluído aparecerá aqui.';

  @override
  String get focusDescription =>
      'Ciclos Pomodoro: tempo de foco seguido de uma pausa curta.';

  @override
  String get sessionPlan => 'Plano da sessão';

  @override
  String cycleProgress(int current, int total) {
    return 'Ciclo $current de $total';
  }

  @override
  String get sessionComplete => 'Sessão concluída';

  @override
  String get focusComplete => 'Foco concluído';

  @override
  String get statsDescription => 'O tempo como aconteceu. Nem mais, nem menos.';

  @override
  String get bestDay => 'Melhor dia';

  @override
  String bestDayWithDate(String date) {
    return 'Melhor dia · $date';
  }

  @override
  String get averagePerActiveDay => 'Média por dia ativo';

  @override
  String get sessions => 'Sessões';

  @override
  String get partialSessions => 'Sessões parciais';

  @override
  String get noSessionsYet => 'Nenhuma sessão ainda.';

  @override
  String get flipFocusUser => 'Usuário do Stillpoint';

  @override
  String get personalize => 'Personalizar';

  @override
  String get darkGrey => 'Cinza escuro';

  @override
  String get softLight => 'Luz suave';

  @override
  String get cleanGrey => 'Cinza limpo';

  @override
  String get amberGold => 'Ouro âmbar';

  @override
  String get vipThemeCollection => 'Stillpoint VIP';

  @override
  String get upgradeToVip => 'Desbloquear VIP';

  @override
  String get vipUnlocked => 'VIP desbloqueado';

  @override
  String get vipDescriptionReal =>
      'Compra única. Desbloqueia estatísticas detalhadas, sons de foco, proteção de sequência, temas premium, sons extras e etiquetas ilimitadas.';

  @override
  String get vipUnlockedDescription =>
      'O mapa do ano e o relatório estão em Estatísticas, os sons de foco em Configurações → Som e os temas em Personalizar → Temas. A proteção de sequência funciona sozinha.';

  @override
  String get signInToUpgrade =>
      'Entre na sua conta primeiro para comprar o VIP.';

  @override
  String get purchasePending => 'Finalizando a compra...';

  @override
  String get localDataOnly => 'Somente dados locais';

  @override
  String get privacyIntro =>
      'Esta política descreve como o Stillpoint trata os dados na versão atual.';

  @override
  String get privacyAccountsOptional =>
      'Criar uma conta é opcional. O Stillpoint funciona totalmente offline sem ela.';

  @override
  String get privacyLocalStorage =>
      'Sessões de timer e de foco, estatísticas, tema, idioma e configurações sempre ficam primeiro no dispositivo, com ou sem conta.';

  @override
  String get privacyDataStoredOnServer =>
      'Se você criar uma conta, o servidor armazena seu e-mail, uma senha com hash (nunca a senha em texto puro), seu histórico de sessões de timer e foco com as etiquetas das sessões e, somente se você comprar o VIP, o token da compra, o id do produto e o status do acesso.';

  @override
  String get privacyBackendSync =>
      'Com a conta conectada, as sessões são sincronizadas com nosso servidor para que seu histórico fique disponível em outro dispositivo. Isso só acontece depois que você cria uma conta ou entra explicitamente.';

  @override
  String get privacyAccountDeletion =>
      'Você pode excluir permanentemente sua conta e todos os dados dela no servidor a qualquer momento em Conta -> Excluir conta.';

  @override
  String get privacyVipPurchase =>
      'O Stillpoint oferece uma única compra opcional (VIP vitalício) pelo Google Play. O Google Play processa o pagamento diretamente: o Stillpoint nunca vê os dados do seu cartão. A compra é verificada nos servidores do Google Play antes de liberar o VIP. Não há assinaturas.';

  @override
  String get privacyNoAnalytics =>
      'O app não inclui análises nem relatórios de falhas.';

  @override
  String get privacyLocalDeviceApis =>
      'Som, vibração, manter a tela ligada, notificações, o widget da tela inicial e o sensor de movimento (para o modo virar) usam APIs locais do dispositivo. Os dados de movimento só são lidos durante uma sessão no modo virar (no Android também com a tela desligada, por um serviço em segundo plano que sempre mostra uma notificação), são processados no dispositivo e nunca são salvos nem enviados.';

  @override
  String get privacyFutureFeatures =>
      'Se análises ou relatórios de falhas forem adicionados algum dia, esta política será atualizada antes.';

  @override
  String get privacyNoSale => 'O app não vende dados pessoais.';

  @override
  String get privacyFutureUpdate =>
      'Você pode apagar os dados locais deste dispositivo limpando os dados do app ou desinstalando-o; isso é separado de excluir sua conta no servidor.';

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
  String get currentStreak => 'Sequência atual';

  @override
  String get bestStreak => 'Melhor sequência';

  @override
  String streakDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
      zero: '0 dias',
    );
    return '$_temp0';
  }

  @override
  String get dailyFocusTime => 'Tempo de foco diário (30 dias)';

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
  String get customTimeInvalid => 'Digite um número entre 1 e 1440.';

  @override
  String get history => 'Histórico';

  @override
  String get viewAll => 'Ver tudo';

  @override
  String get delete => 'Excluir';

  @override
  String get deleteAll => 'Excluir tudo';

  @override
  String get deleteSessionConfirmTitle => 'Excluir esta sessão?';

  @override
  String get deleteSessionConfirmMessage =>
      'A sessão será removida do seu histórico local. Não é possível desfazer.';

  @override
  String get deleteAllConfirmTitle => 'Excluir todas as sessões?';

  @override
  String get deleteAllConfirmMessage =>
      'Todo o histórico local de timer e foco será removido. Não é possível desfazer.';

  @override
  String get sessionDeleted => 'Sessão excluída';

  @override
  String get allSessionsDeleted => 'Todas as sessões excluídas';

  @override
  String get historyEmpty =>
      'Nenhuma sessão ainda. Sessões concluídas e interrompidas aparecem aqui.';

  @override
  String get historyFilterEmpty =>
      'Nenhuma sessão corresponde a esses filtros.';

  @override
  String get export => 'Exportar';

  @override
  String get import => 'Importar';

  @override
  String get exportSuccess => 'Sessões exportadas.';

  @override
  String get exportFailed => 'Falha ao exportar.';

  @override
  String get importConfirmTitle => 'Importar sessões?';

  @override
  String get importConfirmMessage =>
      'As sessões do arquivo escolhido serão adicionadas ao seu histórico local. Sessões já existentes (por id) são ignoradas.';

  @override
  String importSuccess(int imported, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported sessões importadas',
      one: '1 sessão importada',
      zero: 'Nenhuma sessão nova importada',
    );
    return '$_temp0, $skipped ignoradas.';
  }

  @override
  String get importFailed => 'Falha ao importar.';

  @override
  String get importCancelled => 'Importação cancelada.';

  @override
  String get addPreset => 'Adicionar predefinição';

  @override
  String get presetAlreadyExists => 'Essa predefinição já existe.';

  @override
  String get presetRemoved => 'Predefinição removida.';

  @override
  String get undo => 'Desfazer';

  @override
  String get resumeSessionTitle => 'Continuar sua sessão?';

  @override
  String get resumeSessionMessage =>
      'O Stillpoint encontrou uma sessão inacabada que não foi salva da última vez.';

  @override
  String get resumeAction => 'Continuar';

  @override
  String get discardAction => 'Descartar';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Senha';

  @override
  String get signIn => 'Entrar';

  @override
  String get createAccount => 'Criar conta';

  @override
  String get alreadyHaveAccount => 'Já tem uma conta? Entre';

  @override
  String get needAccount => 'Não tem conta? Crie uma';

  @override
  String signedInAs(String email) {
    return 'Conectado como $email';
  }

  @override
  String get signOut => 'Sair';

  @override
  String get accountSyncNote =>
      'A partir de agora, as sessões salvas serão sincronizadas com sua conta em todos os dispositivos.';

  @override
  String get deleteAccount => 'Excluir conta';

  @override
  String get deleteAccountConfirmTitle => 'Excluir sua conta?';

  @override
  String get deleteAccountConfirmMessage =>
      'Isso exclui permanentemente sua conta e todas as sessões armazenadas no servidor. O histórico local deste dispositivo não é afetado, a menos que você também o apague no Histórico. Digite sua senha para confirmar.';

  @override
  String get accountDeleted => 'Conta excluída.';

  @override
  String get notifTimerRunningTitle => 'Timer em andamento';

  @override
  String get notifFocusRunningTitle => 'Foco em andamento';

  @override
  String get notifBreakRunningTitle => 'Pausa em andamento';

  @override
  String get notifRunningBody => 'Toque para voltar ao Stillpoint';

  @override
  String notifBreakStartedTitle(int cycle, int total) {
    return 'Bloco de foco $cycle de $total concluído';
  }

  @override
  String get notifBreakStartedBody =>
      'Hora da pausa: levante-se, alongue-se, respire.';

  @override
  String notifFocusStartedTitle(int cycle, int total) {
    return 'Fim da pausa: bloco de foco $cycle de $total';
  }

  @override
  String get notifFocusStartedBody => 'Vire o celular para baixo e continue.';

  @override
  String get notifFinishedTitle => 'Sessão concluída';

  @override
  String get notifFinishedBody =>
      'Ótimo trabalho! Seu tempo de foco foi salvo.';

  @override
  String get reminderTitle => 'Hora de focar';

  @override
  String get reminderBody => 'Uma sessão curta hoje mantém o hábito.';

  @override
  String reminderGoalBody(int minutes) {
    return 'Meta de hoje: $minutes min de foco.';
  }

  @override
  String reminderStreakBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mantenha sua sequência de $days dias!',
      one: 'Mantenha sua sequência de 1 dia!',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSetting => 'Notificações da sessão';

  @override
  String get notificationsSettingSubtitle =>
      'Contagem regressiva e alertas com o app em segundo plano';

  @override
  String get exactAlarmsSetting => 'Alertas precisos';

  @override
  String get exactAlarmsOn => 'Os alertas chegam na hora certa';

  @override
  String get exactAlarmsOff =>
      'Permita para que a economia de bateria não atrase os alertas';

  @override
  String get exactAlarmDialogTitle => 'Alertas na hora certa';

  @override
  String get exactAlarmDialogBody =>
      'Para economizar bateria, o Android pode atrasar em vários minutos o alerta de fim da sessão. Permita «Alarmes e lembretes» para o Stillpoint tocar na hora.';

  @override
  String get allowAction => 'Permitir';

  @override
  String get notNowAction => 'Agora não';

  @override
  String get flipModeSetting => 'Vire para focar';

  @override
  String get flipModeSettingSubtitle =>
      'Começa com o celular virado para baixo e pausa se você o pegar';

  @override
  String get dailyGoalSetting => 'Meta diária';

  @override
  String get dailyGoalOff => 'Desligada';

  @override
  String get remindersSetting => 'Lembrete diário';

  @override
  String get reminderTimeSetting => 'Horário do lembrete';

  @override
  String get flipToStartTitle => 'Vire o celular para baixo';

  @override
  String get flipToStartBody =>
      'O timer começa assim que a tela ficar voltada para a mesa.';

  @override
  String get startWithoutFlip => 'Começar sem virar';

  @override
  String get phonePickedUpTitle => 'Celular levantado';

  @override
  String get phonePickedUpBody =>
      'O foco está pausado. Vire o celular para baixo de novo para continuar.';

  @override
  String interruptionsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count interrupções',
      one: '1 interrupção',
      zero: 'Sem interrupções',
    );
    return '$_temp0';
  }

  @override
  String goalProgress(int done, int goal) {
    return '$done de $goal min';
  }

  @override
  String get goalReached => 'Meta cumprida!';

  @override
  String goalRemaining(int minutes) {
    return 'Faltam $minutes min';
  }

  @override
  String focusedTodayValue(int minutes) {
    return '$minutes min de foco hoje';
  }

  @override
  String get setDailyGoal => 'Defina uma meta diária';

  @override
  String get tagLabel => 'Etiqueta';

  @override
  String get tagNone => 'Sem etiqueta';

  @override
  String get tagWork => 'Trabalho';

  @override
  String get tagStudy => 'Estudo';

  @override
  String get tagReading => 'Leitura';

  @override
  String get addTag => 'Nova etiqueta';

  @override
  String get tagNameHint => 'Nome da etiqueta';

  @override
  String get tagDuplicate => 'Essa etiqueta já existe';

  @override
  String get tagInvalid => 'Digite de 1 a 24 caracteres';

  @override
  String tagLimitReached(int limit) {
    return 'A versão gratuita permite até $limit etiquetas. O VIP remove o limite.';
  }

  @override
  String removeTagTitle(String name) {
    return 'Remover a etiqueta «$name»?';
  }

  @override
  String get removeTagMessage => 'As sessões anteriores mantêm a etiqueta.';

  @override
  String get removeAction => 'Remover';

  @override
  String get byTagTitle => 'Por etiqueta';

  @override
  String get achievementsTitle => 'Conquistas';

  @override
  String achievementUnlocked(String name) {
    return 'Conquista desbloqueada: $name';
  }

  @override
  String achievementsProgress(int unlocked, int total) {
    return '$unlocked de $total';
  }

  @override
  String get achFirstFocus => 'Primeiro foco';

  @override
  String get achFirstFocusDesc => 'Conclua sua primeira sessão';

  @override
  String get achSessions10 => 'Aquecendo';

  @override
  String get achSessions10Desc => 'Conclua 10 sessões';

  @override
  String get achSessions50 => 'Constância';

  @override
  String get achSessions50Desc => 'Conclua 50 sessões';

  @override
  String get achSessions100 => 'Centurião';

  @override
  String get achSessions100Desc => 'Conclua 100 sessões';

  @override
  String get achHours1 => 'Primeira hora';

  @override
  String get achHours1Desc => 'Acumule 1 hora de foco';

  @override
  String get achHours10 => 'Dez horas';

  @override
  String get achHours10Desc => 'Acumule 10 horas de foco';

  @override
  String get achHours50 => 'Mergulho profundo';

  @override
  String get achHours50Desc => 'Acumule 50 horas de foco';

  @override
  String get achHours100 => 'Mestre do foco';

  @override
  String get achHours100Desc => 'Acumule 100 horas de foco';

  @override
  String get achStreak3 => 'No ritmo';

  @override
  String get achStreak3Desc => 'Foque 3 dias seguidos';

  @override
  String get achStreak7 => 'Semana firme';

  @override
  String get achStreak7Desc => 'Foque 7 dias seguidos';

  @override
  String get achStreak30 => 'Imparável';

  @override
  String get achStreak30Desc => 'Foque 30 dias seguidos';

  @override
  String get achDeepWork => 'Trabalho profundo';

  @override
  String get achDeepWorkDesc => 'Conclua uma sessão de 60 minutos ou mais';

  @override
  String get achEarlyBird => 'Madrugador';

  @override
  String get achEarlyBirdDesc => 'Conclua uma sessão antes das 9h';

  @override
  String get achNightOwl => 'Coruja';

  @override
  String get achNightOwlDesc => 'Conclua uma sessão depois das 22h';

  @override
  String get achGoalWeek => 'Focado na meta';

  @override
  String get achGoalWeekDesc => 'Cumpra sua meta diária em 7 dias';

  @override
  String get shareWeek => 'Compartilhar minha semana';

  @override
  String get shareAction => 'Compartilhar';

  @override
  String get shareCardTitle => 'Minha semana de foco';

  @override
  String get shareCardFooter => 'Stillpoint · timer Pomodoro e de foco';

  @override
  String shareText(String hours) {
    return 'Minha semana de foco no Stillpoint: $hours. Experimente:';
  }

  @override
  String get shareFailed => 'Não foi possível compartilhar agora';

  @override
  String get forestNight => 'Noite na floresta';

  @override
  String get oceanDeep => 'Oceano profundo';

  @override
  String get soundSingingBowl => 'Taça tibetana';

  @override
  String get soundWoodBlock => 'Bloco de madeira';

  @override
  String get vipOnly => 'Disponível com VIP';

  @override
  String get vipBenefitThemes => '3 temas premium';

  @override
  String get vipBenefitSounds => '2 sons de conclusão extras';

  @override
  String get vipBenefitTags => 'Etiquetas de sessão ilimitadas';

  @override
  String widgetStart(int minutes) {
    return 'Iniciar $minutes min';
  }

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get vipPendingPayment =>
      'Pagamento pendente. O VIP será liberado quando o Google confirmar.';

  @override
  String get vipNotFound => 'Nenhuma compra VIP encontrada nesta conta Google.';

  @override
  String upgradeToVipPrice(String price) {
    return 'Desbloquear VIP · $price';
  }

  @override
  String get storeUnavailable =>
      'O Google Play não está disponível neste dispositivo.';

  @override
  String get vipUnavailable => 'O VIP ainda não está disponível.';

  @override
  String get vipOneTime => 'Compra única. Sem assinatura.';

  @override
  String get purchaseFailed => 'A compra não foi concluída.';

  @override
  String get modeCountdown => 'Timer';

  @override
  String get modeStopwatch => 'Cronômetro';

  @override
  String get modePomodoro => 'Pomodoro';

  @override
  String get modeInterval => 'Intervalos';

  @override
  String get modeMulti => 'Multitimer';

  @override
  String get modeScenario => 'Rotina';

  @override
  String get stageTimer => 'Timer';

  @override
  String get stagePrepare => 'Prepare-se';

  @override
  String get stageWork => 'Trabalho';

  @override
  String get stageRest => 'Descanso';

  @override
  String get stageLongRest => 'Pausa longa';

  @override
  String get stageCooldown => 'Desaquecimento';

  @override
  String get stageWarmUp => 'Aquecimento';

  @override
  String get stageLearn => 'Aprender';

  @override
  String get stageReview => 'Revisar';

  @override
  String get stageSet => 'Série';

  @override
  String get stageInhale => 'Inspire';

  @override
  String get stageHold => 'Segure';

  @override
  String get stageExhale => 'Expire';

  @override
  String get stageSettle => 'Acomode-se';

  @override
  String get stageMeditate => 'Medite';

  @override
  String get stageReturn => 'Volte';

  @override
  String get stageStretch => 'Alongamento';

  @override
  String get stagePlanDay => 'Planejar o dia';

  @override
  String get stageRead => 'Ler';

  @override
  String get stageRound => 'Rodada';

  @override
  String get categoryWork => 'Trabalho';

  @override
  String get categoryStudy => 'Estudo';

  @override
  String get categorySport => 'Esporte';

  @override
  String get categoryCooking => 'Cozinha';

  @override
  String get categoryRest => 'Descanso';

  @override
  String get categorySleep => 'Sono';

  @override
  String get categoryMeditation => 'Meditação';

  @override
  String get categoryGames => 'Jogos';

  @override
  String get categoryHome => 'Casa';

  @override
  String get categoryOther => 'Outro';

  @override
  String get statusReady => 'Pronto';

  @override
  String get statusRunning => 'Em andamento';

  @override
  String get statusPaused => 'Pausado';

  @override
  String get statusWaiting => 'Esperando você';

  @override
  String get statusFinished => 'Concluído';

  @override
  String get reasonCompleted => 'Concluído';

  @override
  String get reasonStopped => 'Parado antes';

  @override
  String get tplPomodoro => 'Pomodoro clássico';

  @override
  String get tplPomodoroDesc =>
      '4 × 25 min de trabalho com pausas de 5 min, depois 15 min';

  @override
  String get tplDeepWork => 'Trabalho profundo';

  @override
  String get tplDeepWorkDesc => '3 × 50 min de foco com pausas de 10 min';

  @override
  String get tplStudy => 'Sessão de estudo';

  @override
  String get tplStudyDesc => '3 blocos de 45 min e 15 min de revisão';

  @override
  String get tplHiit => 'HIIT';

  @override
  String get tplHiitDesc =>
      'Aquecimento, 10 rodadas de 40 s trabalho / 20 s descanso, desaquecimento';

  @override
  String get tplTabata => 'Tabata';

  @override
  String get tplTabataDesc => '8 rodadas de 20 s no máximo / 10 s descanso';

  @override
  String get tplStrength => 'Séries de força';

  @override
  String get tplStrengthDesc =>
      '5 séries com 90 s de descanso; espera você após cada série';

  @override
  String get tplEggs => 'Ovos cozidos';

  @override
  String get tplEggsDesc => 'Gema mole; aviso um minuto antes';

  @override
  String get tplTea => 'Chá';

  @override
  String get tplPasta => 'Massa';

  @override
  String get tplBreathing => 'Respiração quadrada';

  @override
  String get tplBreathingDesc =>
      'Inspire, segure, expire, segure — 4 s cada, 8 rodadas';

  @override
  String get tplMeditation => 'Meditação';

  @override
  String get tplMeditationDesc => '10 minutos com início e fim suaves';

  @override
  String get tplNap => 'Cochilo';

  @override
  String get tplNapDesc => '20 minutos para acordar renovado';

  @override
  String get tplSleep => 'Desacelerar';

  @override
  String get tplSleepDesc => '30 minutos para relaxar antes de dormir';

  @override
  String get tplMorning => 'Rotina matinal';

  @override
  String get tplMorningDesc => 'Alongar, planejar o dia, ler';

  @override
  String get tplGameRounds => 'Rodadas de jogo';

  @override
  String get tplGameRoundsDesc => '3 rodadas de 3 min; espera entre rodadas';

  @override
  String get tplCleaning => 'Arrumação rápida';

  @override
  String get tplCleaningDesc => '15 minutos de limpeza concentrada';

  @override
  String timeRemaining(String time) {
    return 'Faltam $time';
  }

  @override
  String elapsedTime(String time) {
    return '$time decorridos';
  }

  @override
  String get resetAction => 'Reiniciar';

  @override
  String get resetTimerTitle => 'Reiniciar este timer?';

  @override
  String get resetTimerMessage =>
      'Ele volta ao início. O tempo já passado é salvo no histórico.';

  @override
  String get finishAction => 'Encerrar';

  @override
  String get finishTimerTitle => 'Encerrar agora?';

  @override
  String get finishTimerMessage =>
      'O timer para e é salvo no histórico como parado antes.';

  @override
  String get nextAction => 'Próximo';

  @override
  String get repeatAction => 'Repetir';

  @override
  String get lapAction => 'Volta';

  @override
  String get minusMinute => '−1 min';

  @override
  String get plusMinute => '+1 min';

  @override
  String get plusFiveMinutes => '+5 min';

  @override
  String get skipStage => 'Pular';

  @override
  String get fullscreen => 'Tela cheia';

  @override
  String get exitFullscreen => 'Sair da tela cheia';

  @override
  String get holdToReset => 'Toque e segure para reiniciar';

  @override
  String pomodoroSessionOf(int current, int total) {
    return 'Sessão $current de $total';
  }

  @override
  String pomodoroDone(int count) {
    return '$count sessões concluídas';
  }

  @override
  String roundOf(int current, int total) {
    return 'Rodada $current de $total';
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
    return 'Próximo: $name, $duration';
  }

  @override
  String get overallProgress => 'Progresso geral';

  @override
  String totalLeft(String time) {
    return 'Faltam $time no total';
  }

  @override
  String lapNumber(int number) {
    return 'Volta $number';
  }

  @override
  String lapsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voltas',
      one: '1 volta',
    );
    return '$_temp0';
  }

  @override
  String get lapTime => 'Volta';

  @override
  String get lapTotal => 'Total';

  @override
  String get lapDiff => 'Diferença';

  @override
  String get lapBest => 'Melhor';

  @override
  String get lapWorst => 'Mais lenta';

  @override
  String get lapAverage => 'Média';

  @override
  String get noLapsYet => 'Toque em Volta para registrar parciais.';

  @override
  String get sortByNumber => 'Ordenar por número';

  @override
  String get sortByLapTime => 'Ordenar por tempo de volta';

  @override
  String get copyAction => 'Copiar';

  @override
  String get copied => 'Copiado';

  @override
  String get renameAction => 'Renomear';

  @override
  String get timerNameHint => 'Nome (opcional)';

  @override
  String get save => 'Salvar';

  @override
  String get ok => 'OK';

  @override
  String get timerGone => 'Este timer não está mais em execução.';

  @override
  String get tooManyTimers => 'Timers demais. Remova primeiro os concluídos.';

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
  String get decrease => 'Diminuir';

  @override
  String get tapToType => 'Toque para digitar uma duração';

  @override
  String get enterDuration => 'Digite a duração';

  @override
  String get typeDigits => 'Digite os números';

  @override
  String get keypadHint => 'Os dígitos entram pela direita: 1 5 3 0 = 15:30';

  @override
  String get clearAction => 'Limpar';

  @override
  String get deleteDigit => 'Apagar dígito';

  @override
  String timerDoneTitle(String name) {
    return '$name terminou';
  }

  @override
  String get timerDoneBody => 'Abra o app para repetir, estender ou fechar.';

  @override
  String stageEndedTitle(String name) {
    return '$name: etapa encerrada';
  }

  @override
  String get stageWaitingBody => 'Toque em Próximo no app para continuar.';

  @override
  String get nextStageStarted => 'A próxima etapa começou';

  @override
  String get packMinimal => 'Minimalista';

  @override
  String get packDigital => 'Digital';

  @override
  String get packSoft => 'Suave';

  @override
  String get packSport => 'Esportivo';

  @override
  String get eventStart => 'Início';

  @override
  String get eventWarning => 'Aviso antes do fim';

  @override
  String get eventLastSeconds => 'Últimos 3 segundos';

  @override
  String get eventFinish => 'Fim';

  @override
  String get eventWorkStart => 'Começa o trabalho';

  @override
  String get eventRestStart => 'Começa o descanso';

  @override
  String get ringThin => 'Fino';

  @override
  String get ringThick => 'Grosso';

  @override
  String get ringDouble => 'Duplo';

  @override
  String get ringMinimal => 'Mínimo';

  @override
  String get ringGlow => 'Brilho';

  @override
  String get timersTab => 'Timers';

  @override
  String get activeSessionsAction => 'Timers ativos';

  @override
  String get libraryAction => 'Biblioteca';

  @override
  String get historyStatsAction => 'Histórico e estatísticas';

  @override
  String get timerSettingsAction => 'Configurações de timers';

  @override
  String get importExportAction => 'Importar / exportar';

  @override
  String get newTimerAction => 'Novo timer';

  @override
  String get quickPresetsTitle => 'Predefinições rápidas';

  @override
  String get editPresetsAction => 'Editar';

  @override
  String get addPresetAction => 'Adicionar predefinição';

  @override
  String get presetLabelHint => 'Rótulo (opcional)';

  @override
  String get presetLimitReached => 'Você pode guardar até 30 predefinições.';

  @override
  String get suggestedTitle => 'Para você';

  @override
  String suggestionReason(int count) {
    return 'Iniciado $count vezes';
  }

  @override
  String get suggestionsExplain =>
      'As sugestões vêm apenas dos timers que você inicia aqui e ficam neste aparelho.';

  @override
  String get nameLabel => 'Nome';

  @override
  String get categoryLabel => 'Categoria';

  @override
  String get repeatLabel => 'Repetir';

  @override
  String get repeatOnce => 'Uma vez';

  @override
  String repeatTimes(int count) {
    return '$count vezes';
  }

  @override
  String get repeatForever => 'Até parar';

  @override
  String get warningsLabel => 'Avisar antes do fim';

  @override
  String get customWarning => 'Personalizado…';

  @override
  String get setDurationFirst => 'Defina uma duração primeiro.';

  @override
  String get pomodoroWorkLabel => 'Trabalho';

  @override
  String get pomodoroShortLabel => 'Pausa curta';

  @override
  String get pomodoroLongLabel => 'Pausa longa';

  @override
  String get pomodoroBeforeLongLabel => 'Sessões antes da pausa longa';

  @override
  String get pomodoroCyclesLabel => 'Ciclos';

  @override
  String get autoStartNextLabel => 'Iniciar a próxima etapa automaticamente';

  @override
  String get projectLabel => 'Projeto';

  @override
  String get taskLabel => 'Tarefa atual';

  @override
  String todayWork(String duration) {
    return 'Hoje: $duration de trabalho';
  }

  @override
  String get skipBreakAction => 'Pular pausa';

  @override
  String get endCycleAction => 'Encerrar ciclo';

  @override
  String get workoutsTitle => 'Treinos';

  @override
  String get newWorkoutAction => 'Novo treino';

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
  String get foreverLabel => 'repete até parar';

  @override
  String get multiEmpty =>
      'Nenhum timer ainda. Adicione vários para rodarem lado a lado — cada um é independente.';

  @override
  String get addTimerAction => 'Adicionar timer';

  @override
  String get searchTimersHint => 'Buscar timers';

  @override
  String get pauseAllAction => 'Pausar todos';

  @override
  String get colorLabel => 'Cor';

  @override
  String get showAllTimers => 'Voltar à configuração';

  @override
  String get currentTimerTitle => 'Timer atual';

  @override
  String otherRunningCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mais $count timers em andamento',
      one: 'Mais 1 timer em andamento',
    );
    return '$_temp0';
  }

  @override
  String get activeSessionsTitle => 'Timers ativos';

  @override
  String get noActiveTimers => 'Nada em andamento agora.';

  @override
  String nextToFinish(String name, String time) {
    return 'O próximo a terminar: $name em $time';
  }

  @override
  String activeSummary(int running, int paused) {
    return '$running em andamento · $paused pausados';
  }

  @override
  String get sortByEndTime => 'Ordenar pelo fim';

  @override
  String get groupByCategory => 'Agrupar por categoria';

  @override
  String get clearFinishedAction => 'Remover concluídos';

  @override
  String get libraryTitle => 'Biblioteca';

  @override
  String get templatesTitle => 'Modelos';

  @override
  String get myProgramsTitle => 'Meus programas';

  @override
  String get favoritesTitle => 'Favoritos';

  @override
  String get allFilter => 'Todos';

  @override
  String get searchProgramsHint => 'Buscar pelo nome';

  @override
  String get newProgramAction => 'Novo programa';

  @override
  String get editAction => 'Editar';

  @override
  String get duplicateAction => 'Duplicar';

  @override
  String deleteProgramTitle(String name) {
    return 'Excluir “$name”?';
  }

  @override
  String get deleteProgramMessage =>
      'Timers já iniciados a partir dele continuam.';

  @override
  String get addFavoriteAction => 'Adicionar aos favoritos';

  @override
  String get removeFavoriteAction => 'Remover dos favoritos';

  @override
  String copyName(String name) {
    return '$name (cópia)';
  }

  @override
  String get emptyLibrary => 'Nada encontrado. Tente outra busca ou categoria.';

  @override
  String get saveAsProgramAction => 'Salvar como programa';

  @override
  String get programSaved => 'Salvo na sua biblioteca';

  @override
  String get moveAction => 'Mudar categoria';

  @override
  String get editorNewTitle => 'Novo programa';

  @override
  String get editorEditTitle => 'Editar programa';

  @override
  String get descriptionLabel => 'Descrição';

  @override
  String get iconLabel => 'Ícone';

  @override
  String get typeLabel => 'Tipo';

  @override
  String get addBlockAction => 'Adicionar bloco';

  @override
  String get addStageAction => 'Adicionar etapa';

  @override
  String blockTitle(int number) {
    return 'Bloco $number';
  }

  @override
  String get blockRepeatLabel => 'Repetir bloco';

  @override
  String get stageNameHint => 'Nome da etapa (opcional)';

  @override
  String get programRepeatLabel => 'Repetir o programa inteiro';

  @override
  String get autoAdvanceLabel => 'Continuar automaticamente';

  @override
  String get autoAdvanceHint => 'Desligado: espera você no fim de cada etapa.';

  @override
  String get previewTitle => 'Prévia';

  @override
  String totalDurationLabel(String duration) {
    return 'Total: $duration';
  }

  @override
  String get nameRequired => 'Dê um nome.';

  @override
  String get discardChangesTitle => 'Descartar alterações?';

  @override
  String get removeStageAction => 'Remover etapa';

  @override
  String get removeBlockAction => 'Remover bloco';

  @override
  String get moveUpAction => 'Mover para cima';

  @override
  String get moveDownAction => 'Mover para baixo';

  @override
  String get startNowAction => 'Começar agora';

  @override
  String get editorIntro =>
      'Um programa é uma lista de etapas. Agrupe etapas em um bloco para repeti-las, por ex. 40 s trabalho + 20 s descanso × 10.';

  @override
  String timerFinishedTitle(String name) {
    return '$name concluído';
  }

  @override
  String get howDidItGo => 'Como foi? (opcional, só para você)';

  @override
  String get noteHint => 'Adicionar uma nota';

  @override
  String get closeAction => 'Fechar';

  @override
  String rateValue(int rating) {
    return '$rating de 5';
  }

  @override
  String get activityTitle => 'Histórico de timers';

  @override
  String get overviewTab => 'Visão geral';

  @override
  String get historyTab => 'Histórico';

  @override
  String get totalTimeLabel => 'Tempo total';

  @override
  String get completedLabel => 'Concluídos';

  @override
  String get stoppedLabel => 'Parados antes';

  @override
  String get averageLabel => 'Média';

  @override
  String get longestLabel => 'Mais longo';

  @override
  String get byModeTitle => 'Por modo';

  @override
  String get byCategoryTitle => 'Por categoria';

  @override
  String get dailyTitle => '14 dias';

  @override
  String get weeklyTitle => '8 semanas';

  @override
  String get monthlyTitle => '6 meses';

  @override
  String get periodCompareTitle => 'Esta semana x semana passada';

  @override
  String get topProgramsTitle => 'Mais usados';

  @override
  String get noActivityYet =>
      'Nada aqui ainda. Timers concluídos e parados aparecem aqui.';

  @override
  String get completedFilter => 'Concluídos';

  @override
  String get stoppedFilter => 'Parados';

  @override
  String get newestSort => 'Mais recentes';

  @override
  String get longestSort => 'Mais longos';

  @override
  String get searchHistoryHint => 'Buscar no histórico';

  @override
  String get deleteEntryTitle => 'Excluir este registro?';

  @override
  String get clearActivityTitle => 'Excluir todo o histórico de timers?';

  @override
  String get clearActivityMessage =>
      'Todos os registros do histórico de timers serão removidos deste aparelho. Sessões de foco não são afetadas.';

  @override
  String get plannedLabel => 'Planejado';

  @override
  String get actualLabel => 'Real';

  @override
  String get startedLabel => 'Início';

  @override
  String get endedLabel => 'Fim';

  @override
  String get resultLabel => 'Resultado';

  @override
  String get stagesLabel => 'Etapas';

  @override
  String get workTimeLabel => 'Tempo de trabalho';

  @override
  String get exportCsvAction => 'Exportar CSV';

  @override
  String get ratingLabel => 'Sua avaliação';

  @override
  String get noteLabel => 'Nota';

  @override
  String changeUp(int percent) {
    return '+$percent% em relação à semana passada';
  }

  @override
  String changeDown(int percent) {
    return '−$percent% em relação à semana passada';
  }

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessões',
      one: '1 sessão',
    );
    return '$_temp0';
  }

  @override
  String skippedEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros não puderam ser lidos e foram ignorados.',
      one: '1 registro não pôde ser lido e foi ignorado.',
    );
    return '$_temp0';
  }

  @override
  String get soundsSection => 'Sons';

  @override
  String get soundPackLabel => 'Conjunto de sons';

  @override
  String get volumeLabel => 'Volume';

  @override
  String get previewAction => 'Ouvir';

  @override
  String get vibrationSection => 'Vibração';

  @override
  String get appearanceSection => 'Aparência';

  @override
  String get ringStyleLabel => 'Barra de progresso';

  @override
  String get ringThicknessLabel => 'Espessura da barra';

  @override
  String get digitSizeLabel => 'Tamanho dos dígitos';

  @override
  String get showHundredthsLabel => 'Centésimos no cronômetro';

  @override
  String get reduceMotionLabel => 'Reduzir movimento';

  @override
  String get suggestionsSection => 'Sugestões';

  @override
  String get smartSuggestionsLabel =>
      'Sugerir timers que você usa com frequência';

  @override
  String get clearSuggestionsAction => 'Limpar histórico de sugestões';

  @override
  String get dataSection => 'Dados';

  @override
  String get resetToolkitSettings => 'Redefinir configurações de timers';

  @override
  String get resetToolkitMessage =>
      'Sons, predefinições e aparência voltam ao padrão. Histórico e programas são mantidos.';

  @override
  String get deleteActivityAction => 'Excluir histórico de timers';

  @override
  String get soundSystemNote =>
      'Os sons seguem o volume do celular e os modos silencioso / Não perturbe.';

  @override
  String get vipPackNote =>
      'Os conjuntos Suave e Esportivo fazem parte do VIP.';

  @override
  String get exportWhatTitle => 'O que exportar';

  @override
  String get exportEverything => 'Tudo';

  @override
  String get exportSettingsOnly => 'Configurações';

  @override
  String get exportPresetsOnly => 'Predefinições rápidas';

  @override
  String get exportProgramsOnly => 'Programas';

  @override
  String get exportHistoryOnly => 'Histórico';

  @override
  String get exportPeriodLabel => 'Período do histórico';

  @override
  String get periodAll => 'Todo o período';

  @override
  String get periodLast30 => 'Últimos 30 dias';

  @override
  String get periodLast7 => 'Últimos 7 dias';

  @override
  String get exportSaved => 'Salvo.';

  @override
  String get importPreviewTitle => 'Importar este arquivo?';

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
      other: '$count registros de histórico',
      one: '1 registro de histórico',
    );
    return '$_temp0';
  }

  @override
  String get importPreviewSettings =>
      'Configurações de timers e predefinições (substituem as atuais)';

  @override
  String importPreviewInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens são inválidos e serão ignorados',
      one: '1 item é inválido e será ignorado',
    );
    return '$_temp0';
  }

  @override
  String importDone(int added, int skipped) {
    return 'Importados: $added, ignorados: $skipped.';
  }

  @override
  String get importInvalidFile =>
      'Este arquivo não é uma exportação de timers do Stillpoint ou está danificado.';

  @override
  String get importAction => 'Importar';

  @override
  String get nothingToImport => 'Não há nada para importar neste arquivo.';

  @override
  String get themeMidnight => 'Meia-noite';

  @override
  String get themeAmoled => 'Preto AMOLED';

  @override
  String get themeViolet => 'Violeta';

  @override
  String get themeMono => 'Monocromático';

  @override
  String get themeMint => 'Menta';

  @override
  String get moreOptions => 'Mais opções';

  @override
  String get restoreDefaultsAction => 'Restaurar padrões';

  @override
  String get themeSystem => 'Como o sistema';

  @override
  String get themeSystemHint =>
      'Paleta Signal, clara ou escura como o seu dispositivo';

  @override
  String endsAt(String time) {
    return 'Termina às $time';
  }

  @override
  String get moreActions => 'Mais';

  @override
  String get stopAction => 'Parar';

  @override
  String get settingsSectionTimer => 'Timer';

  @override
  String get settingsSectionSound => 'Som e vibração';

  @override
  String get settingsSectionNotifications => 'Notificações';

  @override
  String get settingsSectionAppearance => 'Aparência';

  @override
  String get settingsSectionAbout => 'Sobre';

  @override
  String get timerSettingsHint =>
      'Barra de progresso, dígitos, sons por evento, dados';

  @override
  String get tapToShowControls => 'Toque para mostrar os controles';

  @override
  String get soundBloom => 'Florescer';

  @override
  String get packSignal => 'Sinal';

  @override
  String get finishSoundLabel => 'Som de término';

  @override
  String get stageSoundsLabel => 'Sons das etapas';

  @override
  String get stageSoundsHint => 'Início, próxima etapa, últimos segundos';

  @override
  String get perEventSoundsLabel => 'Sons por evento';

  @override
  String get strictModeSetting => 'Modo rigoroso';

  @override
  String strictModeSettingSubtitle(int seconds) {
    return 'Se pegar o celular por mais de $seconds s, a sessão falha e o tempo não conta';
  }

  @override
  String strictGraceTitle(int seconds) {
    return 'Coloque de volta: $seconds s';
  }

  @override
  String get strictGraceBody =>
      'Vire o celular para baixo de novo ou a sessão falha e o tempo de foco é perdido.';

  @override
  String get strictGiveUp => 'Desistir';

  @override
  String get strictFailedTitle => 'Sessão falhou';

  @override
  String get strictFailedBody =>
      'O celular ficou tempo demais na sua mão. Esse tempo não conta nas estatísticas nem na sequência.';

  @override
  String get reasonFailed => 'Falhou (modo rigoroso)';

  @override
  String get ambientSoundLabel => 'Som de foco';

  @override
  String get ambientSoundHint =>
      'Toca durante o foco e pausa nos intervalos. Mistura com a sua música.';

  @override
  String get ambientOff => 'Desligado';

  @override
  String get ambientRain => 'Chuva';

  @override
  String get ambientWaves => 'Ondas';

  @override
  String get ambientFireplace => 'Lareira';

  @override
  String get ambientBrownNoise => 'Ruído marrom';

  @override
  String get ambientPinkNoise => 'Ruído rosa';

  @override
  String get yearHeatmapTitle => 'Seu ano';

  @override
  String get yearHeatmapHint =>
      'Cada quadrado é um dia; quanto mais forte a cor, mais foco. Os dias roxos foram salvos pela proteção de sequência.';

  @override
  String get yearHeatmapLocked =>
      'VIP: um ano de foco num relance, relatório mensal e proteção de sequência.';

  @override
  String get exportReport => 'Relatório mensal (CSV)';

  @override
  String get reportFailed => 'Não foi possível criar o relatório.';

  @override
  String get streakProtected => 'A proteção de sequência salvou um dia perdido';

  @override
  String get vipBenefitStats => 'Mapa do ano e relatório mensal';

  @override
  String get vipBenefitAmbient => 'Sons de foco: chuva, ondas, lareira, ruído';

  @override
  String get vipBenefitFreeze =>
      'Proteção de sequência: um dia perdido por semana é perdoado';

  @override
  String flipStartingIn(int seconds) {
    return 'Começa em $seconds…';
  }

  @override
  String pickupsCount(int count) {
    return 'Levantadas: $count';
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
      other: 'Celular levantado $countString vezes',
      one: 'Celular levantado uma vez',
      zero: 'Celular nunca levantado',
    );
    return '$_temp0';
  }

  @override
  String get strictModeBadge => 'Modo estrito';

  @override
  String get restartSession => 'Começar de novo';

  @override
  String get flipIntroTitle1 => 'Vire o celular com a tela para baixo';

  @override
  String get flipIntroBody1 =>
      'O timer só corre enquanto a tela está virada para a mesa. Experimente agora.';

  @override
  String get flipIntroSensorWaiting => 'Aguardando a virada…';

  @override
  String get flipIntroSensorOk =>
      'O sensor funciona: o celular está com a tela para baixo';

  @override
  String get flipIntroNoSensor =>
      'O sensor não responde (uma capa tipo carteira pode bloqueá-lo). Você ainda pode iniciar sessões manualmente.';

  @override
  String get flipIntroTitle2 => 'Levantou, o foco pausa';

  @override
  String get flipIntroBody2 =>
      'Cada vez que você levanta o celular, o timer pausa e isso é contado. Vire de volta e ele continua.';

  @override
  String get flipIntroTitle3 => 'O que conta';

  @override
  String get flipIntroBody3 =>
      'Só o tempo com a tela para baixo vai para as estatísticas e a sequência. Pausas não exigem virar. No modo estrito você tem 10 segundos para devolver o celular, ou a sessão falha.';

  @override
  String get flipIntroDone => 'Entendi';

  @override
  String get flipIntroSkip => 'Pular';

  @override
  String get flipIntroSetting => 'Como funciona a virada';

  @override
  String get flipIntroSettingSubtitle => 'Um tour rápido com teste do sensor';

  @override
  String get breakNoFlip => 'Descanse: pode usar o celular';
}
