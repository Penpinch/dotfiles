#!/bin/sh
WALLPAPER_DIR="$HOME/Wallpapers/"
current_dir="$WALLPAPER_DIR"

while true; do
    # Listar carpetas (con / al final) y archivos del nivel actual
    entries=$(find "$current_dir" -mindepth 1 -maxdepth 1 \
        \( -type d -printf '%f/\n' -o -type f -printf '%f\n' \) | sort)

    # Si no estamos en la raíz, agregar opción para volver atrás
    if [ "$current_dir" != "$WALLPAPER_DIR" ]; then
        entries=$(printf '..\n%s' "$entries")
    fi

    selected=$(printf '%s\n' "$entries" | rofi -dmenu 2>/dev/null)
    [ -z "$selected" ] && exit

    if [ "$selected" = ".." ]; then
        current_dir=$(dirname "$current_dir")
        continue
    fi

    full_path="$current_dir/$selected"

    if [ -d "$full_path" ]; then
        current_dir="${full_path%/}"
        continue
    fi

    break
done

pkill mpvpaper 2>/dev/null
case "$full_path" in
    *.mp4|*.mkv|*.webm|*.mov)
        mpvpaper '*' "$full_path" -o "loop no-audio hwdec=vaapi panscan=1.0" /dev/null 2>&1 &
        ;;
    *)
        awww img "$full_path" --transition-type random --transition-duration 1 > /dev/null 2>&1
        ;;
esac
