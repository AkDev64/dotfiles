#!/usr/bin/env bash
#
# Menu "Favoritos" do rofi — grade fixa com os aplicativos que você escolher.
#
#   Apps   : ~/.config/rofi/apps-fav.list   (16 apps = grade 4x4)
#   Visual : ~/.config/rofi/grid.rasi       (mesma grade do $mod+m)
#
# O atalho $mod+m continua mostrando todos os aplicativos do sistema.
#
# Uso: apps-fav.sh [opções extras do rofi]

set -u

LIST_CONFIG="${HOME}/.config/rofi/apps-fav.list"
THEME_CONFIG="${HOME}/.config/rofi/grid.rasi"
PROMPT="Favoritos"

APP_DIRS=(
  "${HOME}/.local/share/applications"
  "/usr/local/share/applications"
  "/usr/share/applications"
  "/var/lib/flatpak/exports/share/applications"
  "${HOME}/.local/share/flatpak/exports/share/applications"
  "/var/lib/snapd/desktop/applications"
)

trim() {
  local s="$1"
  s="${s#"${s%%[![:space:]]*}"}"
  s="${s%"${s##*[![:space:]]}"}"
  printf '%s' "$s"
}

[[ -f "$LIST_CONFIG" ]] || { rofi -e "Lista não encontrada: $LIST_CONFIG"; exit 1; }

declare -A DESKTOP_OF
declare -a NAMES

while IFS= read -r line || [[ -n "$line" ]]; do
  line="${line%%#*}"                       # descarta comentário no fim da linha
  line="$(trim "$line")"
  [[ -z "$line" ]] && continue

  id="${line%%|*}"                         # antes do '|'  -> arquivo .desktop
  label="${line#*|}"                       # depois do '|' -> rótulo opcional
  [[ "$label" == "$line" ]] && label=""    # não havia '|'
  id="$(trim "$id")"
  label="$(trim "$label")"
  [[ -z "$id" ]] && continue
  [[ "$id" != *.desktop ]] && id="${id}.desktop"

  path=""
  for d in "${APP_DIRS[@]}"; do
    [[ -f "$d/$id" ]] && { path="$d/$id"; break; }
  done
  [[ -z "$path" ]] && continue

  if [[ -n "$label" ]]; then
    name="$label"
  else
    name="$(grep -m1 '^Name=' "$path" | cut -d= -f2-)"
    [[ -z "$name" ]] && name="$id"
  fi

  key="$name"
  while [[ -n "${DESKTOP_OF[$key]:-}" ]]; do key="$key "; done   # evita nomes repetidos

  DESKTOP_OF["$key"]="$path"
  NAMES+=("$key")
done < "$LIST_CONFIG"

if [[ ${#NAMES[@]} -eq 0 ]]; then
  rofi -e "Nenhum aplicativo válido em $LIST_CONFIG"
  exit 1
fi

# ordem alfabética; troque 'sort' por 'cat' para usar a ordem do seu arquivo
mapfile -t ORDER < <(printf '%s\n' "${NAMES[@]}" | sort)

ROFI_ARGS=(-dmenu -i -show-icons -p "$PROMPT")
[[ -f "$THEME_CONFIG" ]] && ROFI_ARGS+=(-theme "$THEME_CONFIG")

escolha="$(
  for k in "${ORDER[@]}"; do
    path="${DESKTOP_OF[$k]}"
    icon="$(grep -m1 '^Icon=' "$path" | cut -d= -f2-)"
    [[ -z "$icon" ]] && icon="application-x-executable"
    printf '%s\0icon\x1f%s\n' "$k" "$icon"
  done | rofi "${ROFI_ARGS[@]}" "$@"
)"

[[ -z "$escolha" ]] && exit 0

id="$(basename "${DESKTOP_OF[$escolha]}")"
setsid --fork gtk-launch "${id%.desktop}" >/dev/null 2>&1 &