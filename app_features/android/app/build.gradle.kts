plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")  // updated Kotlin plugin id for AGP 8.9+
    id("dev.flutter.flutter-gradle-plugin") // Flutter plugin must come last
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.googleads"
    compileSdk = 36       // use latest SDK version
    buildToolsVersion = "34.0.3"
     ndkVersion = flutter.ndkVersion

    defaultConfig {
        applicationId = "com.example.googleads"
        minSdk = flutter.minSdkVersion
         targetSdk = 36
        versionCode = 1
        versionName = "1.0.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
            isMinifyEnabled = false
           isShrinkResources = false
        
        }
        debug {
            // optional: debug-specific config
        }
    }
}

flutter {
    source = "../.."
}
