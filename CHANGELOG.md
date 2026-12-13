# Changelog

## Unreleased

- Exported files are named `stillpoint-history-….csv` and `stillpoint-timers-….json` (were `flip-focus-…`). Old files still import.

## v1.4.0

- **Renamed to Stillpoint** (`com.akiro.stillpoint`): "Flip Focus" was too close to an existing "Focus Flip" app. Timer files exported by Flip Focus still import.
- **Flip mode works with the screen off** on Android: a foreground service reads the motion sensor, so the screen no longer has to stay lit and the battery lasts longer. Face-down detection now handles slanted surfaces and ignores readings while the phone moves.
- **Strict mode** (Settings): a pickup gives 10 seconds to put the phone back (also as a notification); otherwise the session fails and its time doesn't count toward stats or streaks.
- **VIP now includes** a year heatmap and a monthly CSV report, focus sounds (rain, waves, fireplace, brown and pink noise) that play only during focus, and streak freeze (one missed day a week is forgiven).
- Built on stable Flutter 3.50 / Dart 3.14 instead of a dev SDK; release builds are an obfuscated AAB plus per-CPU APKs (`tool/build_release.sh`), about 25 MB per phone instead of 66 MB.
- README, privacy policy and in-app privacy text updated for the background sensor service.
- **Flip states you can read at a glance** (timer design report): the session starts after 3 s face down (lifting cancels it), the pause screen and the session summary show the pickup count, strict mode has a lock badge and a coral countdown ring, a failed session offers "Start again", and each state has its own haptic.
- **Phase colors shared by every mode**: paused amber, failed coral, done green, and a long break that no longer looks like a short one; contrast-tested in all 13 themes.
- **Flip tour**: three steps with a live sensor test before the first flip session (and from Settings); an honest message when the sensor doesn't answer. Breaks say the phone is free.
- VIP is now called "Stillpoint VIP" in Google Play. Build code 18 (17 was an unreleased internal draft).

## Earlier (unreleased in 1.3.x)

- **Four tabs instead of five.** The Focus tab duplicated the Pomodoro mode in Timers; it is gone, and Pomodoro now does everything it did: session labels, flip to focus, the full-screen timer, and counting toward the daily goal and stats. Pomodoro moved next to Timer in the mode switcher so it is never cut off on narrow phones.
- **Finished screen shows the result**: "Session complete", the time spent, the label/project, and the daily goal progress, instead of a bare 00:00.
- **Compact Stats**: today first and big with the streak and goal bar, then two tiles per row (three on wide screens) instead of one large card per number; an empty state replaces rows of "0 min" before the first session.
- Fixed: the account card squeezed the name to "Пользо…" and broke "Бесплатный план" over two lines on 360 dp phones; the plan is now a pill under the name.

## v1.3.2

- Sign-in and sync are hidden in builds without a backend; VIP works through Google Play alone, with "Restore purchases" in Themes.
- The account card shows VIP for owners who are not signed in.
- Dependency updates (Android: compileSdk 37, AGP 9.1.1).

## v1.1.0 - Flip, Goals and Growth

- Added **flip to focus**: with flip mode on (Settings, default on for phones), a session waits until the phone lies face down, pauses and counts an interruption when it is picked up during focus, and resumes when it is put back down. The screen goes black while face down. Breaks are never interrupted. Finished screens show the interruption count.
- Added **background session notifications**: when the app leaves the foreground mid-session, a live system countdown plus break/back-to-focus/finish alerts are scheduled, and cancelled on return. Previously Android could freeze the app and the end-of-session sound never played. Alerts use exact alarms when "Alarms & reminders" is allowed (the app explains this once) and fall back to inexact delivery otherwise. The in-app sound is skipped while a system alert is responsible, so it never rings twice.
- Fixed: the three completion sounds peaked at about -40 dBFS and were barely audible on phones; all sounds are now normalized to -3 dBFS.
- Added a **daily goal** (home screen ring, configurable or off) and a **daily reminder** that only fires on days the goal isn't met yet, mentioning the current streak.
- Added **session labels** (Work / Study / Reading built in, custom labels) with a per-label breakdown in Stats. Free: up to 5 labels; VIP: unlimited.
- Added **achievements** (15, derived from history so they never drift from the data) with an unlock toast; existing users aren't flooded with toasts for what they had already earned.
- Added **share my week**: a generated image card with this week's total, a 7-day chart and the streak, shared with a store link.
- Added an Android **home-screen widget**: today's progress toward the goal, streak, and a one-tap start for the last timer length.
- Added an in-app **review prompt**, asked once, right after the third finished session.
- **VIP** now unlocks Amber Gold plus two new themes (Forest Night, Ocean Deep), two new completion sounds (Singing bowl, Wood block) and unlimited labels. VIP themes are listed (locked) for everyone so users can see what the purchase includes.
- Added **Spanish, Portuguese, German, Turkish, Indonesian, Hindi, French and Simplified Chinese**; a test now keeps every language in sync with the English template. (Play Console's automatic translation only covers Android string resources, not the Flutter UI, so these are shipped in the app instead.)
- "Pomodoro" is now mentioned in the focus description and share texts (main store search term for this category).
- Privacy policy (in-app and PRIVACY.md) updated for flip mode, notifications, exact alarms, the widget and synced labels.

## Unreleased (before v1.1.0)

- Fixed: the in-app Privacy Policy screen told users "Payments, subscriptions, and VIP purchases are not available in this beta" - false, since VIP billing is fully implemented and live. Rewrote it to accurately describe the one-time Google Play purchase, and added the missing disclosure that purchase token/product id/entitlement status are stored server-side for VIP buyers.
- Hardened `SessionLocalStorage.append` to upsert by id instead of always prepending - not reachable today (every session id comes from a fresh start timestamp), but would have silently duplicated history entries once import/export (already on the backlog) lets the same id be saved twice.

- Redesigned the shared UI system (`AppTheme`, buttons, cards, chips, inputs, nav bar, list tiles): every one of the 4 themes now goes through one builder, so they all get the same complete type scale and component styling - previously only `dark` defined a text theme, input theme, and nav bar theme at all, and `softLight`/`cleanGrey`/`amberGold` silently fell back to plain Material defaults. Cards now have a subtle hairline border instead of being flat color fills.
- Fixed: the fullscreen timer and focus screens completely ignored the selected theme - background and the giant countdown clock's text color were hardcoded to the `dark` theme's colors. On `softLight` this made the clock nearly unreadable (near-white text on its own hardcoded dark background, clashing with everything else on screen). All 4 themes now render correctly there.

- Fixed: resuming a timer/focus session that was paused when the app died no longer force-starts it running again - `wasRunning` on the checkpoint is now actually respected.
- Fixed: "Delete all sessions" now mirrors every deleted id to the server for signed-in users, so they don't silently come back on the next sync.
- Fixed: a revoked VIP entitlement (refund, failed re-verification) now immediately stops applying the Amber Gold theme instead of continuing to render it forever; re-granting VIP re-applies it automatically with no action needed.
- Fixed: VIP status no longer leaks across sign-out/sign-in - it's cleared on sign-out and account deletion, and refreshed for the account actually being signed into (previously a stale cached value from a prior session/account could persist until the next cold app launch).
- Fixed: "Test sound" and every completion sound name (Soft Bell, Digital Ping, Calm Chime, Silent) were hardcoded in English and showed up untranslated in the Russian UI; both are now localized.
- Housekeeping: bumped `package_info_plus`/`intl` patch versions, which removes half of the Kotlin-Gradle-Plugin deprecation warning at build time; the remainder (`wakelock_plus`) is blocked on that package's own upstream migration, not something fixable here (see BACKLOG.md).
- Housekeeping: completed the two outstanding pre-release security reviews from BACKLOG.md (auth/billing implementation, and the refresh-token rotation/reuse-detection design) - both reviewed sound, see BACKLOG.md for details.

- Moved onto `~/Projects/platform-server`, a shared multi-tenant backend (Node/Express/PostgreSQL/Prisma) instead of a Stillpoint-specific server: email/password accounts, rotating refresh tokens, generic session history sync, account deletion, and Google Play Billing purchase verification. See `platform-server/README.md`. Accounts remain fully optional; the app works offline without one.
- Added real sign-in/create-account UI, session sync to the backend when signed in, and a "Delete account" flow (Account screen).
- Added a real Google Play Billing VIP purchase (`vip_lifetime`) unlocking a new "Amber Gold" theme, server-verified before any entitlement is granted.
- Updated `PRIVACY.md` and the in-app privacy policy to describe what account/sync/billing data is sent to the server, and how to delete it.
- Added a full local session History screen (Stats → View all) with delete-single and delete-all, both behind a confirmation dialog.
- Added timer/focus session recovery: an in-progress session is checkpointed locally and, after a killed/restarted app, can be resumed or discarded as a partial session on next launch.
- Added inline validation messaging for invalid custom timer minutes instead of silently ignoring bad input.
- Added 25 minutes to the quick-select timer chips so the default duration is always visible as a choice.
- Hardened local session loading so corrupted stored entries are skipped instead of crashing history/statistics.
- Cleaned beta metadata for Android, web, and macOS.
- Clarified account, VIP, payment, cloud, privacy, timer stop, and rolling week wording.
- Added beta privacy, release checklist, and license decision documentation.
- Added roadmap and backlog documentation for post-v0.1 features without enabling fake future flows.

## v0.1.0 - Planned Local Beta

- Local-first focus timer.
- Preset and custom normal timer.
- Focus/break cycle timer.
- Completed and partial local session saving.
- Local history and statistics.
- Theme and language persistence.
- English and Russian localization.
- No account, backend, cloud sync, payments, or real VIP features.
