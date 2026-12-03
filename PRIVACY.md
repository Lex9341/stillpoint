# Stillpoint Privacy Policy

## Overview

Stillpoint is local-first. It works fully offline without an account. Creating an account is optional and only adds cross-device sync of your session history.

## What Data Is Stored Locally

Stillpoint always stores data on the user's device first, using local app storage, whether or not an account exists. Stored data may include:

- Timer sessions.
- Focus sessions.
- Settings.
- Language choice.
- Theme choice.
- Sound preference.
- Vibration preference.
- Keep-screen-awake preference.
- Flip mode, notification, daily goal and daily reminder preferences.
- Session labels you create (for example "Work" or "Study") and the label of each session.
- How many times the phone was picked up during a flip-mode session.
- Which achievements you have already been shown.

Stillpoint stores this data conceptually in the app's local device storage through Flutter's `SharedPreferences` APIs.

## What Data Is Stored on the Server (Only If You Create an Account)

If, and only if, a user chooses to create an account, the backend server stores:

- Email address.
- A hashed password (bcrypt). The plain-text password is never stored.
- Timer and focus session history, including each session's label and pick-up count, so it can sync across devices signed into the same account.

No data is sent to the server unless the user explicitly registers or signs in.

## Account, Sync, and Deletion

Accounts are optional. Signing in enables session history sync across devices; it does not change how the app behaves otherwise.

Users can permanently delete their account and all associated server-side data at any time from Account -> Delete account. This requires re-entering the account password and cannot be undone.

Deleting an account does not delete local session history stored on the device; that remains a separate, explicit action (clearing history locally, clearing app data, or uninstalling the app).

## Payments and VIP Status

Stillpoint offers a single optional one-time purchase ("VIP lifetime unlock") through Google Play. If you buy it:

- Google Play processes the payment; Stillpoint never sees or stores your payment details (card number, etc.).
- The app asks Google Play, on your device, whether your Google account owns VIP, and remembers the answer locally so VIP also works offline. A refund made through Google Play removes VIP on the next start.
- If you are signed in to a Stillpoint account, the app also sends the purchase token to our server, which checks it with Google Play's API and links VIP to your account (so it follows you to other devices). The server stores the purchase token, product id and entitlement status. Without an account nothing about the purchase leaves your device except to Google Play.

No subscriptions are offered - it is a single non-consumable purchase.

## Analytics and Crash Reporting Status

No analytics or crash reporting is currently implemented in the app.

## Local Device APIs

Sound, vibration, and keep-screen-awake behavior use local device APIs where supported by the platform. These settings do not require an account or server.

- **Motion sensor (flip mode).** During a flip-mode session the app reads the accelerometer to detect whether the phone lies face down. On Android this also works with the screen off: a foreground service (always shown as a "Focus in progress" notification) reads the sensor and keeps the processor awake until the session ends. Readings are processed on the device only and are never stored or sent anywhere. Flip mode can be turned off in Settings.
- **Focus sounds (VIP).** Played from files inside the app; nothing is streamed.
- **Notifications.** Session countdown/break/finish notifications and the optional daily reminder are scheduled locally on the device by the operating system. No push service or server is involved.
- **Alarms & reminders (Android).** If you allow it, the app uses Android's exact-alarm permission only so session alerts fire on time.
- **Home-screen widget (Android).** The widget shows today's focus progress, goal and streak from data already stored on the device.

## Data Deletion

Users can delete local Stillpoint data by clearing the app data through the operating system or uninstalling the app. Platform backups may behave differently depending on device settings. This is separate from deleting an account on the server (see above).

## Future Changes

If future versions add analytics or crash reporting, this privacy policy must be updated before those features are released.
