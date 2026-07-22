# Day 2 — Development Environment

## Goal

Prepare the shared Android-first environment described in `DevEnv.md`.

## Topics

* Docker and Dev Containers.
* Android SDK, Kotlin, Java, and Gradle tooling in the DevContainer.
* Android Studio, an Android Virtual Device (AVD), and the emulator on the Windows host.
* ADB connectivity from the DevContainer to the host ADB server.

## Tasks

* Check that the Day 1 host prerequisites are available.
* Add and open the DevContainer configuration.
* Configure the Android build tooling in the DevContainer and the emulator/AVD on the Windows host.
* Configure and verify the ADB connection from the DevContainer to the host ADB server.
* Record the chosen ADB endpoint and the verification command so that the setup is repeatable.
* Run the initial environment checks from inside the DevContainer.
* Record setup issues and discoveries for the team.

## Expected outcome

Each participant can open the project in the DevContainer and verify the Android toolchain, emulator, and ADB workflow.

## Notes / open questions

* Which tooling belongs in the shared environment versus on a local host?
* What is the simplest reliable host-to-container ADB configuration for the team?
