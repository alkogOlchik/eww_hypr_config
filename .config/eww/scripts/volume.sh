#!/usr/bin/env bash
set -euo pipefail
if ! command -v wpctl >/dev/null 2>&1; then exit 0; fi
case "${1:-}" in
  up) wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+ ;;
  down) wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- ;;
  mute) wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle ;;
esac
