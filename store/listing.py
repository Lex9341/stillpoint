"""Google Play texts for Stillpoint (package com.FlipFocus.Akiro), one source.

python3 store/listing.py      -> checks Play limits, writes store/listing/<lang>/*.txt
Keep facts true to the app (grep lib/ before promising a feature).
Uzbek is an app language but not a Google Play store language, so it has
no listing here.
"""
import json
import os
import sys

LIMITS = {"title": 30, "short": 80, "full": 4000, "notes": 500}

# App locale -> Play listing language.
PLAY = {
    "en": "en-US", "ru": "ru-RU", "de": "de-DE", "es": "es-ES", "fr": "fr-FR",
    "pt": "pt-BR", "tr": "tr-TR", "id": "id", "hi": "hi-IN", "zh": "zh-CN",
}

L = {}

L["en"] = dict(
    title="Stillpoint: Pomodoro Timer",
    short="Flip your phone face down to focus. Strict mode, streaks, stats, no ads.",
    tagline="Flip the phone. Find your focus.",
    captions=[
        "Flip your phone face down. Focus begins.",
        "Strict mode: pick it up and the session fails",
        "A daily goal and a streak to protect",
        "See where your time really goes",
        "VIP: one purchase, no subscription",
        "Pomodoro, intervals, stopwatch",
        "Rain or waves while you focus",
    ],
    notes="""• New name: Flip Focus is now Stillpoint, with a new icon.
• Strict mode: pick up the phone and you have 10 seconds to put it back, or the session fails.
• Flip mode works with the screen off, so it saves battery.
• VIP: year heatmap, monthly report, focus sounds (rain, waves, fireplace, noise) and streak freeze.
• Clearer flip: a 3-second start, a pickup counter and a short tour with a sensor test.""",
    full="""Put your phone face down and get to work. Stillpoint is a simple, honest focus timer: it starts when you flip the phone over and pauses the moment you pick it up.

FLIP TO FOCUS
• Turn the phone over to start; pick it up and the session pauses
• Works with the screen off, so the phone can sleep and save battery
• Every pick-up is counted, so you see how focused you really were
• Flip mode and strict mode are free for everyone, no Pro needed

STRICT MODE
• Picked the phone up? You have 10 seconds to put it back
• Otherwise the session fails and its time doesn't count
• A small consequence that makes the habit stick

POMODORO & TIMERS
• Classic Pomodoro: focus, short break, long break
• Countdown, intervals and a stopwatch with laps, several at once
• Save your own programs and quick presets
• Alerts for breaks and the end of a session, even with the screen off

BUILD THE HABIT
• Daily goal with a progress ring on the home screen
• Streaks and a gentle daily reminder
• 15 achievements, from your first session to 100 hours
• Labels like Work, Study or Reading, with time per label

SEE YOUR PROGRESS
• Today, week, month and all-time totals, best day, daily average
• Weekly and 30-day charts and a shareable card of your week
• Home-screen widget with one-tap start
• Export and import your history as a file

PRIVATE BY DESIGN
• Works fully offline, no account needed
• No ads, no analytics, no tracking

VIP — one purchase, no subscription:
• A heatmap of your whole year and a monthly report (CSV)
• Focus sounds: rain, waves, fireplace, brown and pink noise
• Streak freeze: one missed day a week doesn't break your streak
• Premium themes, extra sounds and unlimited labels

Languages: English, Русский, Deutsch, Español, Français, Português, Türkçe, Bahasa Indonesia, हिन्दी, O‘zbek, 简体中文.

Flip the phone. Find your still point.""",
)

L["ru"] = dict(
    title="Stillpoint: таймер Помодоро",
    short="Переверните телефон — и фокус. Строгий режим, серии, статистика, без рекламы.",
    tagline="Переверни телефон. Найди фокус.",
    captions=[
        "Переверните телефон — фокус начался",
        "Строгий режим: подняли телефон — сессия провалена",
        "Цель на день и серия, которую жалко терять",
        "Видно, куда на самом деле уходит время",
        "VIP: один раз и навсегда, без подписки",
        "Помодоро, интервалы, секундомер",
        "Дождь или волны, пока вы работаете",
    ],
    notes="""• Новое имя: Flip Focus теперь Stillpoint, с новой иконкой.
• Строгий режим: подняли телефон — есть 10 секунд, чтобы вернуть его, иначе сессия провалена.
• Режим переворота работает при выключенном экране и бережёт батарею.
• VIP: карта года, отчёт по месяцам, звуки фокуса (дождь, волны, камин, шум) и защита серии.
• Понятнее переворот: старт через 3 секунды, счётчик подъёмов и короткий тур с проверкой датчика.""",
    full="""Положите телефон экраном вниз — и за работу. Stillpoint — простой и честный таймер фокуса: отсчёт начинается, когда вы переворачиваете телефон, и встаёт на паузу, стоит его поднять.

ПЕРЕВЕРНИ И ФОКУСИРУЙСЯ
• Переверните телефон, чтобы начать; подняли — сессия на паузе
• Работает при выключенном экране: телефон спит и бережёт батарею
• Каждое поднятие считается — видно, насколько вы были сосредоточены
• Переворот и строгий режим бесплатны для всех, без Pro

СТРОГИЙ РЕЖИМ
• Подняли телефон? У вас 10 секунд, чтобы положить его обратно
• Иначе сессия провалена и её время не засчитывается
• Маленькое последствие, которое помогает выработать привычку

ПОМОДОРО И ТАЙМЕРЫ
• Классический Помодоро: фокус, короткий и длинный перерыв
• Обратный отсчёт, интервалы и секундомер с кругами, несколько сразу
• Свои программы и быстрые пресеты
• Сигналы о перерыве и конце сессии даже при выключенном экране

ПРИВЫЧКА
• Цель на день с кольцом прогресса на главном экране
• Серии дней и мягкое ежедневное напоминание
• 15 достижений — от первой сессии до 100 часов
• Метки «Работа», «Учёба», «Чтение» и свои, со временем по каждой

ПРОГРЕСС
• Итоги за сегодня, неделю, месяц и всё время, лучший день, среднее
• Графики за неделю и 30 дней и карточка недели, чтобы поделиться
• Виджет на главный экран со стартом в одно касание
• Экспорт и импорт истории в файл

ПРИВАТНОСТЬ
• Работает полностью офлайн, аккаунт не нужен
• Без рекламы, аналитики и слежки

VIP — одна покупка, без подписки:
• Карта всего года и отчёт по месяцам (CSV)
• Звуки фокуса: дождь, волны, камин, коричневый и розовый шум
• Защита серии: один пропуск в неделю не обнуляет серию
• Премиум-темы, дополнительные звуки и неограниченные метки

Языки: русский, English, Deutsch, Español, Français, Português, Türkçe, Bahasa Indonesia, हिन्दी, O‘zbek, 简体中文.

Переверни телефон. Найди свою точку тишины.""",
)

L["de"] = dict(
    title="Stillpoint: Pomodoro Timer",
    short="Handy umdrehen und fokussieren. Strenger Modus, Serien, Statistik, ohne Werbung.",
    tagline="Handy umdrehen. Fokus finden.",
    captions=[
        "Handy umdrehen – der Fokus beginnt",
        "Strenger Modus: aufheben heißt scheitern",
        "Ein Tagesziel und eine Serie, die du halten willst",
        "Sieh, wohin deine Zeit wirklich geht",
        "VIP: einmal kaufen, kein Abo",
        "Pomodoro, Intervalle, Stoppuhr",
        "Regen oder Wellen beim Arbeiten",
    ],
    notes="""• Neuer Name: Aus Flip Focus wird Stillpoint, mit neuem Symbol.
• Strenger Modus: Nach dem Aufheben hast du 10 Sekunden, sonst scheitert die Sitzung.
• Der Umdrehen-Modus funktioniert bei ausgeschaltetem Bildschirm und spart Akku.
• VIP: Jahres-Heatmap, Monatsbericht, Fokus-Klänge (Regen, Wellen, Kamin, Rauschen) und Serienschutz.
• Klareres Umdrehen: Start nach 3 Sekunden, Zähler fürs Aufnehmen und eine kurze Tour mit Sensortest.""",
    full="""Leg dein Handy mit dem Display nach unten und leg los. Stillpoint ist ein einfacher, ehrlicher Fokus-Timer: Er startet, wenn du das Handy umdrehst, und pausiert, sobald du es aufhebst.

UMDREHEN UND FOKUSSIEREN
• Handy umdrehen zum Starten; aufheben pausiert die Sitzung
• Funktioniert bei ausgeschaltetem Bildschirm und spart Akku
• Jedes Aufheben wird gezählt – du siehst, wie konzentriert du warst
• Umdrehen und strenger Modus sind für alle kostenlos, ohne Pro

STRENGER MODUS
• Handy aufgehoben? Du hast 10 Sekunden, um es zurückzulegen
• Sonst scheitert die Sitzung und ihre Zeit zählt nicht
• Eine kleine Konsequenz, die die Gewohnheit festigt

POMODORO UND TIMER
• Klassisches Pomodoro: Fokus, kurze und lange Pause
• Countdown, Intervalle und Stoppuhr mit Runden, auch mehrere gleichzeitig
• Eigene Programme und Schnellvorlagen
• Hinweise zu Pausen und Sitzungsende auch bei ausgeschaltetem Bildschirm

GEWOHNHEIT AUFBAUEN
• Tagesziel mit Fortschrittsring auf dem Startbildschirm
• Serien und eine sanfte tägliche Erinnerung
• 15 Erfolge, von der ersten Sitzung bis zu 100 Stunden
• Labels wie Arbeit, Lernen oder Lesen mit Zeit pro Label

FORTSCHRITT SEHEN
• Heute, Woche, Monat und gesamt, bester Tag, Tagesdurchschnitt
• Wochen- und 30-Tage-Diagramme und eine teilbare Wochenkarte
• Startbildschirm-Widget mit Start per Fingertipp
• Verlauf als Datei exportieren und importieren

PRIVATSPHÄRE
• Funktioniert komplett offline, kein Konto nötig
• Keine Werbung, keine Analyse, kein Tracking

VIP – ein Kauf, kein Abo:
• Heatmap deines ganzen Jahres und Monatsbericht (CSV)
• Fokus-Klänge: Regen, Wellen, Kamin, braunes und rosa Rauschen
• Serienschutz: ein verpasster Tag pro Woche beendet deine Serie nicht
• Premium-Designs, zusätzliche Töne und unbegrenzte Labels

Sprachen: Deutsch, English, Русский, Español, Français, Português, Türkçe, Bahasa Indonesia, हिन्दी, O‘zbek, 简体中文.""",
)

L["es"] = dict(
    title="Stillpoint: Pomodoro",
    short="Voltea el móvil y enfócate. Modo estricto, rachas, estadísticas. Sin anuncios.",
    tagline="Voltea el teléfono. Encuentra tu enfoque.",
    captions=[
        "Pon el teléfono boca abajo y empieza a enfocarte",
        "Modo estricto: si lo levantas, la sesión falla",
        "Una meta diaria y una racha que proteger",
        "Mira a dónde se va tu tiempo",
        "VIP: un solo pago, sin suscripción",
        "Pomodoro, intervalos, cronómetro",
        "Lluvia u olas mientras te enfocas",
    ],
    notes="""• Nuevo nombre: Flip Focus ahora es Stillpoint, con un icono nuevo.
• Modo estricto: si levantas el teléfono tienes 10 segundos para dejarlo, o la sesión falla.
• El modo volteo funciona con la pantalla apagada y ahorra batería.
• VIP: mapa del año, informe mensual, sonidos de enfoque (lluvia, olas, chimenea, ruido) y protección de racha.
• Giro más claro: inicio a los 3 segundos, contador de levantamientos y un breve recorrido con prueba del sensor.""",
    full="""Pon el teléfono boca abajo y ponte a trabajar. Stillpoint es un temporizador de enfoque simple y honesto: empieza cuando volteas el teléfono y se pausa en cuanto lo levantas.

VOLTEA Y ENFÓCATE
• Voltea el teléfono para empezar; si lo levantas, la sesión se pausa
• Funciona con la pantalla apagada y ahorra batería
• Cada vez que lo levantas se cuenta: ves cuánto te concentraste de verdad
• El giro y el modo estricto son gratis para todos, sin Pro

MODO ESTRICTO
• ¿Levantaste el teléfono? Tienes 10 segundos para dejarlo
• Si no, la sesión falla y su tiempo no cuenta
• Una pequeña consecuencia que ayuda a crear el hábito

POMODORO Y TEMPORIZADORES
• Pomodoro clásico: enfoque, descanso corto y largo
• Cuenta atrás, intervalos y cronómetro con vueltas, varios a la vez
• Tus propios programas y ajustes rápidos
• Avisos de descanso y fin de sesión incluso con la pantalla apagada

CREA EL HÁBITO
• Meta diaria con anillo de progreso en la pantalla de inicio
• Rachas y un recordatorio diario suave
• 15 logros, desde la primera sesión hasta 100 horas
• Etiquetas como Trabajo, Estudio o Lectura, con tiempo por etiqueta

MIRA TU PROGRESO
• Hoy, semana, mes y total, mejor día y promedio diario
• Gráficos semanales y de 30 días y una tarjeta de tu semana para compartir
• Widget de inicio con inicio en un toque
• Exporta e importa tu historial como archivo

PRIVACIDAD
• Funciona sin conexión y sin cuenta
• Sin anuncios, sin analíticas, sin rastreo

VIP — un solo pago, sin suscripción:
• Mapa de todo tu año e informe mensual (CSV)
• Sonidos de enfoque: lluvia, olas, chimenea, ruido marrón y rosa
• Protección de racha: un día perdido a la semana no rompe tu racha
• Temas premium, sonidos extra y etiquetas ilimitadas

Idiomas: Español, English, Русский, Deutsch, Français, Português, Türkçe, Bahasa Indonesia, हिन्दी, O‘zbek, 简体中文.""",
)

L["fr"] = dict(
    title="Stillpoint : minuteur Pomodoro",
    short="Retournez le téléphone pour vous concentrer. Mode strict, séries, sans pub.",
    tagline="Retournez le téléphone. Trouvez votre concentration.",
    captions=[
        "Retournez le téléphone : la concentration commence",
        "Mode strict : le reprendre fait échouer la séance",
        "Un objectif quotidien et une série à préserver",
        "Voyez où passe vraiment votre temps",
        "VIP : un seul achat, sans abonnement",
        "Pomodoro, intervalles, chronomètre",
        "Pluie ou vagues pendant que vous travaillez",
    ],
    notes="""• Nouveau nom : Flip Focus devient Stillpoint, avec une nouvelle icône.
• Mode strict : téléphone repris ? 10 secondes pour le reposer, sinon la séance échoue.
• Le mode retournement fonctionne écran éteint et économise la batterie.
• VIP : carte de l'année, rapport mensuel, sons de concentration (pluie, vagues, cheminée, bruit) et protection de série.
• Retournement plus clair : départ après 3 secondes, compteur de reprises et courte visite avec test du capteur.""",
    full="""Posez votre téléphone écran vers le bas et au travail. Stillpoint est un minuteur de concentration simple et honnête : il démarre quand vous retournez le téléphone et se met en pause dès que vous le reprenez.

RETOURNEZ ET CONCENTREZ-VOUS
• Retournez le téléphone pour démarrer ; le reprendre met la séance en pause
• Fonctionne écran éteint et économise la batterie
• Chaque prise en main est comptée : vous voyez votre vraie concentration
• Le retournement et le mode strict sont gratuits pour tous, sans Pro

MODE STRICT
• Téléphone repris ? Vous avez 10 secondes pour le reposer
• Sinon la séance échoue et son temps ne compte pas
• Une petite conséquence qui ancre l'habitude

POMODORO ET MINUTEURS
• Pomodoro classique : concentration, pause courte et longue
• Compte à rebours, intervalles et chronomètre avec tours, plusieurs à la fois
• Vos propres programmes et préréglages rapides
• Alertes de pause et de fin de séance même écran éteint

PRENEZ L'HABITUDE
• Objectif quotidien avec anneau de progression sur l'accueil
• Séries de jours et un rappel quotidien discret
• 15 succès, de la première séance à 100 heures
• Étiquettes comme Travail, Études ou Lecture, avec le temps par étiquette

SUIVEZ VOS PROGRÈS
• Aujourd'hui, semaine, mois et total, meilleur jour, moyenne
• Graphiques sur 7 et 30 jours et une carte de votre semaine à partager
• Widget d'accueil avec démarrage en un geste
• Export et import de l'historique en fichier

CONFIDENTIALITÉ
• Fonctionne entièrement hors ligne, sans compte
• Sans pub, sans statistiques d'usage, sans pistage

VIP — un seul achat, sans abonnement :
• Carte de toute votre année et rapport mensuel (CSV)
• Sons de concentration : pluie, vagues, cheminée, bruit brun et rose
• Protection de série : un jour manqué par semaine ne casse pas votre série
• Thèmes premium, sons supplémentaires et étiquettes illimitées

Langues : Français, English, Русский, Deutsch, Español, Português, Türkçe, Bahasa Indonesia, हिन्दी, O‘zbek, 简体中文.""",
)

L["pt"] = dict(
    title="Stillpoint: timer Pomodoro",
    short="Vire o celular e foque. Modo rigoroso, sequências e estatísticas. Sem anúncios.",
    tagline="Vire o celular. Encontre o foco.",
    captions=[
        "Vire o celular para baixo e o foco começa",
        "Modo rigoroso: pegou o celular, a sessão falha",
        "Uma meta diária e uma sequência para manter",
        "Veja para onde seu tempo vai",
        "VIP: compra única, sem assinatura",
        "Pomodoro, intervalos, cronômetro",
        "Chuva ou ondas enquanto você foca",
    ],
    notes="""• Novo nome: Flip Focus agora é Stillpoint, com ícone novo.
• Modo rigoroso: pegou o celular? 10 segundos para devolver, ou a sessão falha.
• O modo virar funciona com a tela desligada e economiza bateria.
• VIP: mapa do ano, relatório mensal, sons de foco (chuva, ondas, lareira, ruído) e proteção de sequência.
• Virada mais clara: início em 3 segundos, contador de levantadas e um tour rápido com teste do sensor.""",
    full="""Vire o celular para baixo e mãos à obra. Stillpoint é um timer de foco simples e honesto: começa quando você vira o celular e pausa assim que você o pega.

VIRE E FOQUE
• Vire o celular para começar; ao pegar, a sessão pausa
• Funciona com a tela desligada e economiza bateria
• Cada vez que você pega o celular é contada: veja seu foco real
• A virada e o modo estrito são grátis para todos, sem Pro

MODO RIGOROSO
• Pegou o celular? Você tem 10 segundos para devolvê-lo
• Senão a sessão falha e o tempo não conta
• Uma pequena consequência que ajuda a criar o hábito

POMODORO E TIMERS
• Pomodoro clássico: foco, pausa curta e longa
• Contagem regressiva, intervalos e cronômetro com voltas, vários ao mesmo tempo
• Seus próprios programas e predefinições rápidas
• Alertas de pausa e fim da sessão mesmo com a tela desligada

CRIE O HÁBITO
• Meta diária com anel de progresso na tela inicial
• Sequências e um lembrete diário gentil
• 15 conquistas, da primeira sessão a 100 horas
• Etiquetas como Trabalho, Estudo ou Leitura, com tempo por etiqueta

VEJA SEU PROGRESSO
• Hoje, semana, mês e total, melhor dia e média diária
• Gráficos de 7 e 30 dias e um cartão da sua semana para compartilhar
• Widget na tela inicial com início em um toque
• Exporte e importe seu histórico em arquivo

PRIVACIDADE
• Funciona totalmente offline, sem conta
• Sem anúncios, sem análises, sem rastreamento

VIP — uma compra, sem assinatura:
• Mapa do seu ano inteiro e relatório mensal (CSV)
• Sons de foco: chuva, ondas, lareira, ruído marrom e rosa
• Proteção de sequência: um dia perdido por semana não quebra sua sequência
• Temas premium, sons extras e etiquetas ilimitadas

Idiomas: Português, English, Русский, Deutsch, Español, Français, Türkçe, Bahasa Indonesia, हिन्दी, O‘zbek, 简体中文.""",
)

L["tr"] = dict(
    title="Stillpoint: Pomodoro",
    short="Telefonu ters çevir, odaklan. Katı mod, seriler, istatistikler, reklamsız.",
    tagline="Telefonu çevir. Odağını bul.",
    captions=[
        "Telefonu ters çevir, odak başlasın",
        "Katı mod: elini sürersen oturum başarısız",
        "Günlük hedef ve korumaya değer bir seri",
        "Zamanının nereye gittiğini gör",
        "VIP: tek seferlik, abonelik yok",
        "Pomodoro, aralıklar, kronometre",
        "Odaklanırken yağmur ya da dalgalar",
    ],
    notes="""• Yeni ad: Flip Focus artık Stillpoint, yeni simgesiyle.
• Katı mod: telefonu aldıysan geri bırakmak için 10 saniyen var, yoksa oturum başarısız olur.
• Çevirme modu ekran kapalıyken de çalışır ve pil tasarrufu sağlar.
• VIP: yıl ısı haritası, aylık rapor, odak sesleri (yağmur, dalga, şömine, gürültü) ve seri koruması.
• Daha net çevirme: 3 saniyede başlama, kaldırma sayacı ve sensör testli kısa tur.""",
    full="""Telefonu ekranı aşağı bakacak şekilde bırak ve işe koyul. Stillpoint basit ve dürüst bir odak zamanlayıcısıdır: telefonu çevirdiğinde başlar, eline aldığın anda durur.

ÇEVİR VE ODAKLAN
• Başlatmak için telefonu çevir; eline alınca oturum duraklar
• Ekran kapalıyken de çalışır, pil tasarrufu sağlar
• Her eline alış sayılır: gerçekte ne kadar odaklandığını görürsün
• Çevirme ve katı mod herkese ücretsiz, Pro gerekmez

KATI MOD
• Telefonu mu aldın? Geri bırakmak için 10 saniyen var
• Yoksa oturum başarısız olur ve süresi sayılmaz
• Alışkanlığı kalıcı kılan küçük bir sonuç

POMODORO VE ZAMANLAYICILAR
• Klasik Pomodoro: odak, kısa ve uzun mola
• Geri sayım, aralıklar ve tur kaydeden kronometre, aynı anda birden fazla
• Kendi programların ve hızlı ön ayarlar
• Ekran kapalıyken bile mola ve oturum sonu uyarıları

ALIŞKANLIK KAZAN
• Ana ekranda ilerleme halkalı günlük hedef
• Seriler ve nazik bir günlük hatırlatma
• İlk oturumdan 100 saate kadar 15 başarım
• İş, Ders, Okuma gibi etiketler ve etiket başına süre

İLERLEMENİ GÖR
• Bugün, hafta, ay ve toplam; en iyi gün, günlük ortalama
• 7 ve 30 günlük grafikler, paylaşılabilir hafta kartı
• Tek dokunuşla başlatan ana ekran widget'ı
• Geçmişini dosya olarak dışa ve içe aktar

GİZLİLİK
• Tamamen çevrimdışı çalışır, hesap gerekmez
• Reklam, analiz ve takip yok

VIP — tek seferlik satın alma, abonelik yok:
• Bütün yılının ısı haritası ve aylık rapor (CSV)
• Odak sesleri: yağmur, dalga, şömine, kahverengi ve pembe gürültü
• Seri koruması: haftada bir kaçırılan gün serini bozmaz
• Premium temalar, ek sesler ve sınırsız etiket

Diller: Türkçe, English, Русский, Deutsch, Español, Français, Português, Bahasa Indonesia, हिन्दी, O‘zbek, 简体中文.""",
)

L["id"] = dict(
    title="Stillpoint: Timer Pomodoro",
    short="Telungkupkan ponsel untuk fokus. Mode ketat, runtunan, statistik, tanpa iklan.",
    tagline="Balik ponselmu. Temukan fokusmu.",
    captions=[
        "Telungkupkan ponsel, fokus dimulai",
        "Mode ketat: diangkat terlalu lama, sesi gagal",
        "Target harian dan runtunan yang layak dijaga",
        "Lihat ke mana waktumu sebenarnya pergi",
        "VIP: sekali beli, tanpa langganan",
        "Pomodoro, interval, stopwatch",
        "Suara hujan atau ombak saat fokus",
    ],
    notes="""• Nama baru: Flip Focus kini Stillpoint, dengan ikon baru.
• Mode ketat: ponsel diangkat? Ada 10 detik untuk meletakkannya lagi, atau sesi gagal.
• Mode balik bekerja saat layar mati dan menghemat baterai.
• VIP: peta tahunan, laporan bulanan, suara fokus (hujan, ombak, perapian, derau) dan pelindung runtunan.
• Membalik lebih jelas: mulai dalam 3 detik, penghitung angkat, dan tur singkat dengan tes sensor.""",
    full="""Telungkupkan ponselmu dan mulai bekerja. Stillpoint adalah timer fokus yang sederhana dan jujur: mulai saat kamu membalik ponsel dan berhenti begitu kamu mengangkatnya.

BALIK DAN FOKUS
• Balik ponsel untuk mulai; angkat dan sesi berhenti sejenak
• Bekerja saat layar mati sehingga hemat baterai
• Setiap kali ponsel diangkat dihitung: lihat seberapa fokus kamu sebenarnya
• Mode balik dan mode ketat gratis untuk semua, tanpa Pro

MODE KETAT
• Ponsel terangkat? Kamu punya 10 detik untuk meletakkannya lagi
• Jika tidak, sesi gagal dan waktunya tidak dihitung
• Konsekuensi kecil yang membuat kebiasaan bertahan

POMODORO DAN TIMER
• Pomodoro klasik: fokus, istirahat pendek dan panjang
• Hitung mundur, interval, dan stopwatch dengan putaran, beberapa sekaligus
• Program sendiri dan preset cepat
• Peringatan istirahat dan akhir sesi meski layar mati

BANGUN KEBIASAAN
• Target harian dengan cincin progres di layar utama
• Runtunan dan pengingat harian yang lembut
• 15 pencapaian, dari sesi pertama hingga 100 jam
• Label seperti Kerja, Belajar, atau Membaca dengan waktu per label

LIHAT PROGRESMU
• Hari ini, minggu, bulan, dan total; hari terbaik, rata-rata harian
• Grafik 7 dan 30 hari serta kartu minggu untuk dibagikan
• Widget layar utama dengan mulai sekali ketuk
• Ekspor dan impor riwayat sebagai file

PRIVASI
• Bekerja sepenuhnya offline, tanpa akun
• Tanpa iklan, tanpa analitik, tanpa pelacakan

VIP — sekali beli, tanpa langganan:
• Peta setahun penuh dan laporan bulanan (CSV)
• Suara fokus: hujan, ombak, perapian, derau cokelat dan merah muda
• Pelindung runtunan: satu hari terlewat per minggu tidak memutus runtunan
• Tema premium, suara tambahan, dan label tanpa batas

Bahasa: Bahasa Indonesia, English, Русский, Deutsch, Español, Français, Português, Türkçe, हिन्दी, O‘zbek, 简体中文.""",
)

L["hi"] = dict(
    title="Stillpoint: पोमोडोरो टाइमर",
    short="फ़ोन उल्टा रखें और फ़ोकस करें। सख़्त मोड, स्ट्रीक, आँकड़े, बिना विज्ञापन।",
    tagline="फ़ोन पलटें। फ़ोकस पाएँ।",
    captions=[
        "फ़ोन उल्टा रखें, फ़ोकस शुरू",
        "सख़्त मोड: फ़ोन उठाया तो सत्र विफल",
        "रोज़ का लक्ष्य और बचाने लायक स्ट्रीक",
        "देखें आपका समय असल में कहाँ जाता है",
        "VIP: एक बार ख़रीदें, कोई सदस्यता नहीं",
        "पोमोडोरो, इंटरवल, स्टॉपवॉच",
        "फ़ोकस के दौरान बारिश या लहरों की आवाज़",
    ],
    notes="""• नया नाम: Flip Focus अब Stillpoint है, नए आइकन के साथ।
• सख़्त मोड: फ़ोन उठाया? वापस रखने के लिए 10 सेकंड, वरना सत्र विफल।
• फ़्लिप मोड स्क्रीन बंद होने पर भी काम करता है और बैटरी बचाता है।
• VIP: साल का हीटमैप, मासिक रिपोर्ट, फ़ोकस ध्वनियाँ (बारिश, लहरें, अलाव, नॉइज़) और स्ट्रीक सुरक्षा।
• पलटना अब और साफ़: 3 सेकंड में शुरुआत, उठाने की गिनती और सेंसर जाँच वाला छोटा परिचय।""",
    full="""फ़ोन को उल्टा रखें और काम शुरू करें। Stillpoint एक सरल और ईमानदार फ़ोकस टाइमर है: फ़ोन पलटते ही शुरू होता है और उठाते ही रुक जाता है।

पलटें और फ़ोकस करें
• शुरू करने के लिए फ़ोन पलटें; उठाने पर सत्र रुक जाता है
• स्क्रीन बंद होने पर भी काम करता है, बैटरी बचती है
• हर बार फ़ोन उठाना गिना जाता है: देखें आप कितने केंद्रित थे
• फ़ोन पलटना और सख़्त मोड सबके लिए मुफ़्त, Pro की ज़रूरत नहीं

सख़्त मोड
• फ़ोन उठा लिया? वापस रखने के लिए 10 सेकंड हैं
• वरना सत्र विफल और उसका समय नहीं गिना जाता
• एक छोटा नतीजा जो आदत को पक्का करता है

पोमोडोरो और टाइमर
• क्लासिक पोमोडोरो: फ़ोकस, छोटा और लंबा ब्रेक
• काउंटडाउन, इंटरवल और लैप वाली स्टॉपवॉच, एक साथ कई
• अपने प्रोग्राम और त्वरित प्रीसेट
• स्क्रीन बंद होने पर भी ब्रेक और सत्र ख़त्म होने के अलर्ट

आदत बनाएँ
• होम स्क्रीन पर प्रगति रिंग के साथ दैनिक लक्ष्य
• स्ट्रीक और हल्का दैनिक रिमाइंडर
• पहले सत्र से 100 घंटे तक 15 उपलब्धियाँ
• काम, पढ़ाई, पठन जैसे लेबल और हर लेबल का समय

अपनी प्रगति देखें
• आज, हफ़्ता, महीना और कुल; सबसे अच्छा दिन, दैनिक औसत
• 7 और 30 दिनों के ग्राफ़ और साझा करने लायक हफ़्ते का कार्ड
• एक टैप में शुरू करने वाला होम स्क्रीन विजेट
• इतिहास को फ़ाइल के रूप में एक्सपोर्ट और इंपोर्ट करें

निजता
• पूरी तरह ऑफ़लाइन, खाते की ज़रूरत नहीं
• कोई विज्ञापन, एनालिटिक्स या ट्रैकिंग नहीं

VIP — एक बार की ख़रीद, कोई सदस्यता नहीं:
• पूरे साल का हीटमैप और मासिक रिपोर्ट (CSV)
• फ़ोकस ध्वनियाँ: बारिश, लहरें, अलाव, ब्राउन और पिंक नॉइज़
• स्ट्रीक सुरक्षा: हफ़्ते में एक छूटा दिन स्ट्रीक नहीं तोड़ता
• प्रीमियम थीम, अतिरिक्त ध्वनियाँ और असीमित लेबल

भाषाएँ: हिन्दी, English, Русский, Deutsch, Español, Français, Português, Türkçe, Bahasa Indonesia, O‘zbek, 简体中文.""",
)

L["zh"] = dict(
    title="Stillpoint：番茄钟专注计时器",
    short="把手机扣放即开始专注。严格模式、连续天数、统计，无广告。",
    tagline="扣下手机，找回专注。",
    captions=[
        "把手机扣放，专注开始",
        "严格模式：拿起手机，专注即失败",
        "每日目标和值得守护的连续天数",
        "看清时间都去了哪里",
        "VIP：一次购买，无需订阅",
        "番茄钟、间隔计时、秒表",
        "专注时听雨声或海浪",
    ],
    notes="""• 新名字：Flip Focus 更名为 Stillpoint，并换上新图标。
• 严格模式：拿起手机后有 10 秒放回，否则本次专注失败。
• 翻转模式在熄屏时也能工作，更省电。
• VIP：年度热力图、月度报告、专注背景音（雨声、海浪、壁炉、噪音）和连续天数保护。
• 翻转更清晰：3 秒后开始、拿起次数统计，以及带传感器测试的简短介绍。""",
    full="""把手机屏幕朝下放好，开始工作。Stillpoint 是一款简单、诚实的专注计时器：翻转手机即开始，拿起手机即暂停。

翻转即专注
• 翻转手机开始计时，拿起即暂停
• 熄屏也能工作，更省电
• 每次拿起都会被记录，看清你真正的专注程度
• 翻转和严格模式对所有人免费，无需 Pro

严格模式
• 拿起了手机？你有 10 秒把它放回去
• 否则本次专注失败，时长不计入
• 一点小小的代价，帮你养成习惯

番茄钟与计时器
• 经典番茄钟：专注、短休息、长休息
• 倒计时、间隔计时和带计圈的秒表，可同时运行多个
• 自定义计时方案和快捷预设
• 熄屏时也会提醒休息和结束

养成习惯
• 首页带进度环的每日目标
• 连续天数和温和的每日提醒
• 15 项成就，从第一次专注到 100 小时
• 工作、学习、阅读等标签，按标签统计时长

查看进度
• 今天、本周、本月和累计时长，最佳一天，日均时长
• 7 天和 30 天图表，以及可分享的周卡片
• 一键开始的桌面小部件
• 以文件导出和导入历史记录

隐私
• 完全离线可用，无需账户
• 无广告、无分析、无追踪

VIP——一次购买，无订阅：
• 全年热力图和月度报告（CSV）
• 专注背景音：雨声、海浪、壁炉、棕噪音和粉噪音
• 连续天数保护：每周错过一天不会中断连续天数
• 高级主题、额外提示音和无限标签

语言：简体中文、English、Русский、Deutsch、Español、Français、Português、Türkçe、Bahasa Indonesia、हिन्दी、O‘zbek。""",
)


def check():
    bad = []
    for loc, d in L.items():
        for key, limit in LIMITS.items():
            n = len(d[key])
            if n > limit:
                bad.append(f"{loc} {key}: {n} > {limit}")
        if len(d["captions"]) != 7:
            bad.append(f"{loc}: {len(d['captions'])} captions")
    return bad


if __name__ == "__main__":
    problems = check()
    for loc, d in L.items():
        print(loc, {k: len(d[k]) for k in LIMITS})
    if problems:
        print("\n".join(problems))
        sys.exit(1)
    out = os.path.join(os.path.dirname(__file__), "listing")
    for loc, d in L.items():
        folder = os.path.join(out, PLAY[loc])
        os.makedirs(folder, exist_ok=True)
        for name in ("title", "short", "full", "notes"):
            with open(os.path.join(folder, name + ".txt"), "w") as f:
                f.write(d[name] + "\n")
    print("ok")
