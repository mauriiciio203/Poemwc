#!/bin/sh
# Poemwc — selector de wallpaper (fzf dentro de foot, Super + W).
#
#   wallpaper-selector.sh                    elige con fzf
#   wallpaper-selector.sh --set IMAGEN [--reapply]
#   wallpaper-selector.sh --restore          (inicio de sesión) solo restaura el fondo
#   wallpaper-selector.sh --palette-only IMAGEN
#
# La paleta la genera palette-mode según el modo activo (original | vivid).
set -eu
bin="$HOME/.local/bin"
cache="${XDG_CACHE_HOME:-$HOME/.cache}/wal"
dir="$HOME/Pictures/Wallpapers"

apply_bg() { "$bin/poem-process" swaybg -i "$1" -m fill; }

# Al iniciar sesión solo se restaura el fondo: no se genera paleta ni se recarga labwc.
if [ "${1:-}" = --restore ]; then
    image=
    if [ -r "$cache/poem-wallpaper" ]; then read -r image < "$cache/poem-wallpaper" || :; fi
    if [ ! -f "$image" ] && [ -r "$cache/wal" ]; then read -r image < "$cache/wal" || :; fi
    [ -f "$image" ] || image="$dir/wallhaven-21j38m_1366x768.png"
    [ ! -f "$image" ] || apply_bg "$image"
    exit 0
fi

# Solo regenera los archivos de tema del modo activo (sin fondo, barra ni ventanas).
if [ "${1:-}" = --palette-only ]; then
    [ "$#" -ge 2 ] || { echo "uso: $0 --palette-only IMAGEN" >&2; exit 2; }
    exec "$bin/palette-mode" gen "$2"
fi

mkdir -p "$dir" "$cache"
reapply=no
if [ "${1:-}" = --set ]; then
    [ "$#" -ge 2 ] || { echo "uso: $0 --set IMAGEN [--reapply]" >&2; exit 2; }
    image=$2
    [ "${3:-}" = --reapply ] && reapply=yes
else
    image=$(find "$dir" -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' \) |
        fzf --prompt="Wallpaper > " --preview="\"$bin/wallpaper-preview\" {}" \
            --preview-window=right:60%:wrap) || exit 0
fi
[ -f "$image" ] || exit 0
export PATH="$bin:$PATH"

prev=
if [ -r "$cache/poem-wallpaper" ]; then read -r prev < "$cache/poem-wallpaper" || :; fi
[ "$image" != "$prev" ] || [ "$reapply" = yes ] || exit 0
printf '%s\n' "$image" > "$cache/poem-wallpaper"

# 1. Fondo: cambio inmediato, sin tocar labwc ni la barra.
apply_bg "$image"

# 2. Paleta del modo activo y propagación (waybar, fuzzel, foot y borde de labwc).
"$bin/palette-mode" apply "$image" || echo "wallpaper-selector: no se pudo aplicar la paleta" >&2
exit 0
