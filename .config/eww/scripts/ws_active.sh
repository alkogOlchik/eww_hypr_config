#!/usr/bin/env bash
set -euo pipefail
active="$(hyprctl -j activeworkspace | sed -n 's/.*"id":[ ]*\([0-9]\+\).*/\1/p')"
active="${active//[[:space:]]/}"
printf "%s" "${active:-1}"
