# Contributing to Exercio

Thanks for looking. Bug reports from real phones are the most valuable thing
right now — Exercio has been tested by one person on one device.

## Getting set up

| Tool | Version |
|---|---|
| Flutter | 3.44.8 (stable) |
| Dart | 3.12.2 |
| JDK | 17 |
| Android SDK | platform 36, build-tools 36 |

Dart 3.6+ is required: this repository is a **pub workspace**, so one
`flutter pub get` at the root resolves every package.

```bash
flutter pub get
```

```bash
flutter run
```

Run from the repository root or from `apps/guitar_practice_app` — either works.

## Project structure

    apps/guitar_practice_app         Flutter app; composition root
    packages/practice_core           Pure Dart. Domain models and session reducers.
    packages/practice_data           Pure Dart. drift schema and repositories.
    packages/practice_audio_api      Pure Dart. Metronome and cue contracts.
    packages/practice_audio_android  Flutter plugin. Kotlin audio engine.
    tools/arch_check                 Dependency-rule checker.

### The one rule that matters

**`practice_core` depends on nothing.** Not Flutter, not drift, not the
platform, not a theme. It holds the domain model and the pure reducers, and it
must stay testable with plain `dart test`.

The direction is enforced mechanically:

```bash
dart run tools/arch_check/bin/arch_check.dart
```

A pull request that makes `practice_core` import Flutter will fail that check,
and the right fix is nearly always to move the code up a layer rather than to
relax the rule.

### The principle behind the architecture

> Practice content is data. Application capabilities are features.

"Picking" and "Triads" are rows in a database, not screens. If you find
yourself writing

```dart
if (category == 'Picking') { ... }   // no
```

the design has gone wrong somewhere. Categories, topics, themes and sound packs
are all data the app reads, never branches the app takes.

## Checks

None of these need a device.

```bash
dart analyze
```

```bash
dart run tools/arch_check/bin/arch_check.dart
```

```bash
flutter test
```

Kotlin unit tests:

```bash
cd apps/guitar_practice_app/android && ./gradlew :practice_audio_android:testDebugUnitTest :app:testDebugUnitTest
```

Tests live beside the package they cover. Please add one for a bug you fix —
a test that fails before the fix and passes after is the clearest possible
description of what was wrong.

## Common tasks

### Update the screenshots

Screenshots are rendered from the real widgets over deterministic demo data.
They are never mockups.

```bash
cd apps/guitar_practice_app && flutter test tool/screenshots_test.dart --update-goldens
```

```bash
python tool/optimize_screenshots.py
```

That last command halves whatever is there, so capture everything again before
running it. Then refresh the store images and the README banner:

```bash
python tool/make_store_assets.py
```

One screen in another language is in the comment at the top of
`tool/screenshots_test.dart`.

The demo content lives in `tool/screenshots_test.dart` — a fictional "Modern
Fusion Practice" routine with six sessions of history. Never commit a
screenshot containing real personal data.

### Add a theme

1. Add a file under `apps/guitar_practice_app/lib/theme/themes/`, built with
   `theme_builder.dart`.
2. Register it in `theme_registry.dart`.
3. Add its fonts to `pubspec.yaml` and their OFL licence to `assets/licenses/`.
4. Run the theme tests — contrast, typography and ergonomics are all checked
   automatically, and a theme that makes a control smaller than 48dp or fails
   contrast will fail them.

No feature code changes. If adding a theme requires touching a screen, the
screen is reading something it should not.

### Add a metronome sound pack

`apps/guitar_practice_app/lib/audio/metronome_sound_pack.dart`. A pack is a
pair of synthesized `SoundSpec`s — accent and regular. Sound packs are
deliberately independent of the visual theme, so any pack works with any theme.

Please only contribute sounds you synthesized or own outright.

### Add to the Practice Library

`packages/practice_core/lib/src/catalog/practice_catalog.dart`.

The counts are asserted (`categoryCount`, `topicCount`), so adding a topic
means updating the count too — that is intentional, so the catalog cannot drift
silently.

Ids are permanent. Renaming a topic is fine; changing its id orphans every
exercise linked to it.

### Fix or add a translation

All of it is in `apps/guitar_practice_app/lib/l10n/`:

- `app_<language>.arb` has the screen text. `app_en.arb` is the original.
- `terms/<language>.dart` has names the app stores in English, such as topics
  and categories. The English text is the key, so don't change that side.

After editing an `.arb` file, run `flutter gen-l10n` in
`apps/guitar_practice_app` and commit the generated files too.

The store text of each language is in `fastlane/metadata/android/`. The
translated READMEs are made from it with `python tool/make_translated_readmes.py`.

New English text needs a translation in every language, and the tests in
`test/l10n/` fail until it has one. They also check placeholders, plural forms,
and that every screen fits a small phone at double text size.

To add a language, add both files, list it in `kLanguageNames`, `kTerms` and
`android/app/src/main/res/xml/locales_config.xml`.

### Change the database schema

`packages/practice_data/lib/src/database/`.

1. Add the table or column.
2. Bump `schemaVersion`.
3. Add an `if (from < N)` block that **only adds**. Never drop, never rewrite,
   never recreate.
4. Add a case to `test/upgrade_chain_test.dart` proving a database full of real
   practice survives the upgrade.

A user's practice history is the one thing an upgrade may never lose.

### Propose a roadmap feature

Open a feature request issue. A concrete use case — "I want to send my teacher
the routine I built" — moves an idea up [ROADMAP.md](ROADMAP.md) far faster
than a vote does.

Two constraints apply to everything: the app must keep working fully offline,
and no account may ever be required to practise.

## Pull requests

- Branch from `main`.
- Keep the change focused. A PR that fixes a bug *and* refactors two files is
  two PRs.
- Write commit messages that say **why**, not what — the diff already says what.
- Comments should explain reasoning that is not obvious from the code. This
  codebase is deliberately heavy on "why this way and not the obvious way".
- Run `dart analyze` and the tests before pushing.

## Code style

Standard `dart format`. Beyond that:

- Name things after what they mean to a guitarist, not to the database.
  "Routine", "Section", "Exercise" — never "SessionTemplate" in the UI.
- Derive rather than store. Totals, streaks and current tempo are computed from
  history, so correcting an old rating corrects them.
- Prefer making an invalid state unrepresentable over validating against it.

## Reporting bugs

Use the [issue templates](.github/ISSUE_TEMPLATE/). For anything audio-related
please include your phone model and Android version — audio behaviour varies
enormously between manufacturers.

**Never attach your practice database to a public issue.** It is your data, and
nobody needs it to fix a bug.

## Security

Do not open a public issue for a security problem. See
[SECURITY.md](SECURITY.md).

## Conduct

[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) applies everywhere in this project.

## Licence

Contributions are accepted under the MIT licence, the same as the rest of the
repository.
