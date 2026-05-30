# ~/.config/eww/scripts/utils.sh
#!/usr/bin/env bash
set -euo pipefall

have() { command -v "$1" >/dev/null 2>&1; }
out() { printf "%s\n" "$*"; }