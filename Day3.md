# Day 3 — First Application Experiment

## Goal

Create and run a very small Android application to validate the Day 2 environment.

## Topics

* Android project structure and Gradle build/run workflow.
* Android Emulator on the Windows host, accessed through the agreed ADB workflow.
* Optional AI-assisted and local AI development tooling.

## Tasks

* Create a simple Android Hello World application.
The goal for this step is to create the smallest useful Android app that proves the project can build and run.

    1. Open the project in the DevContainer.

        Use VS Code and make sure the lower-left corner shows that the workspace is running inside the DevContainer.

    2. Confirm the Android tooling is available.

        Run:

        ```bash
        java -version
        sdkmanager --version
        adb version
        ```

        These commands should confirm that Java, Android SDK command-line tools, and ADB are available inside the DevContainer. Check the outputs carefully and make sure you see a similar output:

        ```bash
            java --version
            openjdk 21.0.8 2025-07-15 LTS
            OpenJDK Runtime Environment Microsoft-11933203 (build 21.0.8+9-LTS)
            OpenJDK 64-Bit Server VM Microsoft-11933203 (build 21.0.8+9-LTS, mixed mode, sharing)
            
            sdkmanager --version
            WARNING: The SDK Manager CLI tool (sdkmanager) is deprecated. Use Android CLI instead.
            The 'android' binary can also be found in the cmdline-tools directory, and 'android sdk' is the replacement for 'sdkmanager'.
            To learn more about the Android CLI and how to use it, see the documentation (https://d.android.com/tools/agents/android-cli)

            22.0

            $ adb version
            Android Debug Bridge version 1.0.41
            Version 37.0.0-14910828
            Installed as /home/vscode/.android-sdk/platform-tools/adb
            Running on Linux 6.6.87.2-microsoft-standard-WSL2 (x86_64)

        ``` 

        Like you may have already noticed, sdk manager suggests to use Android CLI instead so just run the next command to get it into your environment:

        ```bash
        android
        ```

        and wait until it is downloaded and installed.

    3. Create a minimal Android project.

            For now, keep the app simple. The first version only needs to show a basic "Hello World" screen.
            Initial project shape:

        ```bash
        Project-Osprey/
        └── src/
            ├── app/
            ├── build.gradle.kts
            ├── settings.gradle.kts
            └── gradle/
        ```

    4. Keep the first screen intentionally boring.
        The first app should only prove that:
        * the Android project exists 
        * the build system works
        * the emulator can launch the app
        * the team understands the basic edit-build-run loop

        Refer to [Hello World Guideline](HelloWorld-Guide.md) to learn how to build your first Android app.

    5. Commit only after the project structure is understood.

        Before committing, review the generated files so the team has a rough idea of what was created and why.

* Build it from inside the DevContainer and run it on the Android Emulator.
* Optionally run it on an Android phone through ADB.
* If time permits, explore how AI tools could support learning and development.

## Expected outcome

The team has a small, repeatable build-and-run example and knows the next setup gaps to address.

## Notes / open questions

* Which AI tools, if any, should be part of the shared workflow?
