<div align="center">

<img src="docs/images/icon.png" width="112" alt="Stillpoint icon">

# Stillpoint

**Flip the phone. Find your focus.**

A quiet, honest focus timer: put your phone face down and it starts,
pick it up and it pauses. Offline, no account, no ads, no subscription.

<a href="https://play.google.com/store/apps/details?id=com.FlipFocus.Akiro"><img src="https://play.google.com/intl/en_us/badges/static/images/badges/en_badge_web_generic.png" height="72" alt="Get it on Google Play"></a>

![Version](https://img.shields.io/badge/version-1.4.0-CCFF33?style=flat-square&labelColor=15170F)
![Platform](https://img.shields.io/badge/platform-Android-CCFF33?style=flat-square&labelColor=15170F&logo=android&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-3.50-CCFF33?style=flat-square&labelColor=15170F&logo=flutter&logoColor=white)
![Languages](https://img.shields.io/badge/languages-11-CCFF33?style=flat-square&labelColor=15170F)
![Offline](https://img.shields.io/badge/offline-first-CCFF33?style=flat-square&labelColor=15170F)

<sub>Formerly <b>Flip Focus</b>.</sub>

</div>

<p align="center">
  <img src="docs/images/screen-1.jpg" width="19%" alt="Flip to focus">
  <img src="docs/images/screen-2.jpg" width="19%" alt="Strict mode">
  <img src="docs/images/screen-3.jpg" width="19%" alt="Timer modes">
  <img src="docs/images/screen-4.jpg" width="19%" alt="Stats">
  <img src="docs/images/screen-5.jpg" width="19%" alt="VIP year heatmap">
</p>

## Why Stillpoint

| | |
|---|---|
| 📱 **Flip to focus** | Face down starts the session after 3 s, picking the phone up pauses it. Works with the screen off. |
| 🔒 **Strict mode** | Picked it up? 10 seconds to put it back, or the session fails and its time doesn't count. |
| ⏱ **Every timer in one place** | Pomodoro, countdown, intervals, stopwatches with laps, programs and quick presets. |
| 📊 **Honest stats** | Only face-down time counts. Pickups are shown as a mirror of your attention, not a penalty. |
| 🕊 **Private by design** | Fully offline, no account, no analytics, no tracking, no ads. |
| 💎 **VIP once, not monthly** | One purchase unlocks the year heatmap, CSV report, focus sounds and streak freeze. Flip and strict mode stay free. |

## Features

**Focus**
- Flip mode with a 3-second start countdown, pickup counter and a short tour with a live sensor test
- Strict mode with a countdown ring and a notification, plus "Start again" after a failed session
- Breaks never need a flip; each state has its own color, text and vibration

**Timers**
- Pomodoro (focus, short and long breaks), countdown, intervals with rounds
- Several stopwatches at once with laps, best and worst lap highlighted
- Program editor, saved library, quick presets

**Habit and stats**
- Daily goal ring, streaks and a gentle daily reminder
- Today / week / month / all-time totals, best day, 30-day chart, labels
- 15 achievements, a shareable week card, home-screen widget
- History export and import

**VIP** (one-time purchase in Google Play)
- Year heatmap and monthly CSV report
- Focus sounds: rain, waves, fireplace, brown and pink noise
- Streak freeze, premium themes, extra sounds, unlimited labels

**Languages:** English, Русский, Deutsch, Español, Français, Português, Türkçe,
Bahasa Indonesia, हिन्दी, O‘zbek, 简体中文.

## How flip mode works

On Android a foreground service reads the accelerometer only during a focus
session, so the screen can turn off. Face down is the share of gravity on the
screen axis (so a slanted desk still counts), with a hold time and two
thresholds so a bump on the desk does not flap the state. Readings while the
phone is moving are ignored. The service stops as soon as the session ends.

## Tech

Flutter 3.50 (stable) · Dart 3.14 · Kotlin foreground service for the sensor ·
`shared_preferences` storage · Google Play Billing · 230+ unit, widget and
golden tests · WCAG contrast checks for all 13 themes.

<details>
<summary><b>Develop</b></summary>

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

Optional accounts and sync need the separate `platform-server` backend and
are hidden in builds that don't set `API_BASE_URL`
(see `lib/data/network/api_client.dart`).

A QA copy that installs next to the Play version (`com.FlipFocus.Akiro.qa`,
"Stillpoint ТЕСТ", billing disabled):

```sh
flutter build apk --release --target-platform android-arm64 --android-project-arg=qa=true
```

</details>

<details>
<summary><b>Store page</b></summary>

Texts, screenshots and feature graphics for Google Play live in `store/`:

```sh
python3 store/listing.py              # texts, checks Play limits
flutter test test/store --tags store --run-skipped --update-goldens   # raw screenshots
python3 store/make_store_assets.py    # captioned screenshots + feature graphics
```

Icon sources: `store/brand/icon.svg` (render with rsvg-convert, then
`dart run flutter_launcher_icons`).

</details>

<details>
<summary><b>Release build</b></summary>

```sh
tool/build_release.sh
```

It runs analyze and tests, then builds the AAB for Google Play
(`build/app/outputs/bundle/release/app-release.aab`, about 25 MB per phone)
and per-CPU APKs for testers. Dart code is obfuscated: keep `build/symbols/`
for each released version to read crash stack traces (`flutter symbolize`).

Never commit signing keys: `android/key.properties`, `*.jks` and `*.keystore`
must stay private.

</details>

<details>
<summary><b>Known limitations</b></summary>

- Focus sounds are OGG Vorbis; iOS can't play OGG, convert them before an iOS release.
- On iOS flip mode still needs the screen on (no background sensor service).
- The VIP purchase is checked with Google Play on the device; server-side verification needs the backend deployed.
- Translations other than English and Russian have not been reviewed by native speakers.
- Some phone makers stop background services aggressively; if flip mode stops with the screen off, exempt the app from battery optimization.

</details>

## Docs

[Changelog](CHANGELOG.md) · [Privacy policy](PRIVACY.md) · [Roadmap](ROADMAP.md) ·
[Backlog](BACKLOG.md) · [Manual QA](MANUAL_QA.md) · [Release checklist](RELEASE_CHECKLIST.md)

**Reporting bugs:** open an issue with the device model, Android version, app
version, language, timer settings, whether flip/strict mode were on, steps,
expected and actual result. Never attach signing files.

## License

© 2026 akiro. All rights reserved: the source is public for viewing only,
see [LICENSE](LICENSE).
