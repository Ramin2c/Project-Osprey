# Day 1 Setup Guide

Welcome to **Project Osprey**.

This guide will help you prepare your computer for development.

Today's goal is to complete the host prerequisites and introduce the Git workflow.

The DevContainer configuration, Android build tooling, Android Emulator, and
device debugging are Day 2 work.

---

# Step 1 — Install Docker Desktop

Download Docker Desktop:

https://www.docker.com/products/docker-desktop/

Install it using the default settings.

After installation:

1. Start Docker Desktop.
2. Wait until Docker reports that it is running.

Verify installation:

Open PowerShell:

```bash
docker --version
```

Expected output:

```text
Docker version xx.xx.xx
```

---

# Step 2 — Install Visual Studio Code

Download:

https://code.visualstudio.com/

Install using default settings.

Launch VS Code once to ensure the installation completed successfully.

---

# Step 3 — Install the Dev Containers Extension

Open VS Code.

Open the Extensions view.

Install:

**Dev Containers**

Published by Microsoft.

---

# Step 4 — Clone the Repository

Choose a working directory.

Example:

```bash
git clone <repository-url>
```

Enter the project directory:

```bash
cd project-osprey
```

---

# Step 5 — Open in VS Code

Inside the project folder:

```bash
code .
```

---

# Step 6 — Prepare for the DevContainer

The Dev Containers extension is installed today, but the DevContainer
configuration is created and opened on Day 2.

At that point, choose:

> Reopen in Container

The first container build may take several minutes.

---

# Step 7 — Environment Verification (Day 2)

After the DevContainer has been created on Day 2, verify the Java, Git,
Python, Android build-tooling, emulator, and ADB workflow from inside the
container.

---

# Step 8 — Configure Git (Day 2)

Configure Git inside the DevContainer after it is available on Day 2:

```bash
git config --global user.name "Your Name"
```

```bash
git config --global user.email "your@email.com"
```

Verify:

```bash
git config --global --list
```

---

# Step 9 — Create Your Feature Branch (Day 2)

After the DevContainer is available, never work directly on `main`.

Create your own branch from inside it.

Example:

```bash
git checkout -b feature/<firstname>/<feature-name>
```

Examples:

```bash
git checkout -b feature/ramin/initial-setup
```

```bash
git checkout -b feature/sam/controller-input
```

```bash
git checkout -b feature/arya/networking
```

Verify:

```bash
git branch
```

Your branch should be marked with `*`.

---

# Step 10 — Development Rules

Always:

* Open the project in the DevContainer.
* Commit only from the DevContainer.
* Push only from the DevContainer.
* Keep your branch up to date.
* Ask for help if something does not work.

Do **not**:

* Commit directly to `main`.
* Push unfinished work to `main`.
* Develop outside the DevContainer.
* Commit/Push none project source files such as executables or compile cache

---

# Day 1 Checklist

Before continuing to Day 2, verify:

* Docker Desktop installed
* VS Code installed
* Dev Containers extension installed
* Repository cloned
* Ready to create and open the DevContainer on Day 2
* Understand the Git workflow and feature-branch policy

If all items are complete, you are ready to create the Android development environment on Day 2.

# One Last Thing
Remember that the code and commands used throughout **these lessons are examples, not absolute answers**. The actual implementation in the repository may differ from what you see in the instructions.

Software development also evolves quickly. Languages, libraries, tools, and best practices change over time, so code that works today may need to be adapted tomorrow.

Take that as one final lesson from Day 1:

    Good developers don't just learn how things work today — they learn how to keep learning, experimenting, and adapting.
