#!/usr/bin/env bash
#
# monitor-hotplug.sh — configura automaticamente o monitor externo ao
# conectar/desconectar, sem precisar de logout/login (X11 + i3).
#
# Reage a eventos de hotplug de DRM via "udevadm monitor" e aplica um
# layout com xrandr. Não requer pacotes extras.
#
set -u

# Garante variáveis do X mesmo quando iniciado pelo i3
export DISPLAY="${DISPLAY:-:0}"
export XAUTHORITY="${XAUTHORITY:-$HOME/.Xauthority}"

INTERNAL="eDP-1"   # tela do notebook
EXTERNAL="HDMI-1"  # porta externa

log() { printf '[monitor-hotplug] %s\n' "$*"; }

apply_layout() {
    # deixa o kernel/X estabilizar o novo estado antes de consultar
    sleep 1

    if xrandr 2>/dev/null | grep -q "^${EXTERNAL} connected"; then
        # respeita a preferência de lado (ver monitor-side.sh)
        local side
        side=$(cat "$HOME/.config/i3/monitor-side" 2>/dev/null || echo right)
        [ "$side" = left ] || side=right
        log "externo conectado -> ligando ${EXTERNAL} à ${side}"
        if [ "$side" = left ]; then
            xrandr --output "$EXTERNAL" --auto --left-of "$INTERNAL"
        else
            xrandr --output "$EXTERNAL" --auto --right-of "$INTERNAL"
        fi
    else
        log "externo desconectado -> desligando ${EXTERNAL}"
        xrandr --output "$EXTERNAL" --off 2>/dev/null
        xrandr --output "$INTERNAL" --auto
        # traz de volta janelas que ficaram no monitor removido
        command -v i3-msg >/dev/null 2>&1 && i3-msg reload >/dev/null 2>&1
    fi
}

# Aplica uma vez ao iniciar (estado correto já no login)
apply_layout

# Reage a cada evento DRM (conexão/desconexão de monitor)
stdbuf -oL udevadm monitor --subsystem-match=drm --kernel 2>/dev/null \
| while read -r line; do
    case "$line" in
        *change*|*add*) apply_layout ;;
    esac
done