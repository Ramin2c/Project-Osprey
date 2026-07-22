# Development Environment Overview

This document describes the target development environment, tools, SDKs and overall software architecture for the Android-first **Project Osprey** prototype.

The goal is to provide every team member with a reproducible and consistent development environment.

---

# Development Environment

The project uses a **Windows + DevContainer** workflow.

The Windows host is responsible for virtualization, Android Studio, the Android
Emulator, and hardware access. Source editing, builds, tests, Git operations,
and command-line tooling are performed inside the DevContainer once it has been
created during Day 2.

The repository currently contains the roadmap and environment documentation;
the DevContainer configuration and Android project are Day 2 and Day 3 work.

```text
                 Windows Host
                        │
        ┌───────────────┴────────────────┐
        │                                │
 Docker Desktop                  Android Emulator
        │                                │
        │                           ADB Server
        │                                │
        └───────────────┬────────────────┘
                        │
                 VS Code DevContainer
                        │
          Android SDK + Kotlin + Gradle
                        │
                    Build APK
                        │
                        ▼
             Emulator or Android Phone
```

---

# Development Tools

| Tool           | Runs On      | Purpose                              |
| -------------- | ------------ | ------------------------------------ |
| VS Code        | Windows      | Primary IDE                          |
| Dev Containers | Docker       | Reproducible development environment |
| Docker Desktop | Windows      | Runs the development container       |
| Git            | DevContainer | Version control                      |
| GitHub         | Cloud        | Repository hosting and collaboration |

---

# Programming Languages

| Language | Purpose                           |
| -------- | --------------------------------- |
| Kotlin   | Android application               |
| Java 21  | Runtime and Android build tooling |
| Python   | Utility scripts and testing       |

---

# Build System

## Gradle

Gradle is used for:

* compiling the Android application
* dependency management
* running tests
* generating APK files

The project uses the **Gradle Wrapper**, ensuring all developers use the same Gradle version.

---

# Android SDK

The Android SDK is installed inside the DevContainer.

It provides:

* Android build tools
* Platform tools
* SDK command-line tools
* Android APIs

Purpose:

Compile Android applications without requiring Android Studio inside the container.

---

# Android Emulator

Runs on the **Windows host**.

Purpose:

* test the application
* simulate phone sensors
* test networking
* verify UI
* perform most day-to-day development

The emulator is **not** executed inside Docker.

---

# Android Studio

Installed on the Windows host.

Current responsibilities:

* Android Virtual Device (AVD) management
* SDK management
* Emulator updates

Android Studio is **not** required for daily coding.

Development takes place in VS Code.

---

# Android Debug Bridge (ADB)

ADB consists of two parts.

## ADB Server

Runs on the Windows host.

Responsible for:

* communicating with Android devices
* communicating with Android emulators

---

## ADB Client

Runs inside the DevContainer.

Responsible for:

* installing APKs
* debugging applications
* reading logs
* communicating with the host ADB server

The connection from a DevContainer to the Windows-host ADB server is not
automatic. Day 2 must configure a reachable host endpoint for the ADB client,
verify that `adb devices` sees the emulator or phone from inside the container,
and document the chosen configuration for the team.

---

# Version Control

Git is installed inside the DevContainer.

Once the DevContainer is available, all day-to-day project Git operations must
be executed from inside it. Cloning the repository during Day 1 is the initial
bootstrap exception.

Examples:

* git status
* git add
* git commit
* git pull
* git push

No Git operations should be performed outside the DevContainer.

---

# Repository

The project is hosted on GitHub.

GitHub is used for:

* collaboration
* pull requests
* code review
* issue tracking
* documentation

---

# AI Tooling

## Codex CLI

Runs inside the DevContainer.

Purpose:

* code generation
* refactoring
* repository-aware assistance
* explanations

---

## Ollama (Optional)

Runs as a separate Docker service.

Purpose:

* local AI models
* offline development
* private experimentation
* comparing LLMs

Typical models:

* Qwen Coder
* DeepSeek Coder
* Llama

---

# Motion Detection

Android uses the platform Sensor APIs.

Purpose:

* read phone orientation
* calculate yaw
* provide body/head rotation

This replaces the original ESP32-based IMU design.

---

# Controller Input

Android Input APIs are used for reading Nintendo Joy-Con controllers.

Purpose:

* joystick input
* button input
* multiple simultaneous controllers

---

# Networking

Communication with the drone is performed over Wi-Fi using UDP.

Purpose:

* low latency
* lightweight communication
* real-time drone control

---

# Why Android First?

The project begins on Android because it provides:

* development from Windows
* Linux-friendly tooling
* emulator support
* no Mac requirement
* fast prototyping

Once the concept is validated, an iPhone implementation can be developed.

The future iOS version will replace only the platform-specific components while preserving the overall architecture.

---

# Target Project Architecture

```text
UI
│
├── Calibration Screen
├── Settings
└── Debug View
      │
      ▼
Input Layer
│
├── Android Sensors
├── Joy-Con Controllers
├── Emulator Input
└── Fake Input
      │
      ▼
Control Logic
│
├── Calibration
├── Filtering
├── Deadzones
├── Mapping
└── Safety
      │
      ▼
Drone Protocol
│
└── UDP Packet Builder
      │
      ▼
Transport Layer
│
└── UDP Socket
      │
      ▼
Drone
```

---

# Development Responsibilities

## Windows Host

Responsible for:

* Docker Desktop
* VS Code
* Android Studio
* Android Emulator
* ADB Server

---

## DevContainer

Responsible for:

* source code
* Kotlin development
* Java runtime
* Android SDK
* Gradle
* Git
* Codex CLI
* Python
* ADB Client

---

# Development Workflow

```text
Developer
     │
     ▼
VS Code
     │
     ▼
DevContainer
     │
     ├── Build
     ├── Test
     ├── Git
     ├── Codex
     └── adb
             │
             ▼
Windows ADB Server
             │
      ┌──────┴────────┐
      ▼               ▼
Android Emulator   Android Phone
```

---

# Long-Term Vision

The Android implementation serves as the first production-quality prototype.

Once the architecture, controller integration and drone communication have been validated, the project can be ported to iOS.

The long-term objective is to keep the application architecture platform-independent while replacing only the platform-specific input and user interface layers.
