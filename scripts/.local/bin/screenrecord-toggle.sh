#!/usr/bin/env bash

VIDEO_DIR="$HOME/Vídeos/"
mkdir -p "$VIDEO_DIR"

AUDIO_SRC=$(pactl get-default-sink).monitor

swaync-client --close-panel >/dev/null 2>&1

if pgrep -x wf-recorder >/dev/null; then
    pkill -INT -x wf-recorder
    notify-send -a "Record" -i video-x-generic "Record stopped" "Saved in $VIDEO_DIR"
    exit 0
fi

MODE=$(printf "Full screen\nSelect area" | rofi -dmenu -p "Record")
[ -z "$MODE" ] && exit 0

FILENAME="$VIDEO_DIR/recording_$(date +%Y%m%d_%H%M%S).mp4"

if [ "$MODE" = "Select area" ]; then
    GEOM=$(slurp)
    [ -z "$GEOM" ] && exit 0
    setsid -f wf-recorder -g "$GEOM" --audio -f "$FILENAME" > /tmp/wf-recorder.log 2>&1 &
else
    setsid -f wf-recorder --audio -f "$FILENAME" > /tmp/wf-recorder.log 2>&1 &
fi

sleep 0.3
notify-send -a "Record" -i video-x-generic "Record started" "$(basename "$FILENAME")"
