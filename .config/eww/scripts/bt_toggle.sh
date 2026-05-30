#!/usr/bin/env bash
set -euo pipefail
if ! command -v bluetoothctl >/dev/null 2>&1; then exit 0; fi
if bluetoothctl show | grep -q "Powered: yes"; then
  bluetoothctl power off
else
  bluetoothctl power on
fi
