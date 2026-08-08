#!/usr/bin/env bash
set -eu
#set -euo pipefail

# Installs the python and its dependencies 
echo "Installing python..."
echo "Removing unused Yarn APT repository..."
sudo rm -f /etc/apt/sources.list.d/yarn.list

apt-get update
apt-get install -y python3 python3-pip

echo "Python version:"
python3 --version

echo "Pip version:"
python3 -m pip --version
sudo ln -sf /usr/bin/python3 /usr/local/bin/python

# Installs the Android command-line SDK

echo "Installing Android..."
ANDROID_SDK_ROOT="${ANDROID_SDK_ROOT:-/home/vscode/.android-sdk}"
CMDLINE_TOOLS_VERSION="15859902"
CMDLINE_TOOLS_SHA256="4e4c464f145a7512b57d088ac6c278c03c9eea610886b35a5e0804e74eedf583"
ANDROID_API_LEVEL="36"
ANDROID_BUILD_TOOLS="36.0.0"

ARCHIVE="/tmp/commandlinetools-linux-${CMDLINE_TOOLS_VERSION}_latest.zip"
ARCHIVE_URL="https://dl.google.com/android/repository/commandlinetools-linux-${CMDLINE_TOOLS_VERSION}_latest.zip"
SDKMANAGER="${ANDROID_SDK_ROOT}/cmdline-tools/latest/bin/sdkmanager"

if ! command -v curl >/dev/null 2>&1 || ! command -v unzip >/dev/null 2>&1; then
  sudo apt-get update
  sudo apt-get install --yes curl unzip
fi

if [ ! -x "${SDKMANAGER}" ]; then
  mkdir -p "${ANDROID_SDK_ROOT}/cmdline-tools"

  curl --fail --location --silent --show-error \
    "${ARCHIVE_URL}" \
    --output "${ARCHIVE}"

  echo "${CMDLINE_TOOLS_SHA256}  ${ARCHIVE}" | sha256sum --check --status

  unzip -q "${ARCHIVE}" -d "${ANDROID_SDK_ROOT}/cmdline-tools"
  mv "${ANDROID_SDK_ROOT}/cmdline-tools/cmdline-tools" \
    "${ANDROID_SDK_ROOT}/cmdline-tools/latest"

  rm -f "${ARCHIVE}"
fi

# set +o pipefail
yes | "${SDKMANAGER}" --sdk_root="${ANDROID_SDK_ROOT}" --licenses >/dev/null
# set -o pipefail

"${SDKMANAGER}" --sdk_root="${ANDROID_SDK_ROOT}" \
  "platform-tools" \
  "platforms;android-${ANDROID_API_LEVEL}" \
  "build-tools;${ANDROID_BUILD_TOOLS}"

set +u  
. /usr/local/sdkman/bin/sdkman-init.sh
sdk install gradle
set -u  

# Graphviz
sudo apt install graphviz --yes

echo "Setting up AI tools in the environment <<SKIPPED>>"
# apt-get update
# apt-get install zstd
# curl -fsSL https://ollama.com/install.sh | sh
# curl -fsSL https://opencode.ai/install | bash

# echo "Running ollama in the background"
# ollama serve &
# sleep 10
# ollama create gemma4-agent -f models/gemma4e4b.model

# echo "Setting OpenCode default model to Gemma4e4b"
# mkdir ~/.config
# mkdir ~/.config/opencode
# cp .devcontainer/opencode.json ~/.config/opencode/opencode.json

echo "All post operations finished."
