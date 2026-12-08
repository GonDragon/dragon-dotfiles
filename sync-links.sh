#!/bin/sh
# sync-links — enlaza los dotfiles del repo en $HOME.
# El repo es la fuente de verdad: cualquier archivo local que choque se BORRA.
# Uso: ./sync-links       aplica los cambios
#      ./sync-links -n    simula (muestra qué borraría y enlazaría)

set -e

PACKAGES="fastfetch hypr kitty rofi zsh mako"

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

# quickshell: se enlaza cada carpeta de .config/quickshell entera, no archivo por archivo
QS_SRC="quickshell/.config/quickshell"
QS_DST="$HOME/.config/quickshell"
echo "→ quickshell"

for src in "$QS_SRC"/*; do
    target="$QS_DST/${src##*/}"

    # Ya apunta a esta carpeta del repo: nada que hacer
    [ "$(readlink -f "$target")" = "$REPO/$src" ] && continue

    if [ -e "$target" ] || [ -L "$target" ]; then
        if [ -n "$DRY" ]; then
            echo "  borraría: $target"
        else
            rm -rf "$target"
            echo "  borrado: $target"
        fi
    fi
done

# El destino tiene que existir: si no, stow falla
if [ -n "$DRY" ] && [ ! -d "$QS_DST" ]; then
    echo "  crearía: $QS_DST"
else
    [ -n "$DRY" ] || mkdir -p "$QS_DST"
    stow $DRY -v -R -d "${QS_SRC%/*}" -t "$QS_DST" "${QS_SRC##*/}"
fi
