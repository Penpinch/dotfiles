#!/bin/sh
WALLPAPER_DIR="$HOME/Descargas/Wallpapers/"
selected=$(find "$WALLPAPER_DIR" -type f -printf '%f\n' | fuzzel --dmenu 2>/dev/null)
[ -z "$selected" ] && exit

selected="$WALLPAPER_DIR$selected"

pkill mpvpaper 2>/dev/null

case "$selected" in
    *.mp4|*.mkv|*.webm|*.mov)
        mpvpaper '*' "$selected" -o "loop no-audio hwdec=vaapi panscan=1.0" /dev/null 2>&1 &
        ;;
    *)
        awww img "$selected" --transition-type random --transition-duration 1 > /dev/null 2>&1
        ;;
esac
