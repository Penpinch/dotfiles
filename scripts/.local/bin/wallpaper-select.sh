#!/bin/sh

WALLPAPER_DIR="$HOME/Descargas/Wallpapers/"
selected=$(find "$WALLPAPER_DIR" -type f | fuzzel --dmenu)
[ -n "$selected" ] && awww img "$selected" --transition-type random --transition-duration 1
