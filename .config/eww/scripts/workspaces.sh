#!/bin/bash

get_workspaces() {
    jq -n -c \
        --argjson mon "$(hyprctl monitors -j)" \
        --argjson cli "$(hyprctl clients -j)" \
        '$mon | [.[].activeWorkspace.id] + [$cli | .[].workspace.id] | flatten | unique | sort'
}
get_workspaces

socat -u UNIX-CONNECT:$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock - | while read -r line; do
    case ${line%%>>*} in
        workspace|focusedmon|openwindow|closewindow|movewindow)
            get_workspaces
            ;;
    esac
done
