# Stage 0 — Toolchain & Repository Skeleton — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Stand up a buildable, testable, CI-verified Dart pub workspace containing five empty-but-real packages, with the architectural dependency rules mechanically enforced from the first commit.

**Architecture:** A Dart pub workspace (`resolution: workspace`, no Melos) rooted at `C:\Users\Hossam\guitar_practice`. Four pure-Dart packages (`practice_core`, `practice_audio_api`, `practice_data`, `tools/arch_check`), one Flutter plugin (`practice_audio_android`), one Flutter app (`apps/guitar_practice_app`). A custom `arch_check` tool parses every member pubspec and fails CI on any forbidden dependency edge, so the layering defined in the frozen Method cannot rot.

**Tech Stack:** Flutter (latest stable), Dart SDK ^3.6.0 (minimum for pub workspaces), `test`, `lints`, `yaml`, GitHub Actions.

**Reference:** `docs/superpowers/specs/2026-07-27-guitar-practice-design.md` (Method v6, FROZEN)

> ## Project identity
>
> | | |
> |---|---|
> | Organisation prefix | `io.github.samdozer` |
> | Android application ID | `io.github.samdozer.guitarpractice` |
> | Plugin package | `io.github.samdozer.practice_audio_android` |
>
> The application ID is **decoupled from the product name**. Users never see it;
> it exists for Play Store uniqueness and Gradle namespacing. The display name,
> logo, and branding are set by the `BrandingProfile` in Stage 4 and can change
> freely without touching the ID.
>
> The ID is deliberately neutral (`guitarpractice`, not a brand) so that naming
> the product later costs nothing.

**Out of scope for this stage:** any domain model, any reducer, any UI, any database, any Kotlin audio code. Stage 0 produces a skeleton that compiles, tests, and runs — nothing more.

---

## File structure produced by this stage

| Path | Responsibility |
|---|---|
| `pubspec.yaml` | Workspace root; lists all member packages |
| `analysis_options.yaml` | Single lint configuration for the whole workspace |
| `.gitignore` | Dart/Flutter/Android/IDE ignores |
| `LICENSE` | MIT |
| `README.md` | What this is, how to build, recorded toolchain versions |
| `packages/practice_core/` | Pure Dart. Domain + reducers (empty in S0) |
| `packages/practice_audio_api/` | Pure Dart. Audio contracts (empty in S0) |
| `packages/practice_data/` | Pure Dart. drift schema + repositories (empty in S0) |
| `packages/practice_audio_android/` | Flutter plugin, Android only (empty in S0) |
| `apps/guitar_practice_app/` | Flutter app; composition root |
| `tools/arch_check/` | Dependency-rule checker + its tests; run in CI |
| `.github/workflows/ci.yaml` | analyze → arch_check → test every package |

**Note on `practice_data` being pure Dart:** `drift` itself is pure Dart; only the native SQLite loader (`sqlite3_flutter_libs`) requires Flutter. Keeping `practice_data` Flutter-free means the app injects the platform database opener in S3. This is an implementation detail consistent with the frozen Method, not an architecture change.

---

## Task 1: Install and verify the toolchain

**Files:** none (environment only)

This task is manual. Flutter is not currently on PATH on this machine.

- [ ] **Step 1: Install Flutter (latest stable)**

Download the Windows stable SDK zip from `https://docs.flutter.dev/get-started/install/windows`, extract to `C:\src\flutter` (a path with no spaces), then add `C:\src\flutter\bin` to the user PATH.

PowerShell, permanent for the current user:

```powershell
[Environment]::SetEnvironmentVariable("Path", $env:Path + ";C:\src\flutter\bin", "User")
```

Close and reopen the terminal afterwards.

- [ ] **Step 2: Verify Flutter and Dart resolve**

```bash
flutter --version
```

Expected: a version banner naming the Flutter version, the Dart version, and the channel `stable`. **Record both version numbers — they go in the README in Task 3.** The Dart version must be 3.6.0 or higher; pub workspaces do not exist below that.

- [ ] **Step 3: Install Android tooling and accept licences**

Install Android Studio (which supplies the Android SDK, platform-tools, and command-line tools), then:

```bash
flutter doctor --android-licenses
```

Accept every licence prompt.

- [ ] **Step 4: Confirm the toolchain is clean**

```bash
flutter doctor -v
```

Expected: green checkmarks for "Flutter" and "Android toolchain". A missing Visual Studio entry is fine — that is for Windows desktop targets, which are out of scope. A missing Chrome entry is fine.

Do not proceed until the Android toolchain line is green.

- [ ] **Step 5: Connect the Samsung Galaxy S20 FE and confirm it is visible**

On the device: Settings → About phone → tap Build number seven times to unlock Developer options, then Developer options → enable USB debugging. Connect by USB and accept the debugging prompt on the phone.

```bash
flutter devices
```

Expected: a line naming the Samsung device with an `android-arm64` target. If it does not appear, run `adb devices` and accept the RSA prompt on the phone.

---

## Task 2: Repository root, git, licence, ignores

**Files:**
- Create: `C:\Users\Hossam\guitar_practice\.gitignore`
- Create: `C:\Users\Hossam\guitar_practice\LICENSE`

The `docs/` directory and its two documents already exist and are not created here.

- [ ] **Step 1: Initialise the repository**

```bash
cd /c/Users/Hossam/guitar_practice && git init -b main
```

Expected: `Initialized empty Git repository in C:/Users/Hossam/guitar_practice/.git/`

- [ ] **Step 2: Create `.gitignore`**

```gitignore
# Dart / Flutter
.dart_tool/
.packages
build/
pubspec.lock
.flutter-plugins
.flutter-plugins-dependencies
doc/api/

# Android
**/android/.gradle/
**/android/local.properties
**/android/app/debug/
**/android/app/profile/
**/android/app/release/
**/android/.cxx/
*.jks
key.properties

# IDE
.idea/
.vscode/
*.iml
*.iws

# OS
Thumbs.db
Desktop.ini
.DS_Store
```

`pubspec.lock` is ignored because this repository publishes libraries as well as an app; the app's lock file can be un-ignored later if reproducible app builds become a requirement.

- [ ] **Step 3: Create `LICENSE` (MIT)**

```
MIT License

Copyright (c) 2026 Hossam Mahmoud

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

- [ ] **Step 4: Commit**

```bash
git add .gitignore LICENSE docs && git commit -m "chore: initialise repository with licence, ignores, and frozen Method v5 spec"
```

---

## Task 3: Workspace root pubspec, lints, README

**Files:**
- Create: `pubspec.yaml`
- Create: `analysis_options.yaml`
- Create: `README.md`

- [ ] **Step 1: Create the workspace root `pubspec.yaml`**

```yaml
name: guitar_practice_workspace
description: Open-source structured guitar practice application.
publish_to: none

environment:
  sdk: ^3.6.0

workspace:
  - apps/guitar_practice_app
  - packages/practice_core
  - packages/practice_audio_api
  - packages/practice_data
  - packages/practice_audio_android
  - tools/arch_check
```

The member directories do not exist yet, so `pub get` will fail until Task 8. That is expected.

- [ ] **Step 2: Create `analysis_options.yaml`**

```yaml
include: package:lints/recommended.yaml

analyzer:
  language:
    strict-casts: true
    strict-raw-types: true
  errors:
    todo: ignore

linter:
  rules:
    - always_declare_return_types
    - prefer_final_locals
    - unawaited_futures
```

- [ ] **Step 3: Create `README.md`**

Replace `<FLUTTER_VERSION>` and `<DART_VERSION>` with the values recorded in Task 1 Step 2.

```markdown
# Guitar Practice

An open-source, offline-first Android application for structuring, running, and
tracking focused guitar practice sessions.

**Core principle:** practice content is data; application capabilities are
features. Sections such as "Triads" or "Alternate Picking" are user-editable
content, never hard-coded screens.

## Status

Under active development. See
[the architecture spec](docs/superpowers/specs/2026-07-27-guitar-practice-design.md).

## Toolchain

| Tool | Version |
|---|---|
| Flutter | <FLUTTER_VERSION> (stable) |
| Dart | <DART_VERSION> |

Dart 3.6.0 or higher is required — this repository uses pub workspaces.

## Layout

```
apps/guitar_practice_app     Flutter app; composition root
packages/practice_core       Pure Dart. Domain models and session reducers.
packages/practice_data       Pure Dart. drift schema and repositories.
packages/practice_audio_api  Pure Dart. Metronome and cue contracts.
packages/practice_audio_android  Flutter plugin. Kotlin audio engine.
tools/arch_check             Dependency-rule checker, run in CI.
```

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

Install it on a device yourself. This project does not deploy build
automatically to physical hardware.

## Licence

MIT — see [LICENSE](LICENSE).
```

- [ ] **Step 4: Commit**

```bash
git add pubspec.yaml analysis_options.yaml README.md && git commit -m "chore: add workspace root, lint configuration, and README"
```

---

## Task 4: `practice_core` package

**Files:**
- Create: `packages/practice_core/` (via `dart create`)
- Modify: `packages/practice_core/pubspec.yaml`
- Create: `packages/practice_core/lib/practice_core.dart`
- Test: `packages/practice_core/test/practice_core_test.dart`

- [ ] **Step 1: Generate the package**

```bash
cd /c/Users/Hossam/guitar_practice && dart create -t package packages/practice_core --no-pub
```

Expected: `Created project practice_core in packages/practice_core!`

- [ ] **Step 2: Replace `packages/practice_core/pubspec.yaml`**

```yaml
name: practice_core
description: Pure Dart domain models and session reducers for guitar practice.
version: 0.1.0
publish_to: none

environment:
  sdk: ^3.6.0

resolution: workspace

dependencies:
  meta: ^1.15.0

dev_dependencies:
  lints: ^5.0.0
  test: ^1.25.0
```

`meta`, `collection`, and `uuid` are the only external packages permitted here. Anything else fails `arch_check`.

- [ ] **Step 3: Write the failing test**

Delete the generated `packages/practice_core/test/practice_core_test.dart` and replace it with:

```dart
import 'package:practice_core/practice_core.dart';
import 'package:test/test.dart';

void main() {
  test('package exposes its identity through the public barrel file', () {
    expect(practiceCorePackageName, 'practice_core');
  });
}
```

This is a scaffolding smoke test proving the package resolves, exports, and runs tests. It is deleted in S1 when real domain tests replace it.

- [ ] **Step 4: Run the test to verify it fails**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test
```

Expected: FAIL — `Undefined name 'practiceCorePackageName'`.

- [ ] **Step 5: Write the minimal implementation**

Delete the generated `packages/practice_core/lib/src/practice_core_base.dart`, then replace `packages/practice_core/lib/practice_core.dart` with:

```dart
/// Pure Dart domain models and session reducers.
///
/// This library must never depend on Flutter, persistence, platform, audio, or
/// UI packages. See `tools/arch_check`.
library;

/// Identifies this package. Placeholder until the domain lands in Stage 1.
const String practiceCorePackageName = 'practice_core';
```

- [ ] **Step 6: Run the test to verify it passes**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test
```

Expected: `All tests passed!` (1 test)

- [ ] **Step 7: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add packages/practice_core && git commit -m "feat(core): scaffold practice_core pure Dart package"
```

---

## Task 5: `practice_audio_api` package

**Files:**
- Create: `packages/practice_audio_api/` (via `dart create`)
- Modify: `packages/practice_audio_api/pubspec.yaml`
- Create: `packages/practice_audio_api/lib/practice_audio_api.dart`
- Test: `packages/practice_audio_api/test/practice_audio_api_test.dart`

- [ ] **Step 1: Generate the package**

```bash
cd /c/Users/Hossam/guitar_practice && dart create -t package packages/practice_audio_api --no-pub
```

Expected: `Created project practice_audio_api in packages/practice_audio_api!`

- [ ] **Step 2: Replace `packages/practice_audio_api/pubspec.yaml`**

```yaml
name: practice_audio_api
description: Metronome and practice-cue contracts, independent of any platform.
version: 0.1.0
publish_to: none

environment:
  sdk: ^3.6.0

resolution: workspace

dev_dependencies:
  lints: ^5.0.0
  test: ^1.25.0
```

- [ ] **Step 3: Write the failing test**

Delete the generated test file and replace `packages/practice_audio_api/test/practice_audio_api_test.dart` with:

```dart
import 'package:practice_audio_api/practice_audio_api.dart';
import 'package:test/test.dart';

void main() {
  test('package exposes its identity through the public barrel file', () {
    expect(practiceAudioApiPackageName, 'practice_audio_api');
  });
}
```

- [ ] **Step 4: Run the test to verify it fails**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_audio_api && dart test
```

Expected: FAIL — `Undefined name 'practiceAudioApiPackageName'`.

- [ ] **Step 5: Write the minimal implementation**

Delete the generated `lib/src/` file, then replace `packages/practice_audio_api/lib/practice_audio_api.dart` with:

```dart
/// Contracts for metronome playback and semantic practice cues.
///
/// Implementations live in platform packages such as `practice_audio_android`.
/// `practice_core` must never depend on this package — it emits semantic cues
/// which the app maps onto these contracts.
library;

/// Identifies this package. Placeholder until the contracts land in Stage 5.
const String practiceAudioApiPackageName = 'practice_audio_api';
```

- [ ] **Step 6: Run the test to verify it passes**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_audio_api && dart test
```

Expected: `All tests passed!` (1 test)

- [ ] **Step 7: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add packages/practice_audio_api && git commit -m "feat(audio): scaffold practice_audio_api contracts package"
```

---

## Task 6: `practice_data` package

**Files:**
- Create: `packages/practice_data/` (via `dart create`)
- Modify: `packages/practice_data/pubspec.yaml`
- Create: `packages/practice_data/lib/practice_data.dart`
- Test: `packages/practice_data/test/practice_data_test.dart`

- [ ] **Step 1: Generate the package**

```bash
cd /c/Users/Hossam/guitar_practice && dart create -t package packages/practice_data --no-pub
```

Expected: `Created project practice_data in packages/practice_data!`

- [ ] **Step 2: Replace `packages/practice_data/pubspec.yaml`**

```yaml
name: practice_data
description: Local persistence for practice content and history.
version: 0.1.0
publish_to: none

environment:
  sdk: ^3.6.0

resolution: workspace

dependencies:
  practice_core: ^0.1.0

dev_dependencies:
  lints: ^5.0.0
  test: ^1.25.0
```

`drift` is added in Stage 3, not now. This package stays pure Dart; the app injects the platform database opener.

- [ ] **Step 3: Write the failing test**

Delete the generated test file and replace `packages/practice_data/test/practice_data_test.dart` with:

```dart
import 'package:practice_core/practice_core.dart';
import 'package:practice_data/practice_data.dart';
import 'package:test/test.dart';

void main() {
  test('package exposes its identity through the public barrel file', () {
    expect(practiceDataPackageName, 'practice_data');
  });

  test('package can reach practice_core, proving the workspace edge resolves', () {
    expect(practiceCorePackageName, 'practice_core');
  });
}
```

- [ ] **Step 4: Run the test to verify it fails**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_data && dart test
```

Expected: FAIL — `Undefined name 'practiceDataPackageName'`.

- [ ] **Step 5: Write the minimal implementation**

Delete the generated `lib/src/` file, then replace `packages/practice_data/lib/practice_data.dart` with:

```dart
/// Local persistence for practice content and history.
///
/// Depends on `practice_core` for domain models and repository interfaces.
/// Must never depend on the audio packages or the app.
library;

/// Identifies this package. Placeholder until the schema lands in Stage 3.
const String practiceDataPackageName = 'practice_data';
```

- [ ] **Step 6: Run the test to verify it passes**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_data && dart test
```

Expected: `All tests passed!` (2 tests)

- [ ] **Step 7: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add packages/practice_data && git commit -m "feat(data): scaffold practice_data package depending on practice_core"
```

---

## Task 7: `practice_audio_android` plugin

**Files:**
- Create: `packages/practice_audio_android/` (via `flutter create`)
- Modify: `packages/practice_audio_android/pubspec.yaml`
- Test: `packages/practice_audio_android/test/practice_audio_android_test.dart`

- [ ] **Step 1: Generate the plugin**

```bash
cd /c/Users/Hossam/guitar_practice && flutter create --template=plugin --platforms=android --org io.github.samdozer packages/practice_audio_android
```

Expected: a summary listing the generated plugin files, including `android/src/main/kotlin/...`.

- [ ] **Step 2: Replace `packages/practice_audio_android/pubspec.yaml`**

```yaml
name: practice_audio_android
description: Android metronome and practice-cue engine.
version: 0.1.0
publish_to: none

environment:
  sdk: ^3.6.0
  flutter: ">=3.3.0"

resolution: workspace

dependencies:
  flutter:
    sdk: flutter
  practice_audio_api: ^0.1.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  lints: ^5.0.0

flutter:
  plugin:
    platforms:
      android:
        package: io.github.samdozer.practice_audio_android
        pluginClass: PracticeAudioAndroidPlugin
```

Confirm `package:` and `pluginClass:` match the values `flutter create` generated; correct them here if they differ.

- [ ] **Step 3: Write the failing test**

Delete every generated file under `packages/practice_audio_android/test/` and create `packages/practice_audio_android/test/practice_audio_android_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:practice_audio_api/practice_audio_api.dart';

void main() {
  test('plugin can reach practice_audio_api, proving the workspace edge resolves', () {
    expect(practiceAudioApiPackageName, 'practice_audio_api');
  });
}
```

- [ ] **Step 4: Run the test to verify it fails**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_audio_android && flutter test
```

Expected: FAIL — the target of the `practice_audio_api` import does not resolve, because the workspace has not been resolved yet. This passes after Task 8's `flutter pub get`.

- [ ] **Step 5: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add packages/practice_audio_android && git commit -m "feat(audio): scaffold practice_audio_android plugin"
```

---

## Task 8: Flutter app and first workspace resolution

**Files:**
- Create: `apps/guitar_practice_app/` (via `flutter create`)
- Modify: `apps/guitar_practice_app/pubspec.yaml`
- Modify: `apps/guitar_practice_app/lib/main.dart`
- Test: `apps/guitar_practice_app/test/app_test.dart`

- [ ] **Step 1: Generate the app**

```bash
cd /c/Users/Hossam/guitar_practice && flutter create --project-name guitar_practice_app --org io.github.samdozer --platforms=android apps/guitar_practice_app
```

Expected: a summary ending with instructions to `flutter run`.

This generates `applicationId "io.github.samdozer.guitar_practice_app"`, which is
valid but carries underscores by convention-breaking accident. Step 1a pins the
intended value.

- [ ] **Step 1a: Pin the application ID and namespace**

In `apps/guitar_practice_app/android/app/build.gradle` (or `build.gradle.kts`,
depending on the generated template), set both values explicitly:

```groovy
android {
    namespace = "io.github.samdozer.guitarpractice"

    defaultConfig {
        applicationId = "io.github.samdozer.guitarpractice"
    }
}
```

Leave every other generated value untouched. Verify afterwards:

```bash
cd /c/Users/Hossam/guitar_practice && grep -rn "io.github.samdozer" apps/guitar_practice_app/android/app/build.gradle*
```

Expected: two matches, both reading `io.github.samdozer.guitarpractice`.

- [ ] **Step 2: Replace `apps/guitar_practice_app/pubspec.yaml`**

```yaml
name: guitar_practice_app
description: Structured guitar practice application.
version: 0.1.0
publish_to: none

environment:
  sdk: ^3.6.0
  flutter: ">=3.3.0"

resolution: workspace

dependencies:
  flutter:
    sdk: flutter
  practice_core: ^0.1.0
  practice_data: ^0.1.0
  practice_audio_api: ^0.1.0
  practice_audio_android: ^0.1.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  lints: ^5.0.0

flutter:
  uses-material-design: true
```

- [ ] **Step 3: Resolve the whole workspace**

```bash
cd /c/Users/Hossam/guitar_practice && flutter pub get
```

Expected: `Resolving dependencies in the workspace...` followed by `Got dependencies!`. Every member package resolves in one pass. If a member is missing from the root `workspace:` list, pub names it here.

- [ ] **Step 4: Write the failing test**

Delete the generated `apps/guitar_practice_app/test/widget_test.dart` and create `apps/guitar_practice_app/test/app_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:guitar_practice_app/main.dart';

void main() {
  testWidgets('app boots and shows its placeholder title', (tester) async {
    await tester.pumpWidget(const GuitarPracticeApp());
    expect(find.text('Guitar Practice'), findsOneWidget);
  });
}
```

- [ ] **Step 5: Run the test to verify it fails**

```bash
cd /c/Users/Hossam/guitar_practice/apps/guitar_practice_app && flutter test
```

Expected: FAIL — `Undefined name 'GuitarPracticeApp'`.

- [ ] **Step 6: Write the minimal implementation**

Replace `apps/guitar_practice_app/lib/main.dart` entirely:

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const GuitarPracticeApp());
}

/// Composition root. Theme and dependency wiring arrive in Stage 4 onward.
class GuitarPracticeApp extends StatelessWidget {
  const GuitarPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Guitar Practice',
      home: Scaffold(
        body: Center(child: Text('Guitar Practice')),
      ),
    );
  }
}
```

- [ ] **Step 7: Run the test to verify it passes**

```bash
cd /c/Users/Hossam/guitar_practice/apps/guitar_practice_app && flutter test
```

Expected: `All tests passed!` (1 test)

- [ ] **Step 8: Verify the plugin test now passes**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_audio_android && flutter test
```

Expected: `All tests passed!` (1 test). The Task 7 Step 4 failure is now resolved by workspace resolution.

- [ ] **Step 9: Build a debug APK and verify the artifact**

> **Do not install or launch anything on the physical device.** See the device
> deployment policy in Method §11a. `flutter run`, `flutter install`, and
> `adb install` against the handset are prohibited without explicit per-stage
> approval.

```bash
cd /c/Users/Hossam/guitar_practice/apps/guitar_practice_app && flutter build apk --debug
```

Expected: `√ Built build\app\outputs\flutter-apk\app-debug.apk`. The first run also downloads the Gradle distribution, the NDK, and CMake, so allow 15–20 minutes.

Then verify the artifact carries the intended identity:

```bash
"$LOCALAPPDATA/Android/Sdk/build-tools/36.0.0/aapt2.exe" dump badging apps/guitar_practice_app/build/app/outputs/flutter-apk/app-debug.apk | grep -E "^package:|^launchable-activity:"
```

Expected: `package: name='io.github.samdozer.guitarpractice'` and `launchable-activity: name='io.github.samdozer.guitarpractice.MainActivity'`.

**This is the stage's central proof: the workspace compiles to a correctly identified Android artifact.**

- [ ] **Step 10: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add apps && git commit -m "feat(app): scaffold Flutter app and resolve the full workspace"
```

---

## Task 9: `arch_check` dependency rule enforcement

**Files:**
- Create: `tools/arch_check/` (via `dart create`)
- Modify: `tools/arch_check/pubspec.yaml`
- Create: `tools/arch_check/lib/arch_check.dart`
- Create: `tools/arch_check/bin/arch_check.dart`
- Test: `tools/arch_check/test/arch_check_test.dart`

This is the task that makes the architecture enforceable rather than aspirational.

- [ ] **Step 1: Generate the package**

```bash
cd /c/Users/Hossam/guitar_practice && dart create -t package tools/arch_check --no-pub
```

Expected: `Created project arch_check in tools/arch_check!`

- [ ] **Step 2: Replace `tools/arch_check/pubspec.yaml`**

```yaml
name: arch_check
description: Enforces package dependency direction across the workspace.
version: 0.1.0
publish_to: none

environment:
  sdk: ^3.6.0

resolution: workspace

dependencies:
  yaml: ^3.1.2

dev_dependencies:
  lints: ^5.0.0
  test: ^1.25.0
```

- [ ] **Step 3: Write the failing tests**

Delete the generated test file and create `tools/arch_check/test/arch_check_test.dart`:

```dart
import 'package:arch_check/arch_check.dart';
import 'package:test/test.dart';

void main() {
  group('practice_core', () {
    test('rejects a dependency on flutter', () {
      final violations = findViolations(
        packageName: 'practice_core',
        dependencies: {'flutter'},
      );
      expect(violations, ['practice_core must not depend on flutter']);
    });

    test('rejects a dependency on practice_audio_api', () {
      final violations = findViolations(
        packageName: 'practice_core',
        dependencies: {'practice_audio_api'},
      );
      expect(violations, ['practice_core must not depend on practice_audio_api']);
    });

    test('rejects an external dependency outside the allowlist', () {
      final violations = findViolations(
        packageName: 'practice_core',
        dependencies: {'http'},
      );
      expect(violations, ['practice_core must not depend on http']);
    });

    test('accepts allowlisted external dependencies', () {
      final violations = findViolations(
        packageName: 'practice_core',
        dependencies: {'meta', 'collection', 'uuid'},
      );
      expect(violations, isEmpty);
    });
  });

  group('practice_data', () {
    test('accepts a dependency on practice_core', () {
      final violations = findViolations(
        packageName: 'practice_data',
        dependencies: {'practice_core', 'drift'},
      );
      expect(violations, isEmpty);
    });

    test('rejects a dependency on practice_audio_api', () {
      final violations = findViolations(
        packageName: 'practice_data',
        dependencies: {'practice_audio_api'},
      );
      expect(violations, ['practice_data must not depend on practice_audio_api']);
    });
  });

  group('practice_audio_api', () {
    test('rejects a dependency on practice_core', () {
      final violations = findViolations(
        packageName: 'practice_audio_api',
        dependencies: {'practice_core'},
      );
      expect(violations, ['practice_audio_api must not depend on practice_core']);
    });

    test('rejects a dependency on flutter', () {
      final violations = findViolations(
        packageName: 'practice_audio_api',
        dependencies: {'flutter'},
      );
      expect(violations, ['practice_audio_api must not depend on flutter']);
    });
  });

  group('practice_audio_android', () {
    test('accepts practice_audio_api and flutter', () {
      final violations = findViolations(
        packageName: 'practice_audio_android',
        dependencies: {'practice_audio_api', 'flutter'},
      );
      expect(violations, isEmpty);
    });

    test('rejects a dependency on practice_data', () {
      final violations = findViolations(
        packageName: 'practice_audio_android',
        dependencies: {'practice_data'},
      );
      expect(violations,
          ['practice_audio_android must not depend on practice_data']);
    });
  });

  group('guitar_practice_app', () {
    test('accepts every workspace package', () {
      final violations = findViolations(
        packageName: 'guitar_practice_app',
        dependencies: {
          'practice_core',
          'practice_data',
          'practice_audio_api',
          'practice_audio_android',
          'flutter',
        },
      );
      expect(violations, isEmpty);
    });
  });

  test('unknown packages are not policed', () {
    final violations = findViolations(
      packageName: 'some_future_package',
      dependencies: {'anything'},
    );
    expect(violations, isEmpty);
  });
}
```

- [ ] **Step 4: Run the tests to verify they fail**

```bash
cd /c/Users/Hossam/guitar_practice/tools/arch_check && dart test
```

Expected: FAIL — `Undefined name 'findViolations'`.

- [ ] **Step 5: Write the implementation**

Delete the generated `lib/src/` file, then replace `tools/arch_check/lib/arch_check.dart`:

```dart
/// Enforces the package dependency direction defined in the frozen Method v5.
library;

/// Every package that participates in the workspace dependency rules.
const Set<String> workspacePackages = {
  'guitar_practice_app',
  'practice_core',
  'practice_data',
  'practice_audio_api',
  'practice_audio_android',
};

/// The rule applied to one package.
class PackageRule {
  const PackageRule({
    required this.allowedWorkspaceDeps,
    required this.allowsFlutter,
    this.allowedExternalDeps,
  });

  /// Workspace packages this package may depend on.
  final Set<String> allowedWorkspaceDeps;

  /// Whether this package may depend on the Flutter SDK.
  final bool allowsFlutter;

  /// When non-null, the only external packages permitted. When null, external
  /// dependencies are unrestricted.
  final Set<String>? allowedExternalDeps;
}

const Map<String, PackageRule> packageRules = {
  'practice_core': PackageRule(
    allowedWorkspaceDeps: {},
    allowsFlutter: false,
    allowedExternalDeps: {'meta', 'collection', 'uuid'},
  ),
  'practice_audio_api': PackageRule(
    allowedWorkspaceDeps: {},
    allowsFlutter: false,
  ),
  'practice_data': PackageRule(
    allowedWorkspaceDeps: {'practice_core'},
    allowsFlutter: false,
  ),
  'practice_audio_android': PackageRule(
    allowedWorkspaceDeps: {'practice_audio_api'},
    allowsFlutter: true,
  ),
  'guitar_practice_app': PackageRule(
    allowedWorkspaceDeps: {
      'practice_core',
      'practice_data',
      'practice_audio_api',
      'practice_audio_android',
    },
    allowsFlutter: true,
  ),
};

/// Returns a human-readable violation for every forbidden dependency.
///
/// Packages without a rule are not policed, so adding a new package does not
/// silently fail CI before its rule is written.
List<String> findViolations({
  required String packageName,
  required Set<String> dependencies,
}) {
  final rule = packageRules[packageName];
  if (rule == null) return const [];

  final violations = <String>[];

  for (final dependency in dependencies) {
    if (dependency == 'flutter' || dependency == 'flutter_test') {
      if (!rule.allowsFlutter) {
        violations.add('$packageName must not depend on $dependency');
      }
      continue;
    }

    if (workspacePackages.contains(dependency)) {
      if (!rule.allowedWorkspaceDeps.contains(dependency)) {
        violations.add('$packageName must not depend on $dependency');
      }
      continue;
    }

    final allowedExternal = rule.allowedExternalDeps;
    if (allowedExternal != null && !allowedExternal.contains(dependency)) {
      violations.add('$packageName must not depend on $dependency');
    }
  }

  violations.sort();
  return violations;
}
```

- [ ] **Step 6: Run the tests to verify they pass**

```bash
cd /c/Users/Hossam/guitar_practice/tools/arch_check && dart test
```

Expected: `All tests passed!` (12 tests)

- [ ] **Step 7: Write the executable that reads the real pubspecs**

Create `tools/arch_check/bin/arch_check.dart`:

```dart
import 'dart:io';

import 'package:arch_check/arch_check.dart';
import 'package:yaml/yaml.dart';

/// Directories searched for member packages, relative to the workspace root.
const List<String> searchRoots = ['apps', 'packages'];

void main(List<String> args) {
  final root = Directory.current;
  final allViolations = <String>[];
  var checked = 0;

  for (final searchRoot in searchRoots) {
    final dir = Directory('${root.path}/$searchRoot');
    if (!dir.existsSync()) continue;

    for (final entity in dir.listSync()) {
      if (entity is! Directory) continue;

      final pubspec = File('${entity.path}/pubspec.yaml');
      if (!pubspec.existsSync()) continue;

      final doc = loadYaml(pubspec.readAsStringSync()) as YamlMap;
      final name = doc['name'] as String;

      final dependencies = <String>{
        ...?_keysOf(doc['dependencies']),
        ...?_keysOf(doc['dev_dependencies']),
      };

      final violations =
          findViolations(packageName: name, dependencies: dependencies);
      allViolations.addAll(violations);
      checked++;
    }
  }

  if (allViolations.isEmpty) {
    stdout.writeln('arch_check: $checked packages checked, no violations.');
    return;
  }

  stderr.writeln('arch_check: dependency direction violated.');
  for (final violation in allViolations) {
    stderr.writeln('  - $violation');
  }
  exit(1);
}

Iterable<String>? _keysOf(Object? node) {
  if (node is! YamlMap) return null;
  return node.keys.cast<String>();
}
```

- [ ] **Step 8: Run the checker against the real workspace**

```bash
cd /c/Users/Hossam/guitar_practice && dart run tools/arch_check/bin/arch_check.dart
```

Expected: `arch_check: 5 packages checked, no violations.`

- [ ] **Step 9: Prove the checker actually fails**

Temporarily add `practice_audio_api: ^0.1.0` under `dependencies:` in `packages/practice_core/pubspec.yaml`, then:

```bash
cd /c/Users/Hossam/guitar_practice && dart run tools/arch_check/bin/arch_check.dart
```

Expected: exit code 1 and `- practice_core must not depend on practice_audio_api`.

**Revert that pubspec change before continuing.** Confirm with:

```bash
cd /c/Users/Hossam/guitar_practice && git diff --stat packages/practice_core
```

Expected: no output.

- [ ] **Step 10: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add tools && git commit -m "feat(tooling): add arch_check dependency direction enforcement"
```

---

## Task 10: Continuous integration

**Files:**
- Create: `.github/workflows/ci.yaml`

- [ ] **Step 1: Create the workflow**

```yaml
name: CI

on:
  push:
    branches: [main]
  pull_request:

jobs:
  verify:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - uses: subosito/flutter-action@v2
        with:
          channel: stable

      - name: Report toolchain
        run: flutter --version

      - name: Resolve workspace
        run: flutter pub get

      - name: Analyze
        run: dart analyze

      - name: Enforce dependency direction
        run: dart run tools/arch_check/bin/arch_check.dart

      - name: Test practice_core
        run: dart test
        working-directory: packages/practice_core

      - name: Test practice_audio_api
        run: dart test
        working-directory: packages/practice_audio_api

      - name: Test practice_data
        run: dart test
        working-directory: packages/practice_data

      - name: Test arch_check
        run: dart test
        working-directory: tools/arch_check

      - name: Test practice_audio_android
        run: flutter test
        working-directory: packages/practice_audio_android

      - name: Test guitar_practice_app
        run: flutter test
        working-directory: apps/guitar_practice_app
```

- [ ] **Step 2: Commit**

```bash
cd /c/Users/Hossam/guitar_practice && git add .github && git commit -m "ci: analyze, enforce dependency direction, and test every package"
```

---

## Task 11: Full verification

**Files:** none

- [ ] **Step 1: Clean resolve from the workspace root**

```bash
cd /c/Users/Hossam/guitar_practice && flutter pub get
```

Expected: `Got dependencies!` with no warnings about missing workspace members.

- [ ] **Step 2: Analyze the entire workspace**

```bash
cd /c/Users/Hossam/guitar_practice && dart analyze
```

Expected: `No issues found!`

- [ ] **Step 3: Enforce dependency direction**

```bash
cd /c/Users/Hossam/guitar_practice && dart run tools/arch_check/bin/arch_check.dart
```

Expected: `arch_check: 5 packages checked, no violations.`

- [ ] **Step 4: Run every test suite**

```bash
cd /c/Users/Hossam/guitar_practice/packages/practice_core && dart test && cd ../practice_audio_api && dart test && cd ../practice_data && dart test && cd ../../tools/arch_check && dart test && cd ../../packages/practice_audio_android && flutter test && cd ../../apps/guitar_practice_app && flutter test
```

Expected: `All tests passed!` six times — 1, 1, 2, 12, 1, 1 tests respectively.

- [ ] **Step 5: Confirm the reference device is detected**

Detection only — nothing is installed or launched.

```bash
"$LOCALAPPDATA/Android/Sdk/platform-tools/adb.exe" devices -l
```

Expected: the device listed with state `device` (not `unauthorized`). If adb reports no devices, start its daemon with `adb start-server` first; if it reports `unauthorized`, accept the RSA prompt on the phone.

- [ ] **Step 6: Confirm a clean working tree**

```bash
cd /c/Users/Hossam/guitar_practice && git status --short
```

Expected: no output.

---

## Stage 0 exit criteria

- [ ] Flutter and the Android toolchain report clean in `flutter doctor`
- [ ] An Android debug APK builds successfully and carries the configured
      application ID, **and** the reference S20 FE is correctly detected and
      authorised by adb/flutter. **Nothing is installed on the device.**
- [ ] Five workspace packages plus `tools/arch_check` resolve in a single `flutter pub get`
- [ ] `dart analyze` reports no issues across the whole workspace
- [ ] `arch_check` passes, and has been *proven* to fail on a real violation
- [ ] All six test suites pass
- [ ] CI workflow committed
- [ ] Working tree clean; every task committed separately

**Do not begin Stage 1 until these are demonstrated and approved.**
