# Release artifacts

Nothing generated is committed here. Build outputs and size analyses are large,
machine-specific, and reproducible from the source — §33 of the release process
says not to commit them, so this directory holds only instructions.

## Building the candidate

```bash
flutter build apk --release
```

```bash
flutter build apk --release --split-per-abi
```

```bash
flutter build appbundle --release
```

Outputs land in `apps/guitar_practice_app/build/app/outputs/`.

## Size analysis

```bash
flutter build apk --release --analyze-size --target-platform=android-arm64
```

The JSON is written to `~/.flutter-devtools/apk-code-size-analysis_NN.json`
(about 8 MB) and is deliberately untracked. To read it:

```bash
dart devtools --appSizeBase=<path to the json>
```

## Signing

Release builds fall back to debug keys unless
`apps/guitar_practice_app/android/key.properties` exists. See the repository
README. That file, and any keystore, must never be committed.

## Release notes

Per-release notes live beside this file, e.g.
[v0.1.0-beta.1.md](v0.1.0-beta.1.md). They are the text used for the GitHub
release.

## Screenshots

Screenshots are rendered from the real widgets, never mocked up:

```bash
cd apps/guitar_practice_app && flutter test tool/screenshots_test.dart --update-goldens
```

```bash
python tool/optimize_screenshots.py
```

## Publishing checklist

1. Raise `version` in `apps/guitar_practice_app/pubspec.yaml`, including the
   number after `+`. Android refuses an update whose number is not higher.
2. Update [CHANGELOG.md](../../CHANGELOG.md), `kReleaseNotes` in the app, and
   `fastlane/metadata/android/en-US/changelogs/`.
3. Commit, then build from that clean commit with signing configured (above).
4. Name the files exactly `Exercio-arm64-v8a.apk`, `Exercio-armeabi-v7a.apk`,
   `Exercio-x86_64.apk` and `Exercio-universal.apk`. The README's download
   links use these names, so a version number in them breaks every link.
5. Generate `SHA256SUMS.txt`, tag, and attach all five files.
6. Publish it as a normal release. GitHub's "Latest" link and Obtainium both
   skip prereleases, which hid 0.1.0 from everyone using them.
