#!/usr/bin/env bash
# Checks the wallet's keys, addresses and signatures as JavaScript, which is what
# the web version runs. Needs Node and the Dart that comes with Flutter.
set -euo pipefail
cd "$(dirname "$0")/../.."
mkdir -p build/js_check
dart compile js -O2 -o build/js_check/check.js tool/js_check/check.dart
node tool/js_check/run.js build/js_check/check.js
