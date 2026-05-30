#!/usr/bin/env bash
set -euo pipefail
if ! command -v brightnessctl >/dev/null 2>&1; then exit 0; fi
case "${1:-}" in
  up) brightnessctl set +5% ;;
  down) brightnessctl set 5%- ;;
esac
