# Guitar Practice

An open-source, offline-first Android application for structuring, running, and
tracking focused guitar practice sessions.

**Core principle:** practice content is data; application capabilities are
features. Sections such as "Triads" or "Alternate Picking" are user-editable
content, never hard-coded screens.

> The product name is provisional. Display name, logo, and artwork are supplied
> by the branding profile of the theme system and can change without touching
> application logic.

## Status

Under active development. Stage 0 of 11 — see
[the architecture spec](docs/superpowers/specs/2026-07-27-guitar-practice-design.md).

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

To produce an Android artifact:

```bash
flutter build apk --debug
```

Install it on a device yourself. This project deliberately does not deploy
builds automatically to physical hardware.

## Licence

MIT — see [LICENSE](LICENSE).
