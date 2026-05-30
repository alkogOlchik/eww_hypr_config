#!/usr/bin/env bash
STEP=42
OFFSET=0

calculate() {
    # Собираем список воркспейсов и активный ID
    ALL_WS=$(jq -s 'add | unique' \
        <(hyprctl clients -j | jq '[.[].workspace.id]') \
        <(hyprctl monitors -j | jq '[.[].activeWorkspace.id]'))
    ACTIVE=$(hyprctl activeworkspace -j | jq '.id')
    
    # Находим индекс и считаем пиксели
    INDEX=$(echo "$ALL_WS" | jq "index($ACTIVE) // 0")
    echo "$(( INDEX * STEP + OFFSET ))px"
}

# Выводим начальное положение
calculate

# Слушаем сокет Hyprland (события workspace, openwindow, closewindow)
socat -u "UNIX-CONNECT:$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock" - | while read -r line; do
    case "$line" in
        workspace*|openwindow*|closewindow*|movewindow*) calculate ;;
    esac
done
