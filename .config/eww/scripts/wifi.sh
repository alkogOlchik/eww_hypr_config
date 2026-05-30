#!/usr/bin/env bash
set -euo pipefail

# Если NetworkManager
if ! command -v nmcli >/dev/null 2>&1; then
  echo "WiFi —"
  exit 0
fi

# Активный wifi
ssid=$(nmcli -t -f ACTIVE,SSID dev wifi | awk -F: '$1=="yes"{print $2; exit}')
if [[ -z "${ssid}" ]]; then
  echo "WiFi Off"
  exit 0
fi

# Сигнал (%)
sig=$(nmcli -t -f IN-USE,SIGNAL dev wifi | awk -F: '$1=="*"{print $2; exit}')
echo "WiFi ${ssid} ${sig}%"
