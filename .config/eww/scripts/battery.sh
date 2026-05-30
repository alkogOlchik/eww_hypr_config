#!/usr/bin/env bash
set -euo pipefail

bat=""
for d in /sys/class/power_supply/BAT*; do 
    [[ -d "$d" ]] && bat="$d" && break
done

if [[ -z "$bat" ]]; then 
    printf "BAT —"
    exit 0
fi

cap="$(cat "$bat/capacity")"
st="$(cat "$bat/status")"

if [[ "$st" == "Charging" ]]; then
    icon="󱐋"
elif [[ "$st" == "Full" ]]; then
    icon=""
else
    if [[ $cap -ge 90 ]]; then
        icon=""
    elif [[ $cap -ge 70 ]]; then
        icon="" 
    elif [[ $cap -ge 40 ]]; then
        icon="" 
    elif [[ $cap -ge 15 ]]; then
        icon="" 
    else
        icon="" 
    fi
fi

printf "%s %s%%" "$icon" "$cap"