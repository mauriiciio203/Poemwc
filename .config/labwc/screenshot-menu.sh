#!/bin/sh
set -u
dir="${XDG_PICTURES_DIR:-$HOME/Pictures}"
mkdir -p "$dir" || exit 1
opcion=$(printf '%s\n' "Pantalla completa (Grim)" "Selección de área (Slurp+Grim)" |
    fuzzel --dmenu --prompt="Captura > " --lines=2 --width=30) || exit 0
case "$opcion" in
    "Pantalla completa (Grim)")
        command -v grim >/dev/null 2>&1 || { printf 'grim no está instalado.\n' >&2; exit 1; }
        file="$dir/screenshot_$(date +%Y%m%d_%H%M%S).png"
        grim "$file" && printf 'Captura guardada: %s\n' "$file"
        ;;
    "Selección de área (Slurp+Grim)")
        command -v grim >/dev/null 2>&1 && command -v slurp >/dev/null 2>&1 || {
            printf 'grim/slurp no están instalados.\n' >&2
            exit 1
        }
        area=$(slurp) || exit 0
        [ -n "$area" ] || exit 0
        file="$dir/screenshot_$(date +%Y%m%d_%H%M%S).png"
        grim -g "$area" "$file" && printf 'Captura guardada: %s\n' "$file"
        ;;
esac
