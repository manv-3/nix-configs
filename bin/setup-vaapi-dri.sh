#!/usr/bin/env bash
# Recreate ~/.local/lib/dri symlinks so LIBVA_DRIVERS_PATH=$HOME/.local/lib/dri
# resolves Intel iHD and Mesa drivers cleanly on NixOS.
set -euo pipefail

DRI_DIR="$HOME/.local/lib/dri"
mkdir -p "$DRI_DIR"

if [ -d /run/opengl-driver/lib/dri ]; then
    for f in /run/opengl-driver/lib/dri/*.so; do
        [ -e "$f" ] && ln -sf "$f" "$DRI_DIR/$(basename "$f")"
    done
fi
echo "VA-API DRI symlinks updated in $DRI_DIR"
