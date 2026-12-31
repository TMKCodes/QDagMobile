#!/usr/bin/env bash
# Serves the web build with its bridge, opens it in Chrome and checks that the app draws itself. A page that
# fails to start is blank, and building it does not show that.
set -u
folder=$1 chrome=${CHROME:-google-chrome}
# There is no node here. The app has to start without one.
bridge=$(mktemp)
go build -C bridge -o "$bridge" . || exit 1
"$bridge" -listen 127.0.0.1:8123 -web "$folder" -node testnet=127.0.0.1:1 > server.log 2>&1 &
server=$!
trap 'kill $server' EXIT
curl -sS --retry 15 --retry-delay 1 --retry-connrefused -o /dev/null http://127.0.0.1:8123/ || exit 1
"$chrome" --headless=new --enable-logging=stderr --virtual-time-budget=30000 --timeout=60000 \
  --dump-dom http://127.0.0.1:8123/ > page.html 2> chrome.log
grep CONSOLE chrome.log
grep -q "<flutter-view" page.html || { cat page.html; echo "::error::The app did not start"; exit 1; }
if grep -q "CONSOLE.*Uncaught" chrome.log; then
  echo "::error::The app started with an error"
  exit 1
fi
