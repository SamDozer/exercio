# Exercio

An open-source, offline-first Android application for structuring, running, and
tracking focused guitar practice sessions.

**Core principle:** practice content is data; application capabilities are
features. Sections such as "Triads" or "Alternate Picking" are user-editable
content, never hard-coded screens.

Everything works with no network. There is no account, no cloud, no telemetry,
and no model: the routine generator is a deterministic local function of the
answers you give it.

## Status

Stage 11 of 11 complete — the MVP feature set is frozen and the release
candidate is built. Physical validation on hardware is outstanding.

See [the architecture spec](docs/superpowers/specs/2026-07-27-guitar-practice-design.md).

The Dart package directories and the Android `applicationId` still read
`guitar_practice`. That is deliberate: an `applicationId` is an app's identity
to Android, so changing it would make the next build a different app and an
existing install would not upgrade.

## Toolchain

| Tool | Version |
|---|---|
| Flutter | 3.44.8 (stable) |
| Dart | 3.12.2 |

Dart 3.6.0 or higher is required — this repository uses pub workspaces.

## Layout

    apps/guitar_practice_app         Flutter app; composition root
    packages/practice_core           Pure Dart. Domain models and session reducers.
    packages/practice_data           Pure Dart. drift schema and repositories.
    packages/practice_audio_api      Pure Dart. Metronome and cue contracts.
    packages/practice_audio_android  Flutter plugin. Kotlin audio engine.
    tools/arch_check                 Dependency-rule checker, run in CI.

`practice_core` depends on nothing. Dependency direction is enforced by
`tools/arch_check` in CI, not by convention.

## Build

```bash
flutter pub get
dart analyze
dart run tools/arch_check/bin/arch_check.dart
```

To produce Android artifacts:

```bash
flutter build apk --release --split-per-abi
```

```bash
flutter build appbundle --release
```

Install them on a device yourself. This project deliberately does not deploy
builds automatically to physical hardware.

## Release signing

Release builds are signed with a keystore this repository never contains.
Create `apps/guitar_practice_app/android/key.properties` — already gitignored —
with:

    storeFile=/absolute/path/to/exercio-release.jks
    storePassword=...
    keyAlias=exercio
    keyPassword=...

Without it the release build falls back to the debug keys so compatibility
testing still works, and says so during the build. A debug-signed artifact is
installable but **not publishable**.

## Android support

| | |
|---|---|
| minSdk | 24 (Android 7.0) — Flutter's supported floor |
| targetSdk | 36 (Android 16) — meets Google Play's 31 Aug 2026 requirement |
| compileSdk | 36 |
| ABIs | armeabi-v7a, arm64-v8a, x86_64 |

Two platform behaviours are worth knowing about:

- **The metronome** runs in a `mediaPlayback` foreground service started while
  the app is visible, which is what lets it keep sounding after the screen
  locks under [Android 17 background audio
  hardening](https://developer.android.com/about/versions/17/changes/bg-audio).
- **Background target cues** are `USAGE_ALARM` sounds from an `AlarmManager`
  broadcast. On Android 17 that path needs the user-granted
  `SCHEDULE_EXACT_ALARM` permission to be audible while the app is backgrounded
  and the metronome is off. Denied, foreground practice is unaffected.

## Licence

MIT — see [LICENSE](LICENSE).
