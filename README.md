<div align="center">

<img src="docs/branding/feature-graphic.png" alt="Exercio, with three screens from the app" width="820">

# Exercio

**A free guitar practice app for Android. Build a routine, practise it with a timer and metronome, and see your progress.**

<a href="https://github.com/SamDozer/exercio/releases/latest/download/Exercio-arm64-v8a.apk"><img src="https://img.shields.io/badge/Download_for_Android-1DB954?style=for-the-badge&logo=android&logoColor=white" alt="Download for Android" height="48"></a>
<a href="https://exercio.en.uptodown.com/android"><img src="https://img.shields.io/badge/Get_it_on-Uptodown-00AAD5?style=for-the-badge" alt="Get it on Uptodown" height="48"></a>

Android 7 or newer · 21 MB · no account · no ads · works offline

[Other phones](#download) · [Screenshots](#screenshots) · [What it does](#what-it-does) · [Report a bug](https://github.com/SamDozer/exercio/issues/new/choose)

[![Latest release](https://img.shields.io/github/v/release/SamDozer/exercio?label=version&color=black)](https://github.com/SamDozer/exercio/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/SamDozer/exercio/total?label=downloads&color=black)](https://github.com/SamDozer/exercio/releases)
[![Tests](https://github.com/SamDozer/exercio/actions/workflows/ci.yaml/badge.svg)](https://github.com/SamDozer/exercio/actions/workflows/ci.yaml)
[![MIT licence](https://img.shields.io/badge/licence-MIT-black)](LICENSE)

<a href="https://www.opensourcealternatives.to"><img src="https://www.opensourcealternatives.to/badge-osa.svg" alt="As seen on Open Source Alternatives"></a>

</div>

## Download

| Your phone | File |
|---|---|
| Almost any phone from 2017 or later | **[Exercio-arm64-v8a.apk](https://github.com/SamDozer/exercio/releases/latest/download/Exercio-arm64-v8a.apk)** (21 MB) |
| An older 32-bit phone | [Exercio-armeabi-v7a.apk](https://github.com/SamDozer/exercio/releases/latest/download/Exercio-armeabi-v7a.apk) (19 MB) |
| An emulator or x86 Chromebook | [Exercio-x86_64.apk](https://github.com/SamDozer/exercio/releases/latest/download/Exercio-x86_64.apk) (22 MB) |
| Not sure | [Exercio-universal.apk](https://github.com/SamDozer/exercio/releases/latest/download/Exercio-universal.apk) (59 MB) |

1. Open this page on your phone and tap the file.
2. Open the downloaded file. Android asks you to allow installs from your browser, because the app isn't from the Play Store.
3. Tap **Install**.

To get updates automatically, [add Exercio to Obtainium](https://apps.obtainium.imranr.dev/redirect?r=obtainium://add/https://github.com/SamDozer/exercio).

<details>
<summary>Check that the file is genuine</summary>

Every release is signed with the same certificate:

    SHA-256  3E:BE:A6:F5:88:5F:53:AD:DF:35:E2:B8:E1:41:0D:A1
             39:72:C7:AB:DC:21:5A:17:20:5F:B8:99:DD:C5:27:E3

```bash
apksigner verify --print-certs Exercio-arm64-v8a.apk
```

File checksums are in `SHA256SUMS.txt` on the [release page](https://github.com/SamDozer/exercio/releases/latest).

</details>

## Screenshots

| Practise | Your routines | Guitar DNA |
|:--:|:--:|:--:|
| <img src="docs/screenshots/06-practice-mode.png" width="250" alt="Practice mode with a section timer, an exercise and the metronome"> | <img src="docs/screenshots/01-home.png" width="250" alt="The routine list"> | <img src="docs/screenshots/04-guitar-dna-result.png" width="250" alt="A Guitar DNA result with a radar chart"> |
| **Generated routine** | **History** | **Session review** |
| <img src="docs/screenshots/05-generated-routine.png" width="250" alt="A generated routine, ready to edit"> | <img src="docs/screenshots/08-history.png" width="250" alt="Practice history"> | <img src="docs/screenshots/09-session-review.png" width="250" alt="One finished session in detail"> |

### Six themes

| Studio Dark | Prism Echo | Alien Velocity | Handmade Dream | Practice Cartridge | Memento Chrome |
|:--:|:--:|:--:|:--:|:--:|:--:|
| <img src="docs/screenshots/themes/theme-studio-dark.png" width="130" alt="Studio Dark"> | <img src="docs/screenshots/themes/theme-prism-echo.png" width="130" alt="Prism Echo"> | <img src="docs/screenshots/themes/theme-alien-velocity.png" width="130" alt="Alien Velocity"> | <img src="docs/screenshots/themes/theme-handmade-dream.png" width="130" alt="Handmade Dream"> | <img src="docs/screenshots/themes/theme-practice-cartridge.png" width="130" alt="Practice Cartridge"> | <img src="docs/screenshots/themes/theme-memento-chrome.png" width="130" alt="Memento Chrome"> |

## What it does

- **Routines.** Split your practice time into sections, each with its own exercises and target length.
- **Guitar DNA.** Answer a few questions about your guitar, your playing and the guitarists you like (52 are built in), and get a routine that fits your time. You can edit it before saving.
- **Practice mode.** A section timer, a focus timer for one exercise, and a sound when you reach the target.
- **Metronome.** Six sound packs. It keeps playing with the screen locked.
- **Tempo progression.** Set a start and a target BPM. After enough clean attempts, the app suggests the next step.
- **Library.** 161 topics in 15 categories, and you can add your own exercises.
- **History.** Every session and attempt, with ratings, notes and a tempo graph.
- **15 languages.** English, Arabic, Persian, Spanish, Brazilian Portuguese, French, German, Italian, Russian, Turkish, Hindi, Indonesian, Chinese, Japanese and Korean. The app follows your phone, or you can choose in Settings.
- **Your data.** Export everything to one file, import it on a new phone, or delete it all.

## Privacy

There is no account, no ads and no analytics. The app has no internet permission, so it can't send your practice data anywhere. If you use Android's own Google backup, your phone includes Exercio in it. [Read the full policy](PRIVACY.md).

## Help out

- Tell me how it runs on your phone, especially the sound: [open an issue](https://github.com/SamDozer/exercio/issues/new/choose).
- If a translation reads wrong in your language, [tell me the better wording](https://github.com/SamDozer/exercio/issues/new/choose). Most of them have not been checked by a native speaker yet.
- Themes and sound packs make good first contributions. [CONTRIBUTING.md](CONTRIBUTING.md) explains how to build the app and where things live.
- If you find it useful, a star helps other guitarists find it.

What might come next is in the [roadmap](ROADMAP.md), and what already changed is in the [changelog](CHANGELOG.md).

## Licence

[MIT](LICENSE). The bundled fonts use the [SIL Open Font License](apps/guitar_practice_app/assets/fonts/README.md).
