#!/usr/bin/env bash
set -euo pipefail
if ! command -v nmcli >/dev/null 2>&1; then exit 0; fi
state="$(nmcli -t -f WIFI g)"
if [[ "$state" == "enabled" ]]; then
  nmcli radio wifi off
else
  nmcli radio wifi on
fi
