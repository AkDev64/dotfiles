#!/usr/bin/env bash
#
# monitor-side.sh — escolhe de que lado fica o monitor externo (X11 + i3).
#
# Uso:
#   monitor-side.sh left     -> externo à esquerda do principal
#   monitor-side.sh right    -> externo à direita do principal
#   monitor-side.sh toggle   -> alterna (padrão)
#
set -u

export DISPLAY="${DISPLAY:-:0}"
export XAUTHORITY="${XAUTHORITY:-$HOME/.Xauthority}"

INTERNAL="eDP-1"   # tela do notebook
EXTERNAL="HDMI-1"  # porta externa
SIDEFILE="$HOME/.config/i3/monitor-side"

# preferência atual (padrão: right)
cur=$(cat "$SIDEFILE" 2>/dev/null || echo right)
[ "$cur" = left ] || cur=right

case "${1:-toggle}" in
    left)   side=left ;;
    right)  side=right ;;
    toggle) [ "$cur" = left ] && side=right || side=left ;;
    *)      echo "uso: $0 [left|right|toggle]" >&2; exit 1 ;;
esac

# persiste a escolha (vale inclusive quando o monitor não está plugado)
echo "$side" > "$SIDEFILE"

# aplica na hora, se o externo estiver conectado
if xrandr 2>/dev/null | grep -q "^${EXTERNAL} connected"; then
    if [ "$side" = left ]; then
        xrandr --output "$EXTERNAL" --auto --left-of "$INTERNAL"
    else
        xrandr --output "$EXTERNAL" --auto --right-of "$INTERNAL"
    fi
fi

command -v notify-send >/dev/null 2>&1 && \
    notify-send -t 1500 "Monitor externo" "posicionado à ${side}" 2>/dev/null

printf '[monitor-side] externo à %s\n' "$side"