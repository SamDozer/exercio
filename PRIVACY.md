# Privacy Policy

**Exercio — v0.1.0-beta.1**
Last updated: 31 July 2026

## The short version

Exercio does not collect anything. There is no server to collect it to.

Everything you enter — routines, exercises, practice history, ratings, notes,
settings, your Guitar DNA answers — is stored in a database file on your phone
and never leaves it.

## What is stored, and where

All of it lives in a single SQLite database in the app's private storage
directory. Android keeps that directory readable only by Exercio.

| | |
|---|---|
| Routines, sections, exercises | On device |
| Practice history: sessions, attempts, tempos | On device |
| Ratings, quality and fatigue scores, notes | On device |
| Guitar DNA answers | On device |
| Settings: theme, metronome tempo, sound pack | On device |

Uninstalling Exercio deletes all of it. There is currently no backup and no
export, so uninstalling is permanent — see the
[roadmap](ROADMAP.md#later--backups).

## What is not collected

- **No account.** There is no sign-in, no email, no password, no user id.
- **No analytics.** No Firebase, no Google Analytics, no telemetry of any kind.
- **No crash reporting.** If Exercio crashes, only you know.
- **No advertising.** No ad SDK, no ad id, no tracking.
- **No network calls of our own.** The app makes no HTTP requests. It has no
  API to talk to.

This is verifiable rather than promised. The app's entire dependency list is
four external packages — `url_launcher`, `drift_flutter`, `path_provider`,
`uuid` — plus this repository's own code. None of them phones home, and no
networking library is present at all. See
[`apps/guitar_practice_app/pubspec.yaml`](apps/guitar_practice_app/pubspec.yaml).

## The one time data leaves the app

If you add a **video reference** to an exercise and tap it, Exercio hands that
URL to Android, which opens it in your browser or the relevant app. From that
moment the destination's privacy policy applies, not this one — YouTube will
know you watched a YouTube link.

Exercio does not embed, download, cache or proxy anything. It only asks Android
to open a link you saved yourself.

## Android permissions

Four, and each is only for making a sound at the right moment.

| Permission | Why |
|---|---|
| `FOREGROUND_SERVICE` | Keeps the metronome playing when the screen locks |
| `FOREGROUND_SERVICE_MEDIA_PLAYBACK` | The service type Android requires for audio |
| `POST_NOTIFICATIONS` | Shows the metronome's playback notification. **Optional** — deny it and the metronome still works |
| `SCHEDULE_EXACT_ALARM` | Sounds a section or focus target cue at the right second while the screen is locked. **Optional** — deny it and practice works normally |

Exercio requests no permission for the internet, storage, contacts, location,
the microphone or the camera. It cannot access any of them.

The two optional permissions are never requested at launch. `SCHEDULE_EXACT_ALARM`
is only ever requested from an explicit tap in Settings.

## Children

Exercio collects nothing from anyone, of any age.

## If this changes

Two things on the [roadmap](ROADMAP.md) would send data off the device:
**optional cloud sync** and **optional crash reporting**.

Neither exists today. If either is built:

- It will be **opt-in**. The app will keep working fully offline for anyone who
  does not opt in.
- This policy will be updated **before** the feature ships, not after.
- The change will be called out in the release notes and in
  [CHANGELOG.md](CHANGELOG.md), not buried in a diff.

## Contact

Questions, or something here that does not match what the code does:

- Open an issue: https://github.com/SamDozer/exercio/issues
- Security or privacy concerns you would rather not post publicly: see
  [SECURITY.md](SECURITY.md)

If you find a discrepancy between this document and the source, the source is
the truth and the document is a bug. Please report it.
