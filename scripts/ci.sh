#!/usr/bin/env bash
# Runs on the CI machine once the emulator is up: installs the app and runs every flow.
set -euo pipefail
adb reverse tcp:4041 tcp:4041   # the app reaches the test server through localhost
adb install -r app.apk
maestro test --format junit --output report.xml --debug-output maestro-debug -e SHOP_PASSWORD="$DEMO_PASSWORD" .
