# Where to publish Exercio

Checked on 22 December 2026. Everything here needs the owner's own account.

The texts and images are ready in [`fastlane/metadata/android/en-US`](../../fastlane/metadata/android/en-US). F-Droid reads that folder by itself. For the others, copy from it.

## App stores

| Site | Upload | Notes |
|---|---|---|
| [F-Droid](https://gitlab.com/fdroid/rfp/-/issues) | Nothing. Open a request with the repository link | Free. It builds the app itself and signs it with its own key, so users can't switch between that version and this one without uninstalling. Exporting first keeps their data |
| [OpenAPK](https://www.openapk.net/submitapp) | Nothing. Give it the repository link | Free. It takes the APKs from GitHub |
| [Google Play](https://play.google.com/console/signup) | The `.aab` | $25 once. New personal accounts must first run a closed test with 12 testers for 14 days. Choose to use the existing signing key |
| [Uptodown](https://www.uptodown.dev/) | The universal APK | Free |
| [APKPure](https://developer.apkpure.com/) | The universal APK | Free |
| [Aptoide](https://connect.aptoide.com/) | The universal APK | Free |
| [Samsung Galaxy Store](https://seller.samsungapps.com/) | The universal APK | Free seller account |

## Lists and directories

| Site | How |
|---|---|
| [AlternativeTo](https://alternativeto.net/faq/#add-a-new-application) | Sign in, then "Suggest new application" |
| [open-source-android-apps](https://github.com/pcqpcq/open-source-android-apps) | Pull request |
| [awesome-open-source-flutter-apps](https://github.com/fluttergems/awesome-open-source-flutter-apps/blob/main/CONTRIBUTING.md) | Open an issue first, then a pull request |
| [awesome-flutter](https://github.com/Solido/awesome-flutter/blob/master/contributing.md) | Needs 35 GitHub stars first |

## Not possible

**IzzyOnDroid.** Its [inclusion policy](https://izzyondroid.org/docs/general/AppInclusionPolicy) doesn't accept apps whose code was written with an AI tool, and this app's code was. Hiding that gets a project rejected.

If F-Droid or anyone else asks how the code was written, say so plainly. The commit history shows it.
