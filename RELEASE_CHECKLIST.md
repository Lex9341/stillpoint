# Stillpoint Beta Release Checklist

Last verified: 2026-07-05, by an automated pass (real commands run, not
self-reported) - see notes on each item. Items marked ⛔ need a resource
this machine doesn't have (a Google Play Console account, a real production
host/domain, or a physical phone) and must be finished by a human.

- [x] App name is correct — "Stillpoint" (`pubspec.yaml`, Android manifest `android:label`)
- [x] Package ID is final — `com.akiro.stillpoint` (applicationId; Kotlin namespace stays `com.akiro.stillpoint`)
- [x] Version is configured — `1.0.0+2`
- [x] App icon exists — custom 1024×1024 source art, real per-density `ic_launcher.png` mipmaps generated (not the default Flutter logo)
- [x] README complete
- [x] ROADMAP exists — substantive, describes real shipped v0.6.0 accounts/sync/VIP work
- [x] BACKLOG exists
- [x] CHANGELOG exists
- [x] PRIVACY.md complete — fixed a stale claim during this pass: it said "no payments/VIP" while the VIP purchase flow is fully implemented and server-verified; rewritten to accurately describe what Google Play/the backend store
- [x] License decision complete — `LICENSE` added (All Rights Reserved)
- [x] Login and payment/VIP flows are real, not fake — verified by reading `billing_repository.dart`/`auth_repository.dart`: `hasVip` is only ever set from the server's `/v1/billing/entitlement` and `/v1/billing/google/verify` responses, never unlocked client-side
- [ ] ⛔ Backend deployed with production secrets and behind TLS — `platform-server` currently runs locally with dev-style secrets; no production host/domain exists yet to deploy to
- [ ] ⛔ Google Play Console `vip_lifetime` product and service account configured — requires a Google Play Developer account
- [x] Security review of auth/billing implementation completed — tokens live in `flutter_secure_storage` (OS keychain/keystore), not `SharedPreferences`; backend hashes passwords with bcrypt and refresh tokens with HMAC (see `platform-server`); no fake/mock/stub markers found in auth or billing code
- [x] Timer works — covered by `session_repository_test.dart`, `widget_test.dart`; confirmed live by actually launching the Linux build (see desktop test below)
- [x] Focus/break cycles work — covered by `session_repository_test.dart`
- [x] Partial sessions save correctly — checkpoint round-trip test passes (`session_repository_test.dart`)
- [x] Stats load correctly — `history_screen_test.dart` (11 cases); live launch showed real prior sessions loading correctly
- [x] Corrupted local storage does not crash app — explicit tests: "corrupted timer session JSON is skipped safely", "corrupted focus session JSON is skipped safely", "malformed stored session list returns empty history safely" (all pass)
- [x] Theme persists — `app_preferences_repository_test.dart`
- [x] Language persists — `app_preferences_repository_test.dart` + `widget_test.dart` ("Settings language picker changes the app locale", Russian locale test)
- [ ] ⛔ Sound setting tested manually — needs a physical device/real speaker, not verifiable from here
- [x] Arch Linux sound dependencies documented/tested — `gstreamer`, `gst-plugins-base/good/bad/ugly`, `gst-libav` all confirmed installed (`pacman -Q`) on this dev machine
- [ ] ⛔ Vibration setting tested manually — needs a physical phone
- [ ] ⛔ Keep-screen-awake tested manually — needs a physical phone
- [x] Android APK builds — `flutter build apk --release` succeeds (55.2 MB), signed with the real release keystore (`android/key.properties`), not falling back to debug signing
- [x] Linux build works — `flutter build linux` succeeds
- [ ] ⛔ Manual phone test completed — no physical Android device available here
- [x] Manual desktop test completed — actually launched `build/linux/x64/release/bundle/flip_focus` on this machine's real Wayland session and screenshotted it: app opens, renders the timer screen with correct default (25 min) and real previously-recorded session history, no crash. The `libsecret_error: KeyringLocked` warnings in the log are the expected, handled case documented in `token_store.dart` (locked login keyring), not a bug.
