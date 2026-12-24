# Where to publish Exercio

Updated on 23 December 2026. Everything here needs the owner's own account.

Store texts and images are ready in:
- [`fastlane/metadata/android/en-US`](../../fastlane/metadata/android/en-US) — read automatically by F-Droid (`short_description.txt` is 71 chars; Uptodown caps short descriptions at 70).
- [`docs/release/store-descriptions`](store-descriptions) — expanded store descriptions (HTML and plain text, both under 3,000 chars) and a 69-char short description.

The same text in 14 more languages is in the other folders of [`fastlane/metadata/android`](../../fastlane/metadata/android), for stores that accept translations.

Release files for v0.2.0 are on [GitHub Releases](https://github.com/SamDozer/exercio/releases/tag/v0.2.0).

## App stores

| Site | Status | Upload | Notes |
|---|---|---|---|
| [OpenAPK](https://www.openapk.net/submitapp) | Submitted (2026-12-22) | Nothing. Repository link | Free. Takes the APKs from GitHub Releases |
| [Uptodown](https://exercio.en.uptodown.com/android) | Live (2026-12-24) | `Exercio-universal.apk` | Free. Approved and published (`0.2.0`, `Dev Onboard`, `Open source`) |
| [APKPure](https://developer.apkpure.com/) | To do | `Exercio-universal.apk` | Free. Same assets as Uptodown |
| [Aptoide](https://connect.aptoide.com/) | To do | `Exercio-universal.apk` | Free. Same assets as Uptodown |
| [Samsung Galaxy Store](https://seller.samsungapps.com/) | To do | `Exercio-universal.apk` | Free seller account (requires verification) |
| [F-Droid](https://gitlab.com/fdroid/rfp/-/issues) | Wait until 2027-02-01 | Nothing. Repository link | Free. Inclusion policy asks for 6 months of public active development (repo created 2026-08-01). Builds and signs with its own key, so users must export data and reinstall to switch. Disclose AI-assisted code plainly if asked |
| [Google Play](https://play.google.com/console/signup) | Later | `.aab` | $25 once. New personal accounts must run a closed test with 12 testers for 14 days. Choose to use the existing signing key |

## Lists and directories

| Site | Status | Link / How |
|---|---|---|
| [AlternativeTo](https://alternativeto.net/faq/#add-a-new-application) | Submitted (2026-12-22) | Free review queue. After approval, link alternatives (e.g. JustinGuitar, Yousician, GuitarTuna, Soundbrenner) and request [developer access](https://alternativeto.net/developers/) so future edits go live immediately |
| [OpenSourceAlternative.to](https://www.opensourcealternatives.to/) | Submitted (2026-12-23) | Submitted via footer form |
| [pcqpcq/open-source-android-apps](https://github.com/pcqpcq/open-source-android-apps) | PR open (2026-12-22) | [PR #683](https://github.com/pcqpcq/open-source-android-apps/pull/683) — `categories/education.md`. Local `check_repo.py --skip-counts` passed (0 errors); Copilot review recommended approval |
| [fluttergems/awesome-open-source-flutter-apps](https://github.com/fluttergems/awesome-open-source-flutter-apps) | PR open (2026-12-22) | [PR #855](https://github.com/fluttergems/awesome-open-source-flutter-apps/pull/855) (closes [issue #854](https://github.com/fluttergems/awesome-open-source-flutter-apps/issues/854)) — `### Music` in `README.md`. Copilot review recommended approval |
| [fiedri/awesome-android-apps](https://github.com/fiedri/awesome-android-apps) | PR open (2026-12-22) | [PR #74](https://github.com/fiedri/awesome-android-apps/pull/74) — `apps/learning.json` and regenerated `content/ALL_APPS.md` |
| [ramakanthd92/awesome-indie-android-apps](https://github.com/ramakanthd92/awesome-indie-android-apps) | PR open (2026-12-23) | [PR #53](https://github.com/ramakanthd92/awesome-indie-android-apps/pull/53) — `### Music & Audio` in `README.md` |
| [ivon852/awesome-foss-android-apps](https://github.com/ivon852/awesome-foss-android-apps) | PR open (2026-12-23) | [PR #22](https://github.com/ivon852/awesome-foss-android-apps/pull/22) — Traditional Chinese entry in `## 多媒體` |
| [noteflakes/awesome-music](https://github.com/noteflakes/awesome-music) | PR open — stretch (2026-12-23) | [PR #208](https://github.com/noteflakes/awesome-music/pull/208) — proposes new `## Instrument Practice` section |
| [SaaSHub](https://www.saashub.com/) | Optional | Submit directly at `saashub.com/submit` (discourages automated submissions) |
| [Softpedia](https://www.softpedia.com/) | Optional | Free manual editorial review using direct APK download link |
| [offa/android-foss](https://github.com/offa/android-foss) | Wait until 2027-02-01 | Criterion #9 requires 6 months of active development |
| [awesome-flutter](https://github.com/Solido/awesome-flutter/blob/master/contributing.md) | Wait (needs 35 stars) | Repo had 21 GitHub stars on 2026-12-22 (14 short) |
| [ad-si/awesome-music-production](https://github.com/ad-si/awesome-music-production) | Wait (needs 100 stars or coverage) | Has a `Guitar, Ukulele` section; age ≥ 4 months is already met, needs 100 stars (21 on 2026-12-22) or independent third-party coverage. PR description must be written in the author's own words |

## Reminders

- **2027-02-01** (Google Calendar reminder set): submit to **F-Droid** and **`offa/android-foss`**, and check GitHub star count against `Solido/awesome-flutter` (35) and `ad-si/awesome-music-production` (100).

## Not possible / skipped

- **IzzyOnDroid.** Its [inclusion policy](https://izzyondroid.org/docs/general/AppInclusionPolicy) doesn't accept apps whose code was written with an AI tool, and this app's code was. Hiding that gets a project rejected.
- **Stale or poor-fit repos checked on 2026-12-22/23:** `sfischer13/awesome-guitar` (last push 2021), `btnwtn/awesome-guitar` (2019), `mvgorcum/awesome-FOSS-apps` (2021), `DataDaoDe/awesome-foss-apps` (2024), `Hamed233/Flutter-Awesome-Projects` (2025, unmerged PRs), `GareBear99/awesome-audio-lists` (meta-list of plugin/DSP directories), `ad-si/awesome-sheet-music` (sheet music only), `yissachar/awesome-dart` (Dart libraries, not apps), and MajorGeeks (mostly Windows freeware).

If F-Droid or anyone else asks how the code was written, say so plainly. The commit history shows it.
