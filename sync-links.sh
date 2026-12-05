#!/bin/sh
# sync-links — enlaza los dotfiles del repo en $HOME.
# El repo es la fuente de verdad: cualquier archivo local que choque se BORRA.
# Uso: ./sync-links       aplica los cambios
#      ./sync-links -n    simula (muestra qué borraría y enlazaría)

set -e

PACKAGES="fastfetch hypr kitty rofi zsh quickshell mako"

command -v stow >/dev/null 2>&1 || { echo "stow no está instalado" >&2; exit 1; }

cd "$(dirname "$0")"
REPO="$(pwd)"

DRY=""
[ "$1" = "-n" ] && DRY="-n"

for pkg in $PACKAGES; do
    if [ ! -d "$pkg" ]; then
        echo "aviso: no existe la carpeta '$pkg', se omite" >&2
        continue
    fi
    echo "→ $pkg"

    # Borrar lo local que choque con archivos del repo
    find "$pkg" -mindepth 1 \( -type f -o -type l \) | while read -r src; do
        target="$HOME/${src#"$pkg"/}"

        # Ya es un enlace a este archivo del repo: nada que hacer
        if [ -L "$target" ] && [ "$(readlink -f "$target")" = "$REPO/$src" ]; then
            continue
        fi

        if [ -e "$target" ] || [ -L "$target" ]; then
            if [ -n "$DRY" ]; then
                echo "  borraría: $target"
            else
                rm -rf "$target"
                echo "  borrado: $target"
            fi
        fi
    done

    stow $DRY -v -R --no-folding -t "$HOME" "$pkg"
done