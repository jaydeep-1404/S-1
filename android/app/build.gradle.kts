import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
//    id("com.google.gms.google-services")
//    id("com.google.firebase.crashlytics")
}

android {
    namespace = "com.tripmate.customer"
    compileSdk = 35
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_1_8
        targetCompatibility = JavaVersion.VERSION_1_8
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_1_8.toString()
    }

    defaultConfig {
        minSdk = 21
        targetSdk = 35
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("customer") {
            val props = Properties()
            props.load(FileInputStream(rootProject.file("key_customer.properties")))
            storeFile = file(props["storeFile"] as String)
            storePassword = props["storePassword"] as String
            keyAlias = props["keyAlias"] as String
            keyPassword = props["keyPassword"] as String
        }
        create("agent") {
            val props = Properties()
            props.load(FileInputStream(rootProject.file("key_agent.properties")))
            storeFile = file(props["storeFile"] as String)
            storePassword = props["storePassword"] as String
            keyAlias = props["keyAlias"] as String
            keyPassword = props["keyPassword"] as String
        }
    }


    flavorDimensions += "role"

    productFlavors {
        create("customer") {
            dimension = "role"
            applicationId = "com.tripmate.customer"
            resValue("string", "app_name", "Trip Mate Customer")
            signingConfig = signingConfigs.getByName("customer")
        }
        create("agent") {
            dimension = "role"
            applicationId = "com.tripmate.agent"
            resValue("string", "app_name", "Trip Mate Agent")
            signingConfig = signingConfigs.getByName("agent")
        }
    }

    buildTypes {
        getByName("release") {
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
        getByName("debug") {
            isMinifyEnabled = false
            isShrinkResources = false
        }
    }

}

flutter {
    source = "../.."
}

dependencies {
    implementation("org.jetbrains.kotlin:kotlin-stdlib:1.8.22")
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")

//    // Firebase BOM + Analytics
//    implementation(platform("com.google.firebase:firebase-bom:32.2.0"))
//    implementation("com.google.firebase:firebase-analytics")
//    implementation("com.google.firebase:firebase-crashlytics")
}

// Apply Google Services plugin at the bottom
//apply(plugin = "com.google.gms.google-services")