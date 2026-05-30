import java.io.File
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val releaseSigningPropertiesPath = providers.environmentVariable("FOCUSBOMB_KEY_PROPERTIES").orNull
val releaseSigningPropertiesFile = releaseSigningPropertiesPath?.let { file(it) }

if (releaseSigningPropertiesPath != null && releaseSigningPropertiesFile?.isFile != true) {
    error("FOCUSBOMB_KEY_PROPERTIES must point to a readable signing properties file.")
}

val releaseSigningProperties = Properties()
val hasReleaseSigningProperties = releaseSigningPropertiesFile?.isFile == true

if (hasReleaseSigningProperties) {
    releaseSigningPropertiesFile!!.inputStream().use { releaseSigningProperties.load(it) }
}

fun releaseSigningProperty(name: String): String =
    releaseSigningProperties.getProperty(name)
        ?: error("Missing release signing property: $name")

fun releaseSigningFile(name: String): File {
    val path = releaseSigningProperty(name)
    val signingFile = File(path)
    return if (signingFile.isAbsolute) {
        signingFile
    } else {
        releaseSigningPropertiesFile!!.parentFile.resolve(path)
    }
}

android {
    namespace = "io.github.karais89.focusbomb"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "io.github.karais89.focusbomb"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (hasReleaseSigningProperties) {
            create("release") {
                keyAlias = releaseSigningProperty("keyAlias")
                keyPassword = releaseSigningProperty("keyPassword")
                storeFile = releaseSigningFile("storeFile")
                storePassword = releaseSigningProperty("storePassword")
            }
        }
    }

    buildTypes {
        release {
            if (hasReleaseSigningProperties) {
                signingConfig = signingConfigs.getByName("release")
            }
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
