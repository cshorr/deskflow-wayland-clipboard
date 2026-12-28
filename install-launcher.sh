#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP="$ROOT/deskflow/build/bin/deskflow"
ICON="$ROOT/deskflow/deploy/linux/org.deskflow.deskflow.png"
DEST="$HOME/.local/share/applications"

if [[ ! -x "$APP" ]]; then
    echo "Deskflow has not been built. Run ./build.sh first."
    exit 1
fi

mkdir -p "$DEST"

cat > "$DEST/org.deskflow.deskflow.desktop" <<DESKTOP
[Desktop Entry]
Name=Deskflow - Wayland Clipboard
Comment=Unofficial Deskflow compatibility build
Exec="$APP"
Path=$ROOT/deskflow
Icon=$ICON
Terminal=false
Type=Application
Categories=Utility;
DESKTOP

echo "Application launcher installed."
