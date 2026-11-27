#!/usr/bin/env bash
# Installs Murmur from the latest release into /Applications and opens it. After that,
# Murmur updates itself.
#
#   curl -fsSL https://raw.githubusercontent.com/georgepstaylor/murmur-releases/main/install.sh | bash
set -euo pipefail

URL="https://github.com/georgepstaylor/murmur-releases/releases/latest/download/Murmur.zip"
DEST="/Applications/Murmur.app"

# The speech engine is built for Apple silicon only.
if [[ "$(uname -m)" != "arm64" ]]; then
  echo "Murmur needs a Mac with Apple silicon." >&2
  exit 1
fi
# The speech engine is built against macOS 26.5.
if ! printf '26.5\n%s\n' "$(sw_vers -productVersion)" | sort -V -C; then
  echo "Murmur needs macOS 26.5 or later (this Mac has $(sw_vers -productVersion))." >&2
  exit 1
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

echo "Downloading Murmur…"
curl -fsSL "$URL" -o "$tmp/Murmur.zip"
ditto -x -k "$tmp/Murmur.zip" "$tmp"

if pgrep -xq Murmur; then
  echo "Quitting the running copy…"
  osascript -e 'quit app id "dev.george.murmur.mac"' >/dev/null 2>&1 || true
  for _ in {1..20}; do pgrep -xq Murmur || break; sleep 0.25; done
fi

rm -rf "$DEST"
ditto "$tmp/Murmur.app" "$DEST"

# Releases are notarized; this check fails if the download was tampered with.
spctl --assess --type execute "$DEST"

echo "Installed Murmur $(defaults read "$DEST/Contents/Info" CFBundleShortVersionString)"
open "$DEST"
