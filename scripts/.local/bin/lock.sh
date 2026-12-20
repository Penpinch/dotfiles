#!/bin/bash

img=$(mktemp /tmp/lock-XXXXXX.png)
trap 'rm -f "$img"' EXIT

grim "$img" && magick "$img" -blur 0x8 "$img"
swaylock -i "$img"
