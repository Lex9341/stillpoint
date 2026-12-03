# Stillpoint Backlog

This backlog captures future work planned after v0.1. Items are grouped by priority and dependency level.

## Next Local-First Work

- [x] Build full session history screen.
- [ ] Add session details screen.
- [x] Add delete single session.
- [x] Add delete all local sessions with confirmation.
- [x] Add export local sessions to file.
- [x] Add import local sessions from file.
- [x] Add tests for delete.
- [x] Add tests for export/import.
- [ ] Update privacy docs for delete/export/import behavior.

## Statistics

- [x] Add chart component for daily focus time.
- [x] Add chart component for last 7 days.
- [ ] Add calendar week option or clearly keep rolling-week wording everywhere.
- [ ] Add month detail view.
- [x] Add streak calculation.
- [ ] Add focus/timer filter.
- [ ] Add finished/partial filter.
- [ ] Add date-boundary tests.

## Timer Reliability

- [x] Persist running timer state locally.
- [x] Restore active timer after app restart if safe.
- [x] Autosave checkpoints while timer is running.
- [ ] Add lifecycle tests for background/resume behavior.
- [ ] Add manual QA cases for process death.
- [ ] Decide how to handle abandoned timers.

## UX and Accessibility

- [x] Add custom timer validation message.
- [ ] Add editable timer presets.
- [ ] Add focus plan presets.
- [ ] Improve desktop navigation.
- [ ] Add onboarding/help screens.
- [ ] Add accessibility pass for large text.
- [ ] Add contrast review for all themes.

## Local Personalization

- [ ] Add more free themes.
- [ ] Add optional custom colors.
- [ ] Add sound selection if platform APIs allow.
- [x] Add local goals (daily goal, v1.1.0).
- [x] Local reminders and notification permissions (daily reminder + session alerts, v1.1.0).

## Documentation and Release

- [ ] Choose license.
- [ ] Add final `LICENSE`.
- [ ] Prepare public privacy policy URL.
- [x] Prepare store metadata (`store_listing/listing.json`, 8 languages).
- [ ] Prepare screenshots.
- [ ] Complete Android manual QA.
- [ ] Complete Linux manual QA.
- [ ] Verify signing key process without committing secrets.
- [x] Resolve or document Kotlin Gradle Plugin warning before public release: bumping `package_info_plus` to 10.2.0 (patch-level, already within the existing `^` constraint) removed its half of the warning. `wakelock_plus` is the only one left and is already on the latest published version (`^1.6.1`) - its KGP migration is blocked on the upstream maintainer, not something to fix here. Re-check `flutter pub outdated` periodically; nothing else to do until they ship a Built-in-Kotlin-compatible release.

## Account, Sync, and Billing (v0.6.0 - Implemented)

- [x] Decide whether accounts are needed (yes, optional).
- [x] Design and build backend architecture: moved onto the shared, multi-tenant `~/Projects/platform-server` (Node/Express/PostgreSQL/Prisma) instead of a bespoke per-app backend.
- [x] Design sync approach (append-only local-first, best-effort mirror, merge on sign-in - no update-conflict resolution needed since sessions are immutable once saved).
- [x] Design and build account deletion flow (password re-entry, server-side cascade).
- [x] Update privacy/legal docs before implementation (`PRIVACY.md`, in-app privacy screen).
- [x] Choose purchase model: single non-consumable `vip_lifetime` product.
- [x] Choose billing provider: Google Play Billing.
- [x] Design and build entitlement storage and server-side verification (never trusts the client).
- [x] Add security review before any public/production release: reviewed `token_store.dart` (access/refresh tokens live in `flutter_secure_storage`, i.e. platform Keychain/Keystore, never `SharedPreferences`), `billing_repository.dart` (VIP is only ever set from a server response, never unlocked client-side), and `api_client.dart` (project key + bearer token attached via `--dart-define`, no secrets hardcoded in source). No fake/mock/stub markers found in auth or billing code paths. Also found and fixed a real gap during this pass: VIP status wasn't reset on sign-out or refreshed on sign-in, so it could leak between accounts within one app session (see CHANGELOG).
- [ ] Design user data export flow (still open; separate from the sync upload path).
- [x] Add security review specifically of the token rotation/reuse-detection design: reviewed `platform-server/src/lib/tokens.ts` - `rotateRefreshToken` revokes the presented token and issues a new one on every refresh; if an already-revoked (i.e. previously-rotated) token is presented again, the whole token family for that user is revoked immediately (`revokeAllForUser`), which is the correct reuse-detection response to a stolen/replayed refresh token. Sound as designed.

## Not Yet Implemented

- [ ] Social login (Google/Apple/etc. sign-in) - only email/password exists today.
- [ ] Apple In-App Purchase / Stripe - only Google Play Billing exists today.
- [ ] Real subscriptions (only a one-time non-consumable purchase exists today).
- [ ] Analytics.
- [ ] Crash reporting.
- [ ] Multi-device conflict handling beyond last-write-wins-by-immutability (fine today since sessions can't be edited, would need revisiting if that ever changes).

## After v1.1.0 (growth release)

- [ ] Verify flip mode on real phones of different makers (accelerometer axis/noise differs; thresholds are -7 / -3 m/s² with 0.4 s / 0.3 s holds in `FlipStateMachine`).
- [ ] Native-speaker review of the es/pt/de/tr/id/hi translations and store listings.
- [ ] Custom notification sounds per completion sound (needs `res/raw` copies + one channel per sound; alerts use the system default sound today).
- [ ] iOS: home-screen widget (WidgetKit extension) and flip mode testing on device.
- [ ] Optional onboarding screen explaining flip mode on first launch.
- [ ] Consider a flip-mode achievement ("10 sessions with zero pick-ups").

## Done in 1.4.0

- [x] Strict mode with failed sessions.
- [x] Flip mode with the screen off (Android foreground service).
- [x] VIP: year heatmap, monthly report, focus sounds, streak freeze.

## Open after 1.4.0

- [ ] Server-side VIP verification once the backend is deployed.
- [ ] Study groups / leaderboards (needs the backend).
- [ ] iOS: AAC focus sounds and a background flip solution.
- [ ] Native-speaker review of de, es, fr, pt, tr, id, hi, uz, zh.
- [ ] Merge the flip-mode notification with the session progress notification (two show during a flip session on Android).

