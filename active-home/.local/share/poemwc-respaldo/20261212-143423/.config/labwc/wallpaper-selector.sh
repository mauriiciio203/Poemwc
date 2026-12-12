#!/bin/sh
set -eu
bin="$HOME/.local/bin"
cache="${XDG_CACHE_HOME:-$HOME/.cache}/wal"
dir="$HOME/Pictures/Wallpapers"
config="${XDG_CONFIG_HOME:-$HOME/.config}"

apply() { "$bin/poem-process" swaybg -i "$1" -m fill; }

get_palette_mode() {
    mode_file="$cache/palette-mode"
    [ -r "$mode_file" ] && read -r mode < "$mode_file" 2>/dev/null || mode="original"
    echo "$mode"
}

have_wal() { command -v wal >/dev/null 2>&1; }

# Convierte 16 colores en un tema JSON para `wal --theme`. Así la paleta
# personalizada se exporta a las plantillas en vez de ser regenerada por wal.
theme_from_colors() {
    colors_file=$1
    img=$2
    python3 - "$colors_file" "$img" <<'PY'
import json
import sys

colors = [line.strip() for line in open(sys.argv[1], encoding="utf-8") if line.strip()]
if len(colors) < 16:
    raise SystemExit("paleta incompleta")
colors = colors[:16]
json.dump({
    "checksum": "None",
    "wallpaper": sys.argv[2],
    "alpha": "100",
    "special": {
        "background": colors[0],
        "foreground": colors[7],
        "cursor": colors[7],
    },
    "colors": {f"color{i}": colors[i] for i in range(16)},
}, sys.stdout)
PY
}

apply_vivid() {
    img=$1
    command -v python3 >/dev/null 2>&1 || return 1
    [ -x "$bin/vivid-extract" ] || return 1
    colors_file="$cache/.palette-vivid"
    theme_file="$cache/.palette-theme.json"
    if ! "$bin/vivid-extract" "$img" > "$colors_file" 2>/dev/null; then
        rm -f "$colors_file" "$theme_file"
        return 1
    fi
    if ! theme_from_colors "$colors_file" "$img" > "$theme_file"; then
        rm -f "$colors_file" "$theme_file"
        return 1
    fi
    if wal --theme "$theme_file" -n -q -t -e -i "$img"; then rc=0; else rc=$?; fi
    rm -f "$colors_file" "$theme_file"
    return $rc
}

apply_palette() {
    img=$1
    [ -f "$img" ] || return 1
    have_wal || return 1
    mode=$(get_palette_mode)
    case "$mode" in
        vivid)    apply_vivid "$img" ;;
        *)        wal -n -q -t -e -i "$img" ;;
    esac || return 1
    printf '%s\n' "$img" > "$cache/wal"
    return 0
}

update_fuzzel() {
    [ -s "$cache/colors-fuzzel.ini" ] || return 0
    f="$config/fuzzel/fuzzel.ini"
    [ -f "$f" ] || return 0
    tmp=$(mktemp "$f.XXXXXX") || return 1
    if ! awk '/^\[colors\]/{exit} {print}' "$f" > "$tmp"; then
        rm -f "$tmp"
        return 1
    fi
    sed -n '/^\[colors\]/,$p' "$cache/colors-fuzzel.ini" >> "$tmp" || {
        rm -f "$tmp"
        return 1
    }
    mv -f "$tmp" "$f"
}

# Al iniciar sesión solo se restaura el fondo. No se ejecuta pywal ni se
# recarga labwc: así ninguna ventana flotante cambia de posición.
if [ "${1:-}" = --restore ]; then
    image=
    [ ! -r "$cache/poem-wallpaper" ] || read -r image < "$cache/poem-wallpaper" || :
    if [ ! -f "$image" ] && [ -r "$cache/wal" ]; then read -r image < "$cache/wal" || :; fi
    [ -f "$image" ] || image="$dir/wallhaven-21j38m_1366x768.png"
    [ ! -f "$image" ] || apply "$image"
    exit 0
fi

# Genera la paleta del modo activo sin tocar fondo, barra ni ventanas.
if [ "${1:-}" = --palette-only ]; then
    [ "$#" -ge 2 ] || { echo "uso: $0 --palette-only IMAGEN" >&2; exit 2; }
    mkdir -p "$cache"
    apply_palette "$2" || {
        echo "wallpaper-selector: no se pudo generar la paleta $(get_palette_mode)" >&2
        exit 1
    }
    exit 0
fi

mkdir -p "$dir" "$cache"
reapply=no
if [ "${1:-}" = --set ]; then
    [ "$#" -ge 2 ] || { echo "uso: $0 --set IMAGEN [--reapply]" >&2; exit 2; }
    image=$2
    [ "${3:-}" = --reapply ] && reapply=yes
else
    image=$(find "$dir" -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' \) |
        fzf --prompt="Wallpaper > " --preview="$bin/wallpaper-preview {}" \
            --preview-window=right:60%:wrap) || exit 0
fi
[ -f "$image" ] || exit 0
export PATH="$bin:$PATH"

prev=
[ ! -r "$cache/poem-wallpaper" ] || read -r prev < "$cache/poem-wallpaper" || :
[ "$image" != "$prev" ] || [ "$reapply" = yes ] || exit 0
printf '%s\n' "$image" > "$cache/poem-wallpaper"

# 1. Fondo primero: cambio inmediato y sin tocar labwc/Waybar.
apply "$image"

# 2. Paleta según modo. En vivid se pasa a wal un tema JSON para que
#    no regenere ni sobrescriba la paleta personalizada.
if have_wal; then
    if ! apply_palette "$image"; then
        echo "wallpaper-selector: no se pudo aplicar la paleta $(get_palette_mode)" >&2
    fi
    update_fuzzel || :
fi

# 3. Waybar y tema. Aplica colores a Waybar, fuzzel, foot, labwc.
#    apply-colors actualiza Waybar, fuzzel, foot (nuevas instancias) y themerc.
#    tema-aplicar --reload envía SIGHUP a labwc para recargar bordes al instante.
"$bin/apply-colors" || :
"$bin/tema-aplicar" --reload || :
exit 0
