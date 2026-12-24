# Changelog

All notable changes to Exercio are documented here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

Nothing yet. See [ROADMAP.md](ROADMAP.md) for what is being considered.

## [0.4.0] - 2026-12-25

The first release since 0.2.0. It includes everything in 0.3.0 and 0.2.1 below,
which were not released on their own.

### Added

- 14 more languages: Arabic, Persian, Spanish, Brazilian Portuguese, French,
  German, Italian, Russian, Turkish, Hindi, Indonesian, Simplified Chinese,
  Japanese and Korean. The app follows the phone, and Settings > Language
  changes it
- Right-to-left layout for Arabic and Persian
- Topic search finds a topic by its name in your language or in English
- The metronome notification and the example routine use your language
- The README has a short version in each language, in `docs/readme/`

### Changed

- The database version is now 8. Older backups still import. A backup made by
  0.4.0 needs 0.4.0 or newer
- What's new shows older releases in English only

### Fixed

- Several screens no longer cut off text on a small phone with very large text

## [0.3.0] - Not released on its own

### Added

- Guitar DNA asks which guitar you play, what you play with, and what you can
  already play cleanly. The answers leave out what doesn't fit and set the
  starting tempo
- Fine-tune, a page of optional questions: how you want to practise, what
  usually goes wrong, what is coming up, the song you are learning, and hands
  that need care
- Eight ways to practise, based on what guitarists have said about their own
  practice
- 38 guitarists, for 52 in total. 18 of the new ones play jazz fusion
- 14 practice topics, for 161 in total
- Routines of 2 and 3 hours. They start with a warm-up, and no section that is
  hard on the hands lasts more than 20 minutes
- A line that suggests a break after 45 minutes without a rest, or after 25 if
  you said your hands need care. Settings can turn it off

### Changed

- The list of guitarists is grouped, and its search ignores accents and dots
- Typing part of a name, such as "Hendrix", chooses the built-in guitarist when
  only one fits
- The database version is now 7. Older backups still import. A backup made by
  0.3.0 needs 0.3.0 or newer

## [0.2.1] - Not released on its own

### Added

- A session is saved while you practise. If Android closes the app or the
  battery dies, the next launch offers to continue it, save it or discard it
- A section that ran at least twice its plan and an hour over it asks whether to
  keep the full time or the planned time
- A screen for when the practice data can't be opened, with a way to try again
  and to save a copy of the data. The app used to stay on a blank screen

### Fixed

- An update or first launch that was interrupted could leave a database that
  failed to open every time after that
- Data from a newer version of the app was opened and marked as older
- The universal APK could not be installed over the arm64 one. All files now
  carry the same version code
- Tapping outside a text box, or going back from an edited Guitar DNA routine,
  threw away the changes without asking
- Adding an exercise or section after removing one could give two the same place
- Typing the name of a built-in guitarist added an empty copy of them
- A fatigue rating given without any other rating was not saved
- A Guitar DNA routine that failed to save could leave half of itself behind
- Buttons and rows were cut off on several screens with very large text
- Error messages showed raw technical text
- An export interrupted by Android could leave an empty file that looked like a
  backup

### Changed

- The database version is now 6. Backups from 0.1 and 0.2 still import. A backup
  made by 0.2.1 needs 0.2.1 or newer

## [0.2.0] - 2026-12-22

### Added

- Settings > System: About, What's new, Report a bug, a link to the project,
  Export data, Import data and Delete everything
- Older sessions can be loaded in History, past the first 50
- The app asks to show the metronome's notification on Android 13 and newer,
  the first time the metronome starts
- Font licences are listed in the app, as their licence requires

### Fixed

- History did not show a finished session until the app was restarted
- Tempo recommendations read only the oldest 50 attempts, and the exercise card
  only the oldest 60, so both stopped changing in a long history
- Starting the metronome crashed the app on Android 7
- Pressing Stop on the metronome's notification left the app showing it as on
- A killed app could come back with a "Playing" notification over silence
- Turning the metronome off and on quickly could leave two audio threads running
- Renaming or resizing a section removed its category, and with it the exercise
  recommendations
- "Background target cues" kept asking for permission after it was granted
- Cues were rendered at 48 kHz but played at the phone's own rate, which changed
  their pitch on 44.1 kHz phones

### Changed

- The privacy policy now describes Android's Google backup. The old text said
  data never leaves the phone, which was wrong when that backup is on.
- Release files no longer carry a version in their names, so download links keep
  working

### Removed

- The Difficulty, Tags and Video reference switches. Nothing in the app could
  enter those values.

## [0.1.0-beta.1] — 2026-07-31

First public release. The MVP, feature-complete and tested on real hardware.

### Added

**Routines**
- Routine editor: create, rename, delete, reorder sections, set durations
- Reusable exercise library; the same exercise can sit in many sections, each
  placement with its own tempo, tuning and target overrides
- Soft deletion throughout, so history that references deleted content stays
  readable

**Practice mode**
- Section timer and a separate focus timer for one exercise at a time
- Manual and auto-advance section completion
- Next / Previous / Pause / Resume, and a section strip for jumping directly
- Controls disable themselves when they cannot apply — Previous on the first
  section, Next on the last
- End Session is idempotent and retryable
- Overrunning a target is reported, never enforced

**Metronome**
- Sample-scheduled audio engine; tempo comes from the sample clock, not a UI timer
- Its own persisted tempo, independent of any exercise tempo
- Slider, ± steppers, and press-and-hold with acceleration
- Six original synthesized sound packs, selected separately from the visual theme
- Runs inside a `mediaPlayback` foreground service, so it survives screen lock
- Accent patterns come entirely from a pattern array — 4/4 is not hard-coded

**Practice Library**
- 15 categories and 147 recommended topics
- Search across categories, topics, tags and your own exercises
- Typing your own name is always available; the library recommends, never restricts
- Optional practice fields — difficulty, tags, video reference, tuning — each
  shown or hidden from Settings

**Guitar DNA**
- Eight-question onboarding, entirely skippable and re-runnable
- 14 built-in guitarists as weight matrices, plus a general trait set so anyone
  not shipped with the app can still be named and still shape the result
- Deterministic local recommendation engine: no model, no network, no randomness
- Radar chart over eight display dimensions, with a full text equivalent
- Generates an editable routine draft that adds up to exactly the chosen length
- Every section explains itself in words
- Saved routines are ordinary routines; deleting the profile leaves them working

**Progress and history**
- Practice history with per-session review
- Per-attempt outcome, quality and fatigue ratings, and free-text notes
- Current tempo, target tempo, clean streaks and a progress graph, all derived
  from history rather than stored
- Tempo progression recommendations

**Themes**
- Six visual themes: Studio Dark, Prism Echo, Alien Velocity, Handmade Dream,
  Practice Cartridge, Memento Chrome
- A theme decides colour, type, shape, motion and the metronome's voice; no
  screen ever branches on which theme is active

**Background cues**
- Section and focus target cues delivered by `AlarmManager` while the screen is
  locked, using the user-grantable `SCHEDULE_EXACT_ALARM` permission
- Denied, foreground practice is completely unaffected

**Platform**
- Android 7.0 (API 24) through Android 16 (API 36), targeting API 36
- armeabi-v7a, arm64-v8a and x86_64
- Offline-first local database with versioned migrations, currently schema v5

### Known limitations

- **Android only.** No iOS, no web, no desktop.
- **No cloud sync.** Everything is local to one device.
- **No routine sharing.** A routine cannot leave the phone yet.
- **No account system**, by design for now.
- **No backup or export.** Uninstalling deletes your practice history
  permanently. This is the first thing on the roadmap after sharing.
- **Production signing may still be pending.** A debug-signed APK is
  installable but is not a publishable artifact; check the release notes for
  the artifact you are downloading.
- **Locked-screen target cues depend on Android's precise-alarm access.** From
  Android 17, with the permission denied and the metronome stopped, a
  background cue may not sound at all — Android silences background audio
  without warning in that case. Foreground practice is unaffected.
- **Tested by one person on one phone.** That is what "beta" means here.

[Unreleased]: https://github.com/SamDozer/exercio/compare/v0.4.0...HEAD
[0.4.0]: https://github.com/SamDozer/exercio/compare/v0.2.0...v0.4.0
[0.2.0]: https://github.com/SamDozer/exercio/compare/v0.1.0-beta.1...v0.2.0
[0.1.0-beta.1]: https://github.com/SamDozer/exercio/releases/tag/v0.1.0-beta.1
