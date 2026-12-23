#!/bin/sh
set -u

has() { command -v "$1" >/dev/null 2>&1; }

prefer_doas() {
    case "$(uname -s 2>/dev/null || echo unknown)" in
        OpenBSD) return 0 ;;
    esac
    [ -f /etc/alpine-release ] && return 0
    if [ -r /etc/os-release ]; then
        grep -Eqi '^(ID|ID_LIKE)=.*(alpine|openbsd)' /etc/os-release && return 0
    fi
    return 1
}

opcion=$(printf '%s\n' "Apagar" "Reiniciar" "Cerrar sesión" |
    fuzzel --dmenu -p "Sistema: ") || exit 0

ejecutar_energia() {
    accion="$1"

    if has loginctl && loginctl "$accion" >/dev/null 2>&1; then
        exit 0
    fi

    if "$accion" >/dev/null 2>&1; then
        exit 0
    fi

    if prefer_doas; then
        priv_order="doas sudo"
    else
        priv_order="sudo doas"
    fi
    for tool in $priv_order; do
        has "$tool" || continue
        if "$tool" -n "$accion" >/dev/null 2>&1; then
            exit 0
        fi
    done

    printf 'Sin permisos para %s. Configura sudo/doas NOPASSWD o elogind.\n' "$accion" >&2
}

case "$opcion" in
    "Apagar")
        ejecutar_energia poweroff
        ;;
    "Reiniciar")
        ejecutar_energia reboot
        ;;
    "Cerrar sesión")
        labwc --exit
        ;;
esac
