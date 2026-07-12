# Day 1 Setup Guide

Welcome to **Project Osprey**.

This guide will help you prepare your computer for development.

Today's goal is only to install the basic development tools.

Android Studio, the Android Emulator and device debugging will be configured later.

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

# Step 6 — Open the DevContainer

When VS Code detects the DevContainer configuration:

Select:

> Reopen in Container

The first build may take several minutes.

Be patient.

---

# Step 7 — Verify the Environment

Open a terminal inside the DevContainer.

Run:

```bash
java --version
```

```bash
git --version
```

```bash
python3 --version
```

If all commands succeed, the DevContainer is working correctly.

---

# Step 8 — Configure Git

Inside the DevContainer only:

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

# Step 9 — Create Your Feature Branch

Never work directly on `main`.

Create your own branch.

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

---

# Day 1 Checklist

Before continuing to Day 2, verify:

* Docker Desktop installed
* VS Code installed
* Dev Containers extension installed
* Repository cloned
* DevContainer opens successfully
* Java available
* Git configured
* Python available
* Personal feature branch created

If all items are complete, you are ready for the Android development setup in Day 2.
