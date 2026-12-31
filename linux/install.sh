#!/bin/sh
# Puts the wallet into the menu of the current user. Run it again after an update.
set -e
cd "$(dirname "$0")"
apps="${XDG_DATA_HOME:-$HOME/.local/share}"
mkdir -p "$apps/applications" "$apps/icons/hicolor/256x256/apps"
cp org.quantumdag.mobile.png "$apps/icons/hicolor/256x256/apps/"
sed "s|^Exec=.*|Exec=\"$PWD/quantumdag_mobile\"|" quantumdag_mobile.desktop > "$apps/applications/org.quantumdag.mobile.desktop"
echo "QuantumDAG Mobile is in your menu now. Keep this folder where it is."
