#!/usr/bin/env bash
# Starts the app like a user would, and waits until it has made its database. That
# takes the system's key store, the plugins and a window.
set -u
program=$1
case "$RUNNER_OS" in
  Linux) data="$(xdg-user-dir DOCUMENTS)/quantumdag_mobile" ;;
  macOS) data="$HOME/Library/Containers/org.quantumdag.mobile/Data/Documents/quantumdag_mobile" ;;
  Windows) data="$(cygpath "$APPDATA")/org.quantumdag/quantumdag_mobile/quantumdag_mobile" ;;
esac
# Contacts, notes and settings.
ready() { [ "$(find "$data" -name '*.hive' 2> /dev/null | wc -l)" -ge 3 ]; }
if [ "$RUNNER_OS" = Linux ]; then
  dbus-run-session -- bash -c '
    echo | gnome-keyring-daemon --unlock --components=secrets > /dev/null
    exec xvfb-run -a -s "-screen 0 1024x900x24" "$0"' "$program" > app.log 2>&1 &
else
  "$program" > app.log 2>&1 &
fi
app=$!
for _ in $(seq 60); do
  ready && break
  sleep 1
done
sleep 5
cat app.log
kill -0 $app || { echo "::error::It ended by itself"; exit 1; }
kill $app
ready || { ls -la "$data"; echo "::error::It made no database"; exit 1; }
