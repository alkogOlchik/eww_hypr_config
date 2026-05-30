#!/usr/bin/env bash
set -u

update() {
  active="$(hyprctl -j activeworkspace 2>/dev/null | sed -n 's/.*"id":[ ]*\([0-9]\+\).*/\1/p')"
  [[ -z "${active}" ]] && active="1"

  # если у тебя pill — раскомментируй:
  STEP=42
  x=$(( (active - 1) * STEP ))

  eww update ws_active="${active}" ws_pill_x="${x}px" 2>/dev/null || true
}

update

# если нет socat или нет сигнатуры — просто polling
if ! command -v socat >/dev/null 2>&1 || [[ -z "${HYPRLAND_INSTANCE_SIGNATURE:-}" ]]; then
  while true; do
    update
    sleep 0.3
  done
fi

XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
SOCK="$XDG_RUNTIME_DIR/hypr/${HYPRLAND_INSTANCE_SIGNATURE}/.socket2.sock"

# если сокет не существует — polling
if [[ ! -S "$SOCK" ]]; then
  while true; do
    update
    sleep 0.3
  done
fi

# слушаем события Hyprland; на любых важных — обновляем
socat -u - "UNIX-CONNECT:${SOCK}" 2>/dev/null | while read -r line; do
  case "$line" in
    workspace*|focusedmon*|movewindow*|openwindow*|closewindow*)
      update
      ;;
  esac
done
