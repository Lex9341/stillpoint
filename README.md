# Stillpoint

Stillpoint (formerly Flip Focus) is a Flutter focus timer built around one
habit: put the phone face down and leave it there. It works fully offline;
an account is optional.

Google Play id: `com.FlipFocus.Akiro` (kept from Flip Focus so the app updates in place) · version 1.4.0.

## What it does

- **Flip to focus.** A session starts when the phone lies face down and
  pauses when it is picked up. On Android a foreground service reads the
  accelerometer, so this works with the screen off (no need to keep the
  screen lit). Detection uses the share of gravity on the screen axis, so a
  slanted desk still counts as face down; readings while the phone moves are
  ignored.
- **Strict mode** (Settings). A pickup starts a 10-second countdown, shown
  in the app and as a notification. If the phone isn't face down again in
  time, the session fails: its time doesn't count toward stats or streaks.
- **Timers:** countdown, Pomodoro, intervals, stopwatch with laps, several
  timers at once, a program editor and a library of saved programs.
- **Stats:** today, 7 days, month, all time, best day, streaks, 30-day chart,
  labels, achievements, a shareable week card, history with delete and
  JSON export/import.
- **VIP** (one-time Google Play purchase): year heatmap and a monthly CSV
  report, focus sounds (rain, waves, fireplace, brown and pink noise) that
  play only during focus, streak freeze (one missed day per week is
  forgiven), premium themes, extra sounds, unlimited labels.
- 11 languages: en, ru, de, es, fr, pt, tr, id, hi, uz, zh.
- Home-screen widget, daily reminder, daily goal.

Optional accounts and sync need the separate `platform-server` backend and
are hidden in builds that don't set `API_BASE_URL` (see
`lib/data/network/api_client.dart`).

## Develop

Requires the **stable** Flutter channel (3.50+, Dart 3.14+).

```sh
flutter pub get
flutter analyze
flutter test
flutter run
```

Linux sound playback uses GStreamer through `audioplayers`. On Arch Linux:

```sh
sudo pacman -S --needed gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav
```

## Store page

Texts, screenshots and feature graphics for Google Play live in `store/`:

```sh
python3 store/listing.py              # texts, checks Play limits
flutter test test/store --tags store --run-skipped --update-goldens   # raw screenshots
python3 store/make_store_assets.py    # captioned screenshots + feature graphics
```

Icon sources: `store/brand/icon.svg` (render with rsvg-convert, then
`dart run flutter_launcher_icons`).

## Release build

```sh
tool/build_release.sh
```

It runs analyze and tests, then builds:

- `build/app/outputs/bundle/release/app-release.aab`, which you upload to
  Google Play. Play delivers only the phone's own CPU code (about 25 MB for
  arm64), not the 66 MB universal APK.
- per-CPU APKs for testers (`app-arm64-v8a-release.apk` fits almost every
  modern phone).

Dart code is obfuscated. Keep `build/symbols/` for each released version to
read crash stack traces (`flutter symbolize`).

Never commit signing keys: `android/key.properties`, `*.jks` and
`*.keystore` must stay private.

## Known limitations

- Focus sounds are OGG Vorbis (seamless loops on Android, Linux). iOS can't
  play OGG; convert them before an iOS release.
- On iOS flip mode still needs the screen on (no background sensor service).
- The VIP purchase is checked with Google Play on the device. Server-side
  verification exists in the sync code but needs the backend deployed.
- Translations other than English and Russian have not been reviewed by
  native speakers.
- Some phone makers (Xiaomi, Huawei, some Samsung modes) stop background
  services aggressively; if flip mode stops with the screen off, exempt the
  app from battery optimization.

## Docs

- [CHANGELOG.md](CHANGELOG.md)
- [PRIVACY.md](PRIVACY.md)
- [ROADMAP.md](ROADMAP.md), [BACKLOG.md](BACKLOG.md)
- [MANUAL_QA.md](MANUAL_QA.md), [RELEASE_CHECKLIST.md](RELEASE_CHECKLIST.md)
- Old audit reports from the Flip Focus beta: `docs/archive/`

## Reporting bugs

Include the device model, Android version, app version, language, the timer
settings, whether flip/strict mode were on, steps, expected and actual
result. Never attach signing files.
