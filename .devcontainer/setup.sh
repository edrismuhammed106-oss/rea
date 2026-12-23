#!/usr/bin/env bash
set -Eeuo pipefail

REA_VERSION="7.1.0"
JADX_VERSION="0.8.0"
JADX_SHA256="4b9a01c23845c123c217840182d2b5f2c26a7ca20dec3d08810b310fc80a2372"
JADX_DIR="$HOME/.local/share/rea/android"
JADX_JAR="$JADX_DIR/jadx-headless-mcp-$JADX_VERSION-all.jar"

if ! command -v ps >/dev/null 2>&1; then
  sudo apt-get update
  sudo apt-get install -y procps
fi

npm install --global --no-audit --no-fund "rea-agents@$REA_VERSION"

mkdir -p "$JADX_DIR"
if [[ ! -f "$JADX_JAR" ]]; then
  curl --fail --location --retry 3 --output "$JADX_JAR" \
    "https://github.com/1013503897/jadx-headless-mcp/releases/download/v$JADX_VERSION/jadx-headless-mcp-$JADX_VERSION-all.jar"
fi

printf '%s  %s\n' "$JADX_SHA256" "$JADX_JAR" | sha256sum --check --status || {
  rm -f "$JADX_JAR"
  echo "JADX checksum verification failed; refusing to use the downloaded file." >&2
  exit 1
}

PROFILE_LINE='export REA_JADX_MCP_JAR="$HOME/.local/share/rea/android/jadx-headless-mcp-0.8.0-all.jar"'
for profile in "$HOME/.bashrc" "$HOME/.profile"; do
  touch "$profile"
  grep -Fqx "$PROFILE_LINE" "$profile" || printf '\n%s\n' "$PROFILE_LINE" >> "$profile"
done

echo "REA $REA_VERSION installed."
echo "JADX $JADX_VERSION downloaded and SHA-256 verified."
echo "Java: $(java -version 2>&1 | head -n 1)"
echo "Node: $(node --version)"
echo "REA: $(rea --version 2>&1 | head -n 1)"
echo "Open a new terminal so REA_JADX_MCP_JAR is loaded."
