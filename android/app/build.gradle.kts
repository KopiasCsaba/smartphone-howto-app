import com.android.build.api.variant.FilterConfiguration

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.smartphonehowto.app"
    // Latest stable API level (the Docker build image adds platforms;android-37.0).
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.smartphonehowto.app"
        minSdk = flutter.minSdkVersion
        targetSdk = 37
        // versionCode/versionName come from pubspec.yaml (version: name+code).
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // No signing config: `flutter build apk --release` produces an unsigned APK,
            // which is signed afterwards with apksigner (make sign / F-Droid).
            signingConfig = null
            // Reproducible builds: no META-INF/version-control-info.textproto (git HEAD).
            vcsInfo.include = false
        }
    }

    // Reproducible builds (F-Droid): don't embed the encrypted dependency-info blob.
    dependenciesInfo {
        includeInApk = false
        includeInBundle = false
    }
}

// Per-ABI APKs (flutter build apk --split-per-abi, F-Droid): versionCode = base * 10 + ABI,
// so a newer version always outranks every ABI of an older one. Replaces Flutter's
// ABI * 1000 + base (this onVariants block runs after Flutter's). Outputs without an ABI
// filter (the universal APK, the AAB for Google Play) keep the base versionCode.
val abiCodes = mapOf("armeabi-v7a" to 1, "arm64-v8a" to 2, "x86_64" to 3)
androidComponents {
    onVariants(selector().all()) { variant ->
        variant.outputs.forEach { output ->
            val abi = output.filters.find { it.filterType == FilterConfiguration.FilterType.ABI }?.identifier
            val abiCode = abiCodes[abi] ?: return@forEach
            output.versionCode.set(flutter.versionCode * 10 + abiCode)
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
