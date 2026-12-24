import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

/**
 * Release signing material, or null when it has not been configured.
 *
 * Read once at configuration time from an UNTRACKED android/key.properties.
 * Declared before `android { }` because a Kotlin DSL build script is a script:
 * a value used inside the block has to already exist.
 */
val releaseKeystore: Properties? = rootProject.file("key.properties").let { file ->
    if (file.exists()) Properties().apply { file.inputStream().use { load(it) } }
    else null
}

android {
    namespace = "io.github.samdozer.guitarpractice"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // Deliberately unchanged by the rename to Exercio. An applicationId is
        // an app's identity to Android: changing it would make the next build a
        // different app, so an existing install would not upgrade and the user
        // would end up with two icons and one empty database.
        applicationId = "io.github.samdozer.guitarpractice"

        // Flutter's own supported floor and current target. minSdk 24 is the
        // lowest Flutter supports; targetSdk 36 meets Google Play's 31 August
        // 2026 requirement for new apps. Targeting 37 is NOT required and is
        // deliberately not done — the app is tested ON Android 17, not
        // targeting it.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // Google's encrypted dependency list. Nobody else can read it, so F-Droid
    // refuses APKs that carry it.
    dependenciesInfo {
        includeInApk = false
    }

    // Built for one processor type, an APK must hold only that one's libraries.
    // Flutter leaves out its own for the others, but plugins still bring
    // theirs, and Android then picks a folder that has no Flutter in it: the
    // app would install and crash on opening.
    packaging {
        val abis = mapOf(
            "android-arm" to "armeabi-v7a",
            "android-arm64" to "arm64-v8a",
            "android-x64" to "x86_64",
        )
        val targets = (findProperty("target-platform") as String?)
            ?.split(",")
            ?.mapNotNull { abis[it] }
            .orEmpty()
        if (targets.isNotEmpty()) {
            (abis.values - targets.toSet()).forEach {
                jniLibs.excludes += "lib/$it/**"
            }
        }
    }

    testOptions {
        unitTests.isReturnDefaultValues = true
    }

    signingConfigs {
        // Production signing is supplied by an UNTRACKED android/key.properties
        // (or the matching environment variables in CI). Nothing secret is ever
        // committed: no keystore, no password, no alias.
        //
        // android/key.properties:
        //   storeFile=/absolute/path/to/exercio-release.jks
        //   storePassword=...
        //   keyAlias=exercio
        //   keyPassword=...
        if (releaseKeystore != null) {
            create("release") {
                storeFile = file(releaseKeystore.getProperty("storeFile"))
                storePassword = releaseKeystore.getProperty("storePassword")
                keyAlias = releaseKeystore.getProperty("keyAlias")
                keyPassword = releaseKeystore.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            // Real keys when they exist, debug keys otherwise. Falling back is
            // what keeps compatibility testing possible before production
            // credentials are created — an unsigned build could not be
            // installed at all. A debug-signed artifact is NOT publishable, and
            // the build says so out loud.
            signingConfig = if (releaseKeystore != null) {
                signingConfigs.getByName("release")
            } else {
                logger.lifecycle(
                    "Exercio: no android/key.properties — release build is " +
                        "signed with DEBUG keys and cannot be published."
                )
                signingConfigs.getByName("debug")
            }

            // Both on, and both verified by running the release APK's tests
            // rather than assumed. Flutter's own Proguard rules cover the
            // engine and plugins; nothing here uses reflection.
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
}

dependencies {
    // JVM unit tests for the alarm-scheduling decisions. Deliberately plain
    // JUnit: the logic under test is pure Kotlin, so nothing here needs
    // Robolectric or a device.
    testImplementation("junit:junit:4.13.2")
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
