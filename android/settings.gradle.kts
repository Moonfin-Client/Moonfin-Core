pluginManagement {
    val flutterSdkPath = run {
        val properties = java.util.Properties()
        file("local.properties").inputStream().use { properties.load(it) }
        val flutterSdkPath = properties.getProperty("flutter.sdk")
        require(flutterSdkPath != null) { "flutter.sdk not set in local.properties" }
        flutterSdkPath
    }

    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }

    // AGP 9.1.0 embeds R8 9.1.31, whose class merging makes Media3 Transformer
    // load an Android 12-only class on Android 11 and older, so every
    // transcoded download crashes there (androidx/media#2535). R8 9.1.56 has
    // the fix. Drop this when moving to AGP 9.5.0 or newer, which embeds a
    // fixed R8; under a newer AGP this pin would downgrade R8.
    buildscript {
        repositories {
            google()
        }
        dependencies {
            classpath("com.android.tools:r8:9.1.57")
        }
    }
}

plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "9.1.1" apply false
    // START: FlutterFire Configuration
    id("com.google.gms.google-services") version("4.5.0") apply false
    // END: FlutterFire Configuration
    id("org.jetbrains.kotlin.android") version "2.4.10" apply false
    // Keeps moonfin_native_video's Compose compiler plugin on the same version
    // as the Kotlin plugin above.
    id("org.jetbrains.kotlin.plugin.compose") version "2.4.10" apply false
}

include(":app")
