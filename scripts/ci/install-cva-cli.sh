#!/usr/bin/env bash
# Install create-vlang-app into PATH for bank CI (published binary first).
set -euo pipefail

UNAME_S="$(uname -s 2>/dev/null || echo Linux)"
UNAME_M="$(uname -m 2>/dev/null || echo x86_64)"
EXT=""
DEFAULT_ASSET="create-vlang-app-linux-x86_64"

case "$UNAME_S" in
  Darwin*)
    if [[ "$UNAME_M" == "arm64" || "$UNAME_M" == "aarch64" ]]; then
      DEFAULT_ASSET="create-vlang-app-darwin-aarch64"
    else
      DEFAULT_ASSET="create-vlang-app-darwin-x86_64"
    fi
    ;;
  MINGW*|MSYS*|CYGWIN*)
    EXT=".exe"
    DEFAULT_ASSET="create-vlang-app-windows-x86_64.exe"
    ;;
  *)
    if [[ "$UNAME_M" == "aarch64" || "$UNAME_M" == "arm64" ]]; then
      DEFAULT_ASSET="create-vlang-app-linux-aarch64"
    fi
    ;;
esac

TAG="${CVA_CLI_RELEASE_TAG:-create-vlang-app@0.2.3}"
ASSET="${CVA_CLI_ASSET:-$DEFAULT_ASSET}"
DEST="${CVA_CLI_INSTALL_DIR:-${RUNNER_TEMP:-/tmp}/cva-cli-bin}"
URL="https://github.com/Create-Vlang-App/create-vlang-app/releases/download/${TAG}/${ASSET}"
BIN_PATH="${DEST}/create-vlang-app${EXT}"

mkdir -p "$DEST"

add_to_path() {
  export PATH="${DEST}:${PATH}"
  if [[ -n "${GITHUB_PATH:-}" ]]; then
    echo "${DEST}" >> "${GITHUB_PATH}"
  fi
}

echo "▶ [cva-cli] fetching ${URL}"
if curl -fsSL "$URL" -o "$BIN_PATH"; then
  chmod +x "$BIN_PATH"
  add_to_path
  create-vlang-app --version
  echo "✅ [cva-cli] installed from GitHub Release ${TAG}"
  exit 0
fi

echo "⚠ [cva-cli] release asset unavailable; building from git clone" >&2
CLONE="${RUNNER_TEMP:-/tmp}/create-vlang-app-src"
rm -rf "$CLONE"
git clone --depth 1 https://github.com/Create-Vlang-App/create-vlang-app.git "$CLONE"
(
  cd "$CLONE"
  make build
)
if [[ -f "${CLONE}/create-vlang-app${EXT}" ]]; then
  cp "${CLONE}/create-vlang-app${EXT}" "$BIN_PATH"
else
  cp "${CLONE}/create-vlang-app" "$BIN_PATH"
fi
chmod +x "$BIN_PATH"
add_to_path
create-vlang-app --version
echo "✅ [cva-cli] built from git main (interim until Release assets are stable)"
