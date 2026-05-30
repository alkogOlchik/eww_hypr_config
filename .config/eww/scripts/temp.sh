#!/usr/bin/env bash
set -euo pipefail
if command -v sensors >/dev/null 2>&1; then
  # берём первую попавшуюся температуру
  t="$(sensors 2>/dev/null | sed -n 's/.*+\([0-9]\+\)\.\([0-9]\+\)°C.*/\1°C/p' | head -n1)"
  printf "%s" "${t:-—}"
else
  printf "—"
fi
