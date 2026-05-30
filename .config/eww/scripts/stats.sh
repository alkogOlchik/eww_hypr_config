#!/usr/bin/env bash
set -euo pipefail

load="$(awk '{print $1}' /proc/loadavg)"
read -r _ total used _ < <(free -m | awk '/Mem:/ {print $1,$2,$3,$4}')

ram_percent=$((used * 100 / total))
printf " %d%%" "$ram_percent"