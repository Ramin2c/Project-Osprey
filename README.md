# Project Osprey
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

## Overview

Project Osprey is an educational drone control project exploring alternative human-machine interfaces for drone piloting.

The current goal is to develop a mobile application capable of:

* Reading the user's body/head rotation (yaw) using a smartphone.
* Reading input from two Nintendo Joy-Con controllers.
* Combining all inputs into a unified control model.
* Sending real-time control commands to a programmable drone over Wi-Fi.

The project is intentionally built as a learning platform for:

* Android development
* Embedded systems
* Mobile sensors
* Networking
* Software architecture
* Git workflows
* Team collaboration

The implementation will begin on Android to allow all team members to contribute from a Linux-based DevContainer environment. An iPhone implementation may be developed later.

---

# Repository Structure

```text
.
├── Agenda.md
├── Day1.md … Day8.md
├── DevEnv.md
├── README.md
└── .gitignore
```

The DevContainer configuration and Android application project are planned Day
2 and Day 3 work, so they are not yet present in this repository.

---

# Development Environment

The Android-first prototype will be developed inside a DevContainer. The
configuration is planned for Day 2; until then, this repository contains the
learning roadmap and environment documentation.

The container will contain:

* Java 21
* Android SDK Command Line Tools
* Android Platform Tools
* Kotlin
* Gradle
* Git
* Python
* Codex CLI
* Ollama client

Android Studio, the Android Emulator and the Android SDK graphical tools run on
the Windows host and are configured during Day 2.

---

# Git Workflow

## Main branch

The `main` branch must always remain stable.

No one commits directly to `main`.

---

## Feature branches

Every developer creates their own feature branch.

Recommended naming:

```text
feature/<firstname>/<feature-name>
```

Example:

```text
feature/ramin/controller-input
feature/sam/yaw-calibration
feature/arya/networking
```

---

## Commit Policy

Once the DevContainer is available, all project Git operations must be executed
**from inside the DevContainer**.

This includes:

* git status
* git add
* git commit
* git pull
* git push

The DevContainer is considered the official development environment.

---

# Coding Principles

* Keep commits small.
* Commit frequently.
* Use meaningful commit messages.
* Keep `main` deployable.
* Ask questions early.
* Prefer readable code over clever code.

---

# Educational Goals

This repository is intended as a learning project.

Everyone is encouraged to:

* experiment
* review each other's code
* ask questions
* document discoveries
* improve the architecture

The objective is not only to build a drone controller but also to gain practical experience with modern software engineering practices.

## License

Project Osprey is licensed under the [MIT License](LICENSE).

This project is an open-source hobby and educational initiative aimed at encouraging curiosity, experimentation, and hands-on learning in software engineering, mobile development, and robotics, particularly among high school students.