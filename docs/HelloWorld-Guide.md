# Hello World Android App Guideline

A short guide to what each important file does, plus how to build, run, and test the app.

## Project structure

```text
Project-Osprey/
├── app/
│   ├── build.gradle.kts
│   └── src/
│       └── main/
│           ├── AndroidManifest.xml
│           ├── java/com/example/projectosprey/MainActivity.kt
│           └── res/
│               └── values/
│                   ├── strings.xml
│                   └── styles.xml
├── build.gradle.kts
├── gradle.properties
├── gradle/
│   └── wrapper/
├── settings.gradle.kts
└── README.md
```

## What each file is for

### `build.gradle.kts`
The top-level Gradle build file.

It defines the Android and Kotlin plugins used by the project. It is shared project configuration, not the app's actual source code.

### `settings.gradle.kts`
Tells Gradle the name of the project and which modules belong to it.

For this project, it includes the `app` module.

### `gradle.properties`
Contains Gradle and Android build settings.

It keeps useful configuration in one place, such as JVM memory and AndroidX settings.

### `gradle/`
Contains Gradle-related support files.

The `gradle/wrapper/` directory is where Gradle Wrapper files normally live. The wrapper lets a project use a known Gradle version without each developer installing Gradle manually.

### `app/`
The actual Android application module.

This is where the app-specific build settings and source code live.

### `app/build.gradle.kts`
The build file for the `app` module.

It defines things such as:
- Android application settings
- Package/application ID
- Minimum and target Android versions
- Kotlin configuration
- App dependencies

### `app/src/main/`
Contains the main source code and resources for the application.

### `AndroidManifest.xml`
Describes important information about the Android app.

It declares the application and its main activity, and tells Android which activity should start when the app is launched.

### `MainActivity.kt`
The main Kotlin program for this simple app.

It creates a `TextView` and displays:

```text
Hello, Osprey!
```

This is the main piece of code students should read first.

### `strings.xml`
Stores text values used by the application.

The app name, `Project Osprey`, is defined here.

### `styles.xml`
Defines the visual theme used by the application.

For this simple project, it provides a basic Android theme without an action bar.

### `README.md`
Provides basic project information and build instructions.

---

# Build the app

## Option 1 — Android Studio

1. Open the project folder in Android Studio.
2. Let Gradle sync and finish.
3. Wait for any required SDK components to be installed.
4. Select the `app` configuration.
5. Click **Run ▶**.

Android Studio can build and install the app for you.

## Option 2 — Terminal

From the project root:

```bash
gradle assembleDebug
```

The debug APK should appear here:

```text
app/build/outputs/apk/debug/app-debug.apk
```

---

# Run in an Android Emulator

1. Open Android Studio.
2. Open **Device Manager**.
3. Create or start an Android Virtual Device (AVD).
4. Start the emulator.
5. Run the app from Android Studio with **Run ▶**.

### Test

The app should open and display:

```text
Hello, Osprey!
```

If you can see the message, the basic Android build and emulator setup are working.

---

# Run on a real Android phone

1. Enable **Developer Options** on the phone.
2. Enable **USB debugging**.
3. Connect the phone to the computer with USB.
4. Accept the debugging permission on the phone.
5. Make sure the phone appears as a device in Android Studio.
6. Click **Run ▶**.

Android Studio will build and install the app on the phone.

### Test

Open the app on the phone.

You should see:

```text
Hello, Osprey!
```

If it works on the real phone, you have successfully built and deployed a real Android application.

---

# Simple success checklist

- [ ] Project opens in Android Studio
- [ ] Gradle sync completes
- [ ] App builds successfully
- [ ] App runs in the emulator
- [ ] `Hello, Osprey!` appears
- [ ] App runs on a real Android phone
- [ ] `Hello, Osprey!` appears on the phone

## What you learned

If all of the above works, you have learned the basic Android development cycle:

```text
Source code
    ↓
Gradle build
    ↓
APK
    ↓
Emulator or real phone
    ↓
Test
```
