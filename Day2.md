# Day 2 — Development Environment

## Goal

Prepare the shared Android-first environment described in [Development Environment Overview](docs/DevEnv.md).

## Topics

* Docker and Dev Containers.
* Android SDK, Kotlin, Java, and Gradle tooling in the DevContainer.
* Android Studio, an Android Virtual Device (AVD), and the emulator on the Windows host.
* ADB connectivity from the DevContainer to the host ADB server.

## Tasks

### 1. Check the Day 1 host prerequisites

1. Start Docker Desktop and wait until it reports that the engine is running.
2. Open this repository in VS Code on Windows.
3. Confirm that the Microsoft **Dev Containers** extension is installed.
4. Confirm that Android Studio is installed on the Windows host. It manages the Android SDK and AVDs, but is not the daily coding environment.

**Expected result:** Docker Desktop, VS Code, Dev Containers, and Android Studio are available on the Windows host.

### 2. Create and open the DevContainer

1. Review `.devcontainer/devcontainer.json`.
2. The DevContainer automatically runs `.devcontainer/setup-android.sh` the first time it is created.
3. In VS Code, open the Command Palette and select **Dev Containers: Rebuild and Reopen in Container**.
4. Wait for the setup script to download and configure the Android command-line tools.
5. Use the `vscode` user inside the container; students do not need to install Android tooling manually.

**Expected result:** VS Code reconnects to a running DevContainer with Java, Python, Git, Android SDK command-line tools, and ADB available.

### 3. Verify Android build tooling inside the DevContainer

The shared setup script installs:

* Android command-line tools
* Android Platform Tools, including `adb`
* Android API level 36
* Android Build Tools 36.0.0

The Android Emulator and AVD system images are intentionally kept on the Windows host.

From the DevContainer terminal, run:

```bash
java --version
python3 --version
git --version
adb version
sdkmanager --list
```

**Expected result:** every command succeeds, and `sdkmanager --list` shows the installed Android packages.

If the setup script fails, copy the terminal error into the team setup notes rather than attempting a manual SDK installation.

### 4. Create an AVD and start the emulator on Windows

1. On the Windows host, open Android Studio and use **Device Manager** to create an Android Virtual Device.
2. Choose a normal phone profile and a system image compatible with Android API level 36.
3. Start the AVD from Android Studio and wait until it reaches the Android home screen.
4. In a Windows PowerShell terminal, run:

```powershell
adb devices -l
```

**NOTE** you might need to install the [SDK Platform Tools](https://developer.android.com/tools/releases/platform-tools) separately in your Windows host environment, i.e. in case *adb* is not recognized or found. 

**Expected result:** the Windows-host ADB server lists an emulator device.

### 5. Configure ADB from the DevContainer to the Windows host

`adb` inside the container must use the Windows-host ADB server. Do not use `localhost:5037` from inside the container: there, `localhost` refers to the container itself.

1. On the Windows host, stop any existing ADB server and start it so the DevContainer can reach it:

```powershell
adb kill-server
adb -a start-server
adb devices -l
```

2. Ensure the Windows firewall permits this connection only on a trusted local development network. The `-a` option makes the ADB server reachable beyond host loopback, so it should not be used on an untrusted network.
3. In the DevContainer terminal, verify the connection:

```bash
export ADB_SERVER_SOCKET=tcp:host.docker.internal:5037
adb devices -l
```

4. When the command succeeds, add this setting to `.devcontainer/devcontainer.json`:

```json
"ADB_SERVER_SOCKET": "tcp:host.docker.internal:5037"
```

5. Rebuild or reopen the container, then run `adb devices -l` again from its terminal.

**Expected result:** `adb devices -l` inside the DevContainer lists the same emulator as the Windows-host command.

### 6. Record the shared setup and hand off to Day 3

1. Record the Android API level, build-tools version, AVD name/system image, and ADB endpoint in the Day 2 notes or setup pull request.
2. Record any machine-specific issue and its resolution, especially Docker virtualization, Android SDK paths, AVD acceleration, or firewall settings.
3. Do not add emulator data, SDK installations, build output, or local Android configuration files to Git.

**Expected result:** another team member can rebuild the same environment and repeat the ADB verification without relying on undocumented local setup.

## Expected outcome

Each participant can open the project in the DevContainer and verify the Android toolchain, Windows-host emulator, and ADB workflow.
