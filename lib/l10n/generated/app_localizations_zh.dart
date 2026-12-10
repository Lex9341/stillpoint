// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Stillpoint';

  @override
  String get home => '首页';

  @override
  String get focus => '专注';

  @override
  String get stats => '统计';

  @override
  String get statsLoadFailed => '无法加载统计数据。';

  @override
  String get account => '账户';

  @override
  String get themes => '主题';

  @override
  String get settings => '设置';

  @override
  String get start => '开始';

  @override
  String get pause => '暂停';

  @override
  String get resume => '继续';

  @override
  String get clear => '停止并保存';

  @override
  String get done => '完成';

  @override
  String get today => '今天';

  @override
  String get week => '最近 7 天';

  @override
  String get month => '本月';

  @override
  String get allTime => '累计';

  @override
  String get recentSessions => '最近的会话';

  @override
  String get latestSessions => '最新会话';

  @override
  String get partial => '未完成';

  @override
  String get finished => '已完成';

  @override
  String get completed => '已完成';

  @override
  String get freePlan => '免费版';

  @override
  String get free => '免费';

  @override
  String get vip => 'VIP';

  @override
  String get sound => '声音';

  @override
  String get testSound => '试听声音';

  @override
  String get soundSoftBell => '柔和铃声';

  @override
  String get soundDigitalPing => '电子提示音';

  @override
  String get soundCalmChime => '宁静风铃';

  @override
  String get soundSilent => '静音';

  @override
  String get vibration => '振动';

  @override
  String get keepScreenAwake => '保持屏幕常亮';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get language => '语言';

  @override
  String get systemDefault => '跟随系统';

  @override
  String get english => 'English';

  @override
  String get russian => 'Русский';

  @override
  String get timer => '计时器';

  @override
  String get breakLabel => '休息';

  @override
  String get cycles => '循环';

  @override
  String get chooseTimeDescription => '选择一个时长，全神贯注地投入。';

  @override
  String get custom => '自定义';

  @override
  String get customTime => '自定义时长';

  @override
  String get minutesInput => '分钟';

  @override
  String get cancel => '取消';

  @override
  String get set => '确定';

  @override
  String get completedTimeEmpty => '你完成的时长会显示在这里。';

  @override
  String get focusDescription => '番茄钟循环：专注一段时间，然后短暂休息。';

  @override
  String get sessionPlan => '会话计划';

  @override
  String cycleProgress(int current, int total) {
    return '第 $current / $total 个循环';
  }

  @override
  String get sessionComplete => '会话完成';

  @override
  String get focusComplete => '专注完成';

  @override
  String get statsDescription => '时间如实记录，不多也不少。';

  @override
  String get bestDay => '最佳一天';

  @override
  String bestDayWithDate(String date) {
    return '最佳一天 · $date';
  }

  @override
  String get averagePerActiveDay => '活跃日平均';

  @override
  String get sessions => '会话';

  @override
  String get partialSessions => '未完成会话';

  @override
  String get noSessionsYet => '还没有会话。';

  @override
  String get flipFocusUser => 'Stillpoint 用户';

  @override
  String get personalize => '个性化';

  @override
  String get darkGrey => '深灰';

  @override
  String get softLight => '柔光';

  @override
  String get cleanGrey => '素灰';

  @override
  String get amberGold => '琥珀金';

  @override
  String get vipThemeCollection => 'Stillpoint VIP';

  @override
  String get upgradeToVip => '解锁 VIP';

  @override
  String get vipUnlocked => '已解锁 VIP';

  @override
  String get vipDescriptionReal => '一次性购买。解锁详细统计、专注背景音、连续天数保护、高级主题、额外提示音和无限标签。';

  @override
  String get vipUnlockedDescription =>
      '年度热力图和报告在“统计”中，专注背景音在“设置 → 声音”中，主题在“个性化 → 主题”中。连续天数保护自动生效。';

  @override
  String get signInToUpgrade => '请先登录账户再购买 VIP。';

  @override
  String get purchasePending => '正在完成购买...';

  @override
  String get localDataOnly => '仅本地数据';

  @override
  String get privacyIntro => '本政策说明 Stillpoint 当前版本如何处理数据。';

  @override
  String get privacyAccountsOptional => '创建账户是可选的。没有账户，Stillpoint 也能完全离线使用。';

  @override
  String get privacyLocalStorage => '无论是否有账户，计时器会话、专注会话、统计、主题、语言和设置始终首先保存在设备上。';

  @override
  String get privacyDataStoredOnServer =>
      '如果你创建账户，服务器会保存你的电子邮箱地址、经过哈希处理的密码（绝不保存明文密码）、带标签的计时器和专注会话历史，以及仅在购买 VIP 时保存的购买令牌、产品 ID 和权益状态。';

  @override
  String get privacyBackendSync =>
      '登录后，会话会同步到我们的服务器，以便在其他设备上也能查看历史记录。这只会在你主动创建账户或登录后发生。';

  @override
  String get privacyAccountDeletion => '你可以随时在 账户 -> 删除账户 中永久删除账户及其在服务器上的全部数据。';

  @override
  String get privacyVipPurchase =>
      'Stillpoint 通过 Google Play 提供一项可选的一次性购买（终身 VIP）。付款由 Google Play 直接处理，Stillpoint 永远看不到你的卡片信息。解锁 VIP 前会通过 Google Play 服务器验证购买。不提供订阅。';

  @override
  String get privacyNoAnalytics => '应用不包含数据分析或崩溃报告。';

  @override
  String get privacyLocalDeviceApis =>
      '声音、振动、屏幕常亮、通知、桌面小部件和运动传感器（用于翻转模式）使用设备本地 API。运动数据只在翻转模式的专注期间读取（在 Android 上熄屏时也会读取，由始终显示通知的后台服务完成），在设备上处理，绝不会被保存或发送。';

  @override
  String get privacyFutureFeatures => '如果将来加入数据分析或崩溃报告，会先更新本政策。';

  @override
  String get privacyNoSale => '应用不出售个人数据。';

  @override
  String get privacyFutureUpdate =>
      '你可以通过清除应用数据或卸载应用来删除本设备上的本地数据；这与删除服务器上的账户是分开的。';

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分钟',
    );
    return '$_temp0';
  }

  @override
  String get currentStreak => '当前连续天数';

  @override
  String get bestStreak => '最长连续天数';

  @override
  String streakDaysValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String get dailyFocusTime => '每日专注时长（30 天）';

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 小时',
    );
    return '$_temp0';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours 小时 $minutes 分钟';
  }

  @override
  String minutesValue(int count) {
    return '$count 分钟';
  }

  @override
  String get customTimeInvalid => '请输入 1 到 1440 之间的数字。';

  @override
  String get history => '历史';

  @override
  String get viewAll => '查看全部';

  @override
  String get delete => '删除';

  @override
  String get deleteAll => '全部删除';

  @override
  String get deleteSessionConfirmTitle => '删除这个会话？';

  @override
  String get deleteSessionConfirmMessage => '该会话将从本地历史中移除，且无法撤销。';

  @override
  String get deleteAllConfirmTitle => '删除所有会话？';

  @override
  String get deleteAllConfirmMessage => '所有本地计时器和专注历史都将被移除，且无法撤销。';

  @override
  String get sessionDeleted => '会话已删除';

  @override
  String get allSessionsDeleted => '所有会话已删除';

  @override
  String get historyEmpty => '还没有会话。完成和停止的会话会显示在这里。';

  @override
  String get historyFilterEmpty => '没有符合筛选条件的会话。';

  @override
  String get export => '导出';

  @override
  String get import => '导入';

  @override
  String get exportSuccess => '会话已导出。';

  @override
  String get exportFailed => '导出失败。';

  @override
  String get importConfirmTitle => '导入会话？';

  @override
  String get importConfirmMessage => '所选文件中的会话将添加到本地历史。已存在的会话（按 ID）会被跳过。';

  @override
  String importSuccess(int imported, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '已导入 $imported 个会话',
      zero: '没有导入新会话',
    );
    return '$_temp0，跳过 $skipped 个。';
  }

  @override
  String get importFailed => '导入失败。';

  @override
  String get importCancelled => '导入已取消。';

  @override
  String get addPreset => '添加预设';

  @override
  String get presetAlreadyExists => '该预设已存在。';

  @override
  String get presetRemoved => '预设已移除。';

  @override
  String get undo => '撤销';

  @override
  String get resumeSessionTitle => '继续你的会话？';

  @override
  String get resumeSessionMessage => 'Stillpoint 发现一个上次未保存的未完成会话。';

  @override
  String get resumeAction => '继续';

  @override
  String get discardAction => '放弃';

  @override
  String get email => '电子邮箱';

  @override
  String get password => '密码';

  @override
  String get signIn => '登录';

  @override
  String get createAccount => '创建账户';

  @override
  String get alreadyHaveAccount => '已有账户？登录';

  @override
  String get needAccount => '还没有账户？立即创建';

  @override
  String signedInAs(String email) {
    return '已登录：$email';
  }

  @override
  String get signOut => '退出登录';

  @override
  String get accountSyncNote => '从现在起保存的会话会在你的所有设备间同步到账户。';

  @override
  String get deleteAccount => '删除账户';

  @override
  String get deleteAccountConfirmTitle => '删除你的账户？';

  @override
  String get deleteAccountConfirmMessage =>
      '这将永久删除你的账户以及服务器上保存的所有会话。除非你也在历史中清除，否则本设备上的本地历史不受影响。请输入密码以确认。';

  @override
  String get accountDeleted => '账户已删除。';

  @override
  String get notifTimerRunningTitle => '计时器运行中';

  @override
  String get notifFocusRunningTitle => '专注中';

  @override
  String get notifBreakRunningTitle => '休息中';

  @override
  String get notifRunningBody => '点按返回 Stillpoint';

  @override
  String notifBreakStartedTitle(int cycle, int total) {
    return '第 $cycle / $total 个专注段已完成';
  }

  @override
  String get notifBreakStartedBody => '休息时间：站起来，伸展一下，深呼吸。';

  @override
  String notifFocusStartedTitle(int cycle, int total) {
    return '休息结束：第 $cycle / $total 个专注段';
  }

  @override
  String get notifFocusStartedBody => '把手机屏幕朝下放好，继续专注。';

  @override
  String get notifFinishedTitle => '会话完成';

  @override
  String get notifFinishedBody => '干得好！你的专注时长已保存。';

  @override
  String get reminderTitle => '该专注了';

  @override
  String get reminderBody => '今天来一个短短的专注会话，保持好习惯。';

  @override
  String reminderGoalBody(int minutes) {
    return '今日目标：专注 $minutes 分钟。';
  }

  @override
  String reminderStreakBody(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '别中断你连续 $days 天的记录！',
    );
    return '$_temp0';
  }

  @override
  String get notificationsSetting => '会话通知';

  @override
  String get notificationsSettingSubtitle => '应用在后台时显示倒计时和提醒';

  @override
  String get exactAlarmsSetting => '精准提醒';

  @override
  String get exactAlarmsOn => '提醒准时送达';

  @override
  String get exactAlarmsOff => '允许后，省电模式不会延迟提醒';

  @override
  String get exactAlarmDialogTitle => '准时收到提醒';

  @override
  String get exactAlarmDialogBody =>
      '为了省电，Android 可能会把会话结束提醒推迟几分钟。请允许 Stillpoint 使用“闹钟和提醒”，让它准时响起。';

  @override
  String get allowAction => '允许';

  @override
  String get notNowAction => '暂不';

  @override
  String get flipModeSetting => '翻转即专注';

  @override
  String get flipModeSettingSubtitle => '手机屏幕朝下时开始，拿起时暂停';

  @override
  String get dailyGoalSetting => '每日目标';

  @override
  String get dailyGoalOff => '关闭';

  @override
  String get remindersSetting => '每日提醒';

  @override
  String get reminderTimeSetting => '提醒时间';

  @override
  String get flipToStartTitle => '把手机屏幕朝下放';

  @override
  String get flipToStartBody => '屏幕一朝向桌面，计时就会开始。';

  @override
  String get startWithoutFlip => '不翻转直接开始';

  @override
  String get phonePickedUpTitle => '手机被拿起';

  @override
  String get phonePickedUpBody => '专注已暂停。把手机重新屏幕朝下放即可继续。';

  @override
  String interruptionsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '中断 $count 次',
      zero: '没有中断',
    );
    return '$_temp0';
  }

  @override
  String goalProgress(int done, int goal) {
    return '$done / $goal 分钟';
  }

  @override
  String get goalReached => '目标达成！';

  @override
  String goalRemaining(int minutes) {
    return '还差 $minutes 分钟';
  }

  @override
  String focusedTodayValue(int minutes) {
    return '今天已专注 $minutes 分钟';
  }

  @override
  String get setDailyGoal => '设置每日目标';

  @override
  String get tagLabel => '标签';

  @override
  String get tagNone => '无标签';

  @override
  String get tagWork => '工作';

  @override
  String get tagStudy => '学习';

  @override
  String get tagReading => '阅读';

  @override
  String get addTag => '新标签';

  @override
  String get tagNameHint => '标签名称';

  @override
  String get tagDuplicate => '该标签已存在';

  @override
  String get tagInvalid => '请输入 1 到 24 个字符';

  @override
  String tagLimitReached(int limit) {
    return '免费版最多 $limit 个标签。VIP 无数量限制。';
  }

  @override
  String removeTagTitle(String name) {
    return '删除标签“$name”？';
  }

  @override
  String get removeTagMessage => '之前的会话会保留它们的标签。';

  @override
  String get removeAction => '删除';

  @override
  String get byTagTitle => '按标签';

  @override
  String get achievementsTitle => '成就';

  @override
  String achievementUnlocked(String name) {
    return '解锁成就：$name';
  }

  @override
  String achievementsProgress(int unlocked, int total) {
    return '$unlocked / $total';
  }

  @override
  String get achFirstFocus => '首次专注';

  @override
  String get achFirstFocusDesc => '完成第一个会话';

  @override
  String get achSessions10 => '热身';

  @override
  String get achSessions10Desc => '完成 10 个会话';

  @override
  String get achSessions50 => '坚持不懈';

  @override
  String get achSessions50Desc => '完成 50 个会话';

  @override
  String get achSessions100 => '百战老兵';

  @override
  String get achSessions100Desc => '完成 100 个会话';

  @override
  String get achHours1 => '第一个小时';

  @override
  String get achHours1Desc => '累计专注 1 小时';

  @override
  String get achHours10 => '十小时';

  @override
  String get achHours10Desc => '累计专注 10 小时';

  @override
  String get achHours50 => '深度潜行';

  @override
  String get achHours50Desc => '累计专注 50 小时';

  @override
  String get achHours100 => '专注大师';

  @override
  String get achHours100Desc => '累计专注 100 小时';

  @override
  String get achStreak3 => '渐入佳境';

  @override
  String get achStreak3Desc => '连续 3 天专注';

  @override
  String get achStreak7 => '满勤一周';

  @override
  String get achStreak7Desc => '连续 7 天专注';

  @override
  String get achStreak30 => '势不可挡';

  @override
  String get achStreak30Desc => '连续 30 天专注';

  @override
  String get achDeepWork => '深度工作';

  @override
  String get achDeepWorkDesc => '完成一次 60 分钟以上的会话';

  @override
  String get achEarlyBird => '早起的鸟';

  @override
  String get achEarlyBirdDesc => '在上午 9 点前完成一个会话';

  @override
  String get achNightOwl => '夜猫子';

  @override
  String get achNightOwlDesc => '在晚上 10 点后完成一个会话';

  @override
  String get achGoalWeek => '目标达人';

  @override
  String get achGoalWeekDesc => '有 7 天达成每日目标';

  @override
  String get shareWeek => '分享我的一周';

  @override
  String get shareAction => '分享';

  @override
  String get shareCardTitle => '我的专注一周';

  @override
  String get shareCardFooter => 'Stillpoint · 番茄钟专注计时器';

  @override
  String shareText(String hours) {
    return '我在 Stillpoint 的专注一周：$hours。来试试：';
  }

  @override
  String get shareFailed => '暂时无法分享';

  @override
  String get forestNight => '森林之夜';

  @override
  String get oceanDeep => '深海';

  @override
  String get soundSingingBowl => '颂钵';

  @override
  String get soundWoodBlock => '木鱼';

  @override
  String get vipOnly => 'VIP 可用';

  @override
  String get vipBenefitThemes => '3 个高级主题';

  @override
  String get vipBenefitSounds => '2 个额外结束提示音';

  @override
  String get vipBenefitTags => '无限会话标签';

  @override
  String widgetStart(int minutes) {
    return '开始 $minutes 分钟';
  }

  @override
  String get restorePurchases => '恢复购买';

  @override
  String get vipPendingPayment => '付款待处理。Google 确认后将自动解锁 VIP。';

  @override
  String get vipNotFound => '此 Google 账号中未找到 VIP 购买记录。';

  @override
  String upgradeToVipPrice(String price) {
    return '解锁 VIP · $price';
  }

  @override
  String get storeUnavailable => '此设备上无法使用 Google Play。';

  @override
  String get vipUnavailable => 'VIP 暂不可购买。';

  @override
  String get vipOneTime => '一次性购买，无订阅。';

  @override
  String get purchaseFailed => '购买未成功。';

  @override
  String get modeCountdown => '倒计时';

  @override
  String get modeStopwatch => '秒表';

  @override
  String get modePomodoro => '番茄钟';

  @override
  String get modeInterval => '间歇训练';

  @override
  String get modeMulti => '多计时器';

  @override
  String get modeScenario => '流程';

  @override
  String get stageTimer => '计时';

  @override
  String get stagePrepare => '准备';

  @override
  String get stageWork => '工作';

  @override
  String get stageRest => '休息';

  @override
  String get stageLongRest => '长休息';

  @override
  String get stageCooldown => '放松';

  @override
  String get stageWarmUp => '热身';

  @override
  String get stageLearn => '学习';

  @override
  String get stageReview => '复习';

  @override
  String get stageSet => '组';

  @override
  String get stageInhale => '吸气';

  @override
  String get stageHold => '屏息';

  @override
  String get stageExhale => '呼气';

  @override
  String get stageSettle => '安顿';

  @override
  String get stageMeditate => '冥想';

  @override
  String get stageReturn => '回归';

  @override
  String get stageStretch => '拉伸';

  @override
  String get stagePlanDay => '规划今天';

  @override
  String get stageRead => '阅读';

  @override
  String get stageRound => '回合';

  @override
  String get categoryWork => '工作';

  @override
  String get categoryStudy => '学习';

  @override
  String get categorySport => '运动';

  @override
  String get categoryCooking => '烹饪';

  @override
  String get categoryRest => '休息';

  @override
  String get categorySleep => '睡眠';

  @override
  String get categoryMeditation => '冥想';

  @override
  String get categoryGames => '游戏';

  @override
  String get categoryHome => '家务';

  @override
  String get categoryOther => '其他';

  @override
  String get statusReady => '就绪';

  @override
  String get statusRunning => '进行中';

  @override
  String get statusPaused => '已暂停';

  @override
  String get statusWaiting => '等待你继续';

  @override
  String get statusFinished => '已结束';

  @override
  String get reasonCompleted => '已完成';

  @override
  String get reasonStopped => '提前停止';

  @override
  String get tplPomodoro => '经典番茄钟';

  @override
  String get tplPomodoroDesc => '4 × 25 分钟工作，每次休息 5 分钟，然后休息 15 分钟';

  @override
  String get tplDeepWork => '深度工作';

  @override
  String get tplDeepWorkDesc => '3 × 50 分钟专注，每次休息 10 分钟';

  @override
  String get tplStudy => '学习时段';

  @override
  String get tplStudyDesc => '3 个 45 分钟学习块和 15 分钟复习';

  @override
  String get tplHiit => 'HIIT';

  @override
  String get tplHiitDesc => '热身，10 回合 40 秒训练 / 20 秒休息，放松';

  @override
  String get tplTabata => 'Tabata';

  @override
  String get tplTabataDesc => '8 回合 20 秒全力 / 10 秒休息';

  @override
  String get tplStrength => '力量组';

  @override
  String get tplStrengthDesc => '5 组，每组间休息 90 秒；每组后等你继续';

  @override
  String get tplEggs => '煮鸡蛋';

  @override
  String get tplEggsDesc => '溏心；结束前一分钟提醒';

  @override
  String get tplTea => '泡茶';

  @override
  String get tplPasta => '意面';

  @override
  String get tplBreathing => '方块呼吸';

  @override
  String get tplBreathingDesc => '吸气、屏息、呼气、屏息，各 4 秒，8 回合';

  @override
  String get tplMeditation => '冥想';

  @override
  String get tplMeditationDesc => '10 分钟，温和地开始和结束';

  @override
  String get tplNap => '小憩';

  @override
  String get tplNapDesc => '20 分钟，醒来精神饱满';

  @override
  String get tplSleep => '睡前放松';

  @override
  String get tplSleepDesc => '睡前 30 分钟放松';

  @override
  String get tplMorning => '晨间流程';

  @override
  String get tplMorningDesc => '拉伸、规划今天、阅读';

  @override
  String get tplGameRounds => '游戏回合';

  @override
  String get tplGameRoundsDesc => '3 回合，每回合 3 分钟；回合之间等待';

  @override
  String get tplCleaning => '快速整理';

  @override
  String get tplCleaningDesc => '15 分钟专注打扫';

  @override
  String timeRemaining(String time) {
    return '剩余 $time';
  }

  @override
  String elapsedTime(String time) {
    return '已过 $time';
  }

  @override
  String get resetAction => '重置';

  @override
  String get resetTimerTitle => '重置这个计时器？';

  @override
  String get resetTimerMessage => '它会回到开头。已经过去的时间会保存到历史记录。';

  @override
  String get finishAction => '结束';

  @override
  String get finishTimerTitle => '现在结束？';

  @override
  String get finishTimerMessage => '计时器会停止，并以“提前停止”保存到历史记录。';

  @override
  String get nextAction => '下一步';

  @override
  String get repeatAction => '重复';

  @override
  String get lapAction => '计圈';

  @override
  String get minusMinute => '−1 分钟';

  @override
  String get plusMinute => '+1 分钟';

  @override
  String get plusFiveMinutes => '+5 分钟';

  @override
  String get skipStage => '跳过';

  @override
  String get fullscreen => '全屏';

  @override
  String get exitFullscreen => '退出全屏';

  @override
  String get holdToReset => '长按以重置';

  @override
  String pomodoroSessionOf(int current, int total) {
    return '第 $current/$total 个番茄';
  }

  @override
  String pomodoroDone(int count) {
    return '已完成 $count 个番茄';
  }

  @override
  String roundOf(int current, int total) {
    return '第 $current/$total 回合';
  }

  @override
  String cycleOf(int current, int total) {
    return '第 $current/$total 轮';
  }

  @override
  String cycleNumber(int current) {
    return '第 $current 轮';
  }

  @override
  String nextStage(String name, String duration) {
    return '下一步：$name，$duration';
  }

  @override
  String get overallProgress => '总进度';

  @override
  String totalLeft(String time) {
    return '总共剩余 $time';
  }

  @override
  String lapNumber(int number) {
    return '第 $number 圈';
  }

  @override
  String lapsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 圈',
    );
    return '$_temp0';
  }

  @override
  String get lapTime => '单圈';

  @override
  String get lapTotal => '累计';

  @override
  String get lapDiff => '差值';

  @override
  String get lapBest => '最快';

  @override
  String get lapWorst => '最慢';

  @override
  String get lapAverage => '平均';

  @override
  String get noLapsYet => '点击“计圈”记录分段时间。';

  @override
  String get sortByNumber => '按序号排序';

  @override
  String get sortByLapTime => '按单圈时间排序';

  @override
  String get copyAction => '复制';

  @override
  String get copied => '已复制';

  @override
  String get renameAction => '重命名';

  @override
  String get timerNameHint => '名称（可选）';

  @override
  String get save => '保存';

  @override
  String get ok => '确定';

  @override
  String get timerGone => '这个计时器已不在运行。';

  @override
  String get tooManyTimers => '计时器太多。请先移除已结束的。';

  @override
  String durationSeconds(int count) {
    return '$count 秒';
  }

  @override
  String get unitHours => '小时';

  @override
  String get unitMinutes => '分';

  @override
  String get unitSeconds => '秒';

  @override
  String get increase => '增加';

  @override
  String get decrease => '减少';

  @override
  String get tapToType => '点击输入时长';

  @override
  String get enterDuration => '输入时长';

  @override
  String get typeDigits => '输入数字';

  @override
  String get keypadHint => '数字从右侧填入：1 5 3 0 = 15:30';

  @override
  String get clearAction => '清空';

  @override
  String get deleteDigit => '删除数字';

  @override
  String timerDoneTitle(String name) {
    return '$name 已结束';
  }

  @override
  String get timerDoneBody => '打开应用以重复、延长或关闭。';

  @override
  String stageEndedTitle(String name) {
    return '$name：阶段结束';
  }

  @override
  String get stageWaitingBody => '在应用中点击“下一步”继续。';

  @override
  String get nextStageStarted => '下一阶段已开始';

  @override
  String get packMinimal => '简约';

  @override
  String get packDigital => '电子';

  @override
  String get packSoft => '柔和';

  @override
  String get packSport => '运动';

  @override
  String get eventStart => '开始';

  @override
  String get eventWarning => '结束前提醒';

  @override
  String get eventLastSeconds => '最后 3 秒';

  @override
  String get eventFinish => '结束';

  @override
  String get eventWorkStart => '开始工作';

  @override
  String get eventRestStart => '开始休息';

  @override
  String get ringThin => '细';

  @override
  String get ringThick => '粗';

  @override
  String get ringDouble => '双环';

  @override
  String get ringMinimal => '极简';

  @override
  String get ringGlow => '发光';

  @override
  String get timersTab => '计时器';

  @override
  String get activeSessionsAction => '运行中的计时器';

  @override
  String get libraryAction => '资料库';

  @override
  String get historyStatsAction => '计时器历史与统计';

  @override
  String get timerSettingsAction => '计时器设置';

  @override
  String get importExportAction => '导入 / 导出';

  @override
  String get newTimerAction => '新计时器';

  @override
  String get quickPresetsTitle => '快捷预设';

  @override
  String get editPresetsAction => '编辑';

  @override
  String get addPresetAction => '添加预设';

  @override
  String get presetLabelHint => '标签（可选）';

  @override
  String get presetLimitReached => '最多可保存 30 个预设。';

  @override
  String get suggestedTitle => '为你推荐';

  @override
  String suggestionReason(int count) {
    return '已启动 $count 次';
  }

  @override
  String get suggestionsExplain => '推荐只来自你在这里启动的计时器，并仅保存在本设备上。';

  @override
  String get nameLabel => '名称';

  @override
  String get categoryLabel => '类别';

  @override
  String get repeatLabel => '重复';

  @override
  String get repeatOnce => '一次';

  @override
  String repeatTimes(int count) {
    return '$count 次';
  }

  @override
  String get repeatForever => '直到停止';

  @override
  String get warningsLabel => '结束前提醒';

  @override
  String get customWarning => '自定义…';

  @override
  String get setDurationFirst => '请先设置时长。';

  @override
  String get pomodoroWorkLabel => '工作';

  @override
  String get pomodoroShortLabel => '短休息';

  @override
  String get pomodoroLongLabel => '长休息';

  @override
  String get pomodoroBeforeLongLabel => '长休息前的番茄数';

  @override
  String get pomodoroCyclesLabel => '轮数';

  @override
  String get autoStartNextLabel => '自动开始下一阶段';

  @override
  String get projectLabel => '项目';

  @override
  String get taskLabel => '当前任务';

  @override
  String todayWork(String duration) {
    return '今天：工作 $duration';
  }

  @override
  String get skipBreakAction => '跳过休息';

  @override
  String get endCycleAction => '结束本轮';

  @override
  String get workoutsTitle => '训练';

  @override
  String get newWorkoutAction => '新训练';

  @override
  String stagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个阶段',
    );
    return '$_temp0';
  }

  @override
  String get foreverLabel => '重复直到停止';

  @override
  String get multiEmpty => '还没有计时器。添加几个让它们同时运行——每个都相互独立。';

  @override
  String get addTimerAction => '添加计时器';

  @override
  String get searchTimersHint => '搜索计时器';

  @override
  String get pauseAllAction => '全部暂停';

  @override
  String get colorLabel => '颜色';

  @override
  String get showAllTimers => '返回设置';

  @override
  String get currentTimerTitle => '当前计时器';

  @override
  String otherRunningCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '另有 $count 个计时器在运行',
    );
    return '$_temp0';
  }

  @override
  String get activeSessionsTitle => '运行中的计时器';

  @override
  String get noActiveTimers => '当前没有运行的计时器。';

  @override
  String nextToFinish(String name, String time) {
    return '最先结束：$name，还有 $time';
  }

  @override
  String activeSummary(int running, int paused) {
    return '$running 个运行中 · $paused 个已暂停';
  }

  @override
  String get sortByEndTime => '按结束时间排序';

  @override
  String get groupByCategory => '按类别分组';

  @override
  String get clearFinishedAction => '清除已结束';

  @override
  String get libraryTitle => '资料库';

  @override
  String get templatesTitle => '模板';

  @override
  String get myProgramsTitle => '我的程序';

  @override
  String get favoritesTitle => '收藏';

  @override
  String get allFilter => '全部';

  @override
  String get searchProgramsHint => '按名称搜索';

  @override
  String get newProgramAction => '新程序';

  @override
  String get editAction => '编辑';

  @override
  String get duplicateAction => '复制一份';

  @override
  String deleteProgramTitle(String name) {
    return '删除“$name”？';
  }

  @override
  String get deleteProgramMessage => '已经由它启动的计时器会继续运行。';

  @override
  String get addFavoriteAction => '加入收藏';

  @override
  String get removeFavoriteAction => '取消收藏';

  @override
  String copyName(String name) {
    return '$name（副本）';
  }

  @override
  String get emptyLibrary => '没有匹配项。试试其他搜索或类别。';

  @override
  String get saveAsProgramAction => '保存为程序';

  @override
  String get programSaved => '已保存到资料库';

  @override
  String get moveAction => '更改类别';

  @override
  String get editorNewTitle => '新程序';

  @override
  String get editorEditTitle => '编辑程序';

  @override
  String get descriptionLabel => '描述';

  @override
  String get iconLabel => '图标';

  @override
  String get typeLabel => '类型';

  @override
  String get addBlockAction => '添加块';

  @override
  String get addStageAction => '添加阶段';

  @override
  String blockTitle(int number) {
    return '块 $number';
  }

  @override
  String get blockRepeatLabel => '重复此块';

  @override
  String get stageNameHint => '阶段名称（可选）';

  @override
  String get programRepeatLabel => '重复整个程序';

  @override
  String get autoAdvanceLabel => '自动继续';

  @override
  String get autoAdvanceHint => '关闭时，每个阶段结束后都会等你继续。';

  @override
  String get previewTitle => '预览';

  @override
  String totalDurationLabel(String duration) {
    return '总计：$duration';
  }

  @override
  String get nameRequired => '请输入名称。';

  @override
  String get discardChangesTitle => '放弃更改？';

  @override
  String get removeStageAction => '删除阶段';

  @override
  String get removeBlockAction => '删除块';

  @override
  String get moveUpAction => '上移';

  @override
  String get moveDownAction => '下移';

  @override
  String get startNowAction => '立即开始';

  @override
  String get editorIntro => '程序是一系列阶段。把阶段放进一个块里即可重复，例如 40 秒工作 + 20 秒休息 × 10。';

  @override
  String timerFinishedTitle(String name) {
    return '$name 已完成';
  }

  @override
  String get howDidItGo => '感觉如何？（可选，仅自己可见）';

  @override
  String get noteHint => '添加备注';

  @override
  String get closeAction => '关闭';

  @override
  String rateValue(int rating) {
    return '$rating / 5';
  }

  @override
  String get activityTitle => '计时器历史';

  @override
  String get overviewTab => '概览';

  @override
  String get historyTab => '历史';

  @override
  String get totalTimeLabel => '总时长';

  @override
  String get completedLabel => '已完成';

  @override
  String get stoppedLabel => '提前停止';

  @override
  String get averageLabel => '平均';

  @override
  String get longestLabel => '最长';

  @override
  String get byModeTitle => '按模式';

  @override
  String get byCategoryTitle => '按类别';

  @override
  String get dailyTitle => '14 天';

  @override
  String get weeklyTitle => '8 周';

  @override
  String get monthlyTitle => '6 个月';

  @override
  String get periodCompareTitle => '本周与上周';

  @override
  String get topProgramsTitle => '最常用';

  @override
  String get noActivityYet => '这里还没有内容。已结束和已停止的计时器会显示在这里。';

  @override
  String get completedFilter => '已完成';

  @override
  String get stoppedFilter => '已停止';

  @override
  String get newestSort => '最新';

  @override
  String get longestSort => '最长';

  @override
  String get searchHistoryHint => '搜索历史';

  @override
  String get deleteEntryTitle => '删除这条记录？';

  @override
  String get clearActivityTitle => '删除全部计时器历史？';

  @override
  String get clearActivityMessage => '将从本设备删除所有计时器历史记录。专注记录不受影响。';

  @override
  String get plannedLabel => '计划';

  @override
  String get actualLabel => '实际';

  @override
  String get startedLabel => '开始';

  @override
  String get endedLabel => '结束';

  @override
  String get resultLabel => '结果';

  @override
  String get stagesLabel => '阶段';

  @override
  String get workTimeLabel => '工作时长';

  @override
  String get exportCsvAction => '导出 CSV';

  @override
  String get ratingLabel => '你的评分';

  @override
  String get noteLabel => '备注';

  @override
  String changeUp(int percent) {
    return '较上周 +$percent%';
  }

  @override
  String changeDown(int percent) {
    return '较上周 −$percent%';
  }

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
    );
    return '$_temp0';
  }

  @override
  String skippedEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 条记录无法读取，已跳过。',
    );
    return '$_temp0';
  }

  @override
  String get soundsSection => '声音';

  @override
  String get soundPackLabel => '音效组';

  @override
  String get volumeLabel => '音量';

  @override
  String get previewAction => '试听';

  @override
  String get vibrationSection => '振动';

  @override
  String get appearanceSection => '外观';

  @override
  String get ringStyleLabel => '进度条';

  @override
  String get ringThicknessLabel => '进度条粗细';

  @override
  String get digitSizeLabel => '数字大小';

  @override
  String get showHundredthsLabel => '秒表显示百分秒';

  @override
  String get reduceMotionLabel => '减少动画';

  @override
  String get suggestionsSection => '推荐';

  @override
  String get smartSuggestionsLabel => '推荐常用计时器';

  @override
  String get clearSuggestionsAction => '清除推荐记录';

  @override
  String get dataSection => '数据';

  @override
  String get resetToolkitSettings => '重置计时器设置';

  @override
  String get resetToolkitMessage => '声音、预设和外观恢复默认。历史和程序会保留。';

  @override
  String get deleteActivityAction => '删除计时器历史';

  @override
  String get soundSystemNote => '声音遵循手机音量和静音 / 勿扰模式。';

  @override
  String get vipPackNote => '“柔和”和“运动”音效组属于 VIP。';

  @override
  String get exportWhatTitle => '导出内容';

  @override
  String get exportEverything => '全部';

  @override
  String get exportSettingsOnly => '设置';

  @override
  String get exportPresetsOnly => '快捷预设';

  @override
  String get exportProgramsOnly => '程序';

  @override
  String get exportHistoryOnly => '历史';

  @override
  String get exportPeriodLabel => '历史时间范围';

  @override
  String get periodAll => '全部时间';

  @override
  String get periodLast30 => '最近 30 天';

  @override
  String get periodLast7 => '最近 7 天';

  @override
  String get exportSaved => '已保存。';

  @override
  String get importPreviewTitle => '导入此文件？';

  @override
  String importPreviewPrograms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个程序',
    );
    return '$_temp0';
  }

  @override
  String importPreviewRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条历史记录',
    );
    return '$_temp0';
  }

  @override
  String get importPreviewSettings => '计时器设置和预设（将替换当前设置）';

  @override
  String importPreviewInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项无效，将被跳过',
    );
    return '$_temp0';
  }

  @override
  String importDone(int added, int skipped) {
    return '已导入 $added，跳过 $skipped。';
  }

  @override
  String get importInvalidFile => '此文件不是 Stillpoint 计时器导出文件，或已损坏。';

  @override
  String get importAction => '导入';

  @override
  String get nothingToImport => '此文件中没有可导入的内容。';

  @override
  String get themeMidnight => '午夜';

  @override
  String get themeAmoled => 'AMOLED 纯黑';

  @override
  String get themeViolet => '紫罗兰';

  @override
  String get themeMono => '单色';

  @override
  String get themeMint => '薄荷';

  @override
  String get moreOptions => '更多选项';

  @override
  String get restoreDefaultsAction => '恢复默认';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeSystemHint => 'Signal 配色，随设备切换浅色或深色';

  @override
  String endsAt(String time) {
    return '$time 结束';
  }

  @override
  String get moreActions => '更多';

  @override
  String get stopAction => '停止';

  @override
  String get settingsSectionTimer => '计时器';

  @override
  String get settingsSectionSound => '声音与振动';

  @override
  String get settingsSectionNotifications => '通知';

  @override
  String get settingsSectionAppearance => '外观';

  @override
  String get settingsSectionAbout => '关于';

  @override
  String get timerSettingsHint => '进度条、数字、事件声音、数据';

  @override
  String get tapToShowControls => '轻点以显示控制按钮';

  @override
  String get soundBloom => '绽放';

  @override
  String get packSignal => '信号';

  @override
  String get finishSoundLabel => '结束提示音';

  @override
  String get stageSoundsLabel => '阶段提示音';

  @override
  String get stageSoundsHint => '开始、下一阶段、最后几秒';

  @override
  String get perEventSoundsLabel => '按事件设置声音';

  @override
  String get strictModeSetting => '严格模式';

  @override
  String strictModeSettingSubtitle(int seconds) {
    return '拿起手机超过 $seconds 秒，本次专注即失败，时长不计入';
  }

  @override
  String strictGraceTitle(int seconds) {
    return '请放回：$seconds 秒';
  }

  @override
  String get strictGraceBody => '请把手机重新扣放，否则本次专注失败，专注时长作废。';

  @override
  String get strictGiveUp => '放弃';

  @override
  String get strictFailedTitle => '专注失败';

  @override
  String get strictFailedBody => '手机在你手里停留太久。这段时间不计入统计和连续天数。';

  @override
  String get reasonFailed => '失败（严格模式）';

  @override
  String get ambientSoundLabel => '专注背景音';

  @override
  String get ambientSoundHint => '专注时播放，休息时暂停。可与你自己的音乐同时播放。';

  @override
  String get ambientOff => '关闭';

  @override
  String get ambientRain => '雨声';

  @override
  String get ambientWaves => '海浪';

  @override
  String get ambientFireplace => '壁炉';

  @override
  String get ambientBrownNoise => '棕噪音';

  @override
  String get ambientPinkNoise => '粉噪音';

  @override
  String get yearHeatmapTitle => '你的一年';

  @override
  String get yearHeatmapHint => '每个方块代表一天，颜色越亮专注越多。紫色的日子由连续天数保护挽回。';

  @override
  String get yearHeatmapLocked => 'VIP：一眼看清全年专注、月度报告和连续天数保护。';

  @override
  String get exportReport => '月度报告（CSV）';

  @override
  String get reportFailed => '无法生成报告。';

  @override
  String get streakProtected => '连续天数保护挽回了错过的一天';

  @override
  String get vipBenefitStats => '年度热力图和月度报告';

  @override
  String get vipBenefitAmbient => '专注背景音：雨声、海浪、壁炉、噪音';

  @override
  String get vipBenefitFreeze => '连续天数保护：每周可原谅一天未专注';

  @override
  String flipStartingIn(int seconds) {
    return '$seconds 秒后开始…';
  }

  @override
  String pickupsCount(int count) {
    return '拿起次数：$count';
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
      other: '拿起手机 $countString 次',
      zero: '全程没有拿起手机',
    );
    return '$_temp0';
  }

  @override
  String get strictModeBadge => '严格模式';

  @override
  String get restartSession => '重新开始';

  @override
  String get flipIntroTitle1 => '把手机屏幕朝下放';

  @override
  String get flipIntroBody1 => '只有屏幕朝向桌面时计时器才会走。现在试试。';

  @override
  String get flipIntroSensorWaiting => '等待翻转…';

  @override
  String get flipIntroSensorOk => '传感器正常：手机已屏幕朝下';

  @override
  String get flipIntroNoSensor => '传感器没有响应（翻盖保护套可能挡住了它）。你仍可以手动开始专注。';

  @override
  String get flipIntroTitle2 => '拿起就暂停';

  @override
  String get flipIntroBody2 => '每次拿起都会暂停计时并被记录。放回去计时就会继续。';

  @override
  String get flipIntroTitle3 => '什么会被计入';

  @override
  String get flipIntroBody3 =>
      '只有屏幕朝下的时间计入统计和连续天数。休息时无需翻转。严格模式下你有 10 秒把手机放回，否则本次专注失败。';

  @override
  String get flipIntroDone => '知道了';

  @override
  String get flipIntroSkip => '跳过';

  @override
  String get flipIntroSetting => '翻转如何工作';

  @override
  String get flipIntroSettingSubtitle => '带传感器测试的简短介绍';

  @override
  String get breakNoFlip => '休息一下，可以用手机';
}
