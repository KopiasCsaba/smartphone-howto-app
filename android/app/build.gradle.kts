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

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
