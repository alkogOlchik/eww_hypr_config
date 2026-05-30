#!/usr/bin/env bash
set -euo pipefail

# Требуется jq и hyprctl
# Вывод: [ [WSID ["app1" "app2"]] [WSID ["app3"]] ... ]

hyprctl clients -j | jq -cr '
  [
    .[]
    | select(.mapped == true)
    | select((.class // "") != "")
    | select((.title // "") != "")
    | (.workspace.id // -1)
  ]
  | gunique
  | sort
'
