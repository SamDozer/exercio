# Release artifacts

Nothing generated is committed here. Build outputs and size analyses are large,
machine-specific, and reproducible from the source — §33 of the release process
says not to commit them, so this directory holds only instructions.

## Building the candidate

Build each processor type on its own. **Don't use `--split-per-abi`:** it adds
1000, 2000 or 4000 to the version code, and then one file can't update another.
That is what went wrong in 0.2.0.

```bash
cd apps/guitar_practice_app
OUT=build/release-files
rm -rf $OUT && mkdir -p $OUT
for pair in android-arm64:arm64-v8a android-arm:armeabi-v7a android-x64:x86_64; do
  flutter build apk --release --target-platform ${pair%%:*}
  cp build/app/outputs/flutter-apk/app-release.apk $OUT/Exercio-${pair##*:}.apk
done
flutter build apk --release
cp build/app/outputs/flutter-apk/app-release.apk $OUT/Exercio-universal.apk
flutter build appbundle --release
cp build/app/outputs/bundle/release/app-release.aab $OUT/Exercio.aab
```

Then check them from the repository root. `--above` is the highest version code
ever released: 4002 up to 0.2.0, 5000 for 0.2.1, 5001 for 0.3.0 and
5002 for 0.4.0.

```bash
python tool/check_apks.py apps/guitar_practice_app/build/release-files --above 4002
```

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
   number after `+`: 5000 for 0.2.1, then 5001, and so on. Android refuses an
   update whose number is not higher.
2. Update [CHANGELOG.md](../../CHANGELOG.md), `kReleaseNotes` in the app, and
   `fastlane/metadata/android/en-US/changelogs/`.
3. Commit, then build from that clean commit with signing configured (above).
   Run `tool/check_apks.py` and don't publish if it fails.
4. Name the files exactly `Exercio-arm64-v8a.apk`, `Exercio-armeabi-v7a.apk`,
   `Exercio-x86_64.apk` and `Exercio-universal.apk`. The README's download
   links use these names, so a version number in them breaks every link.
5. Generate `SHA256SUMS.txt`, tag, and attach all five files.
6. Publish it as a normal release. GitHub's "Latest" link and Obtainium both
   skip prereleases, which hid 0.1.0 from everyone using them.
