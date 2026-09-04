#!/bin/sh
# buscar atajos de teclado en niri/config.kdl

grep -E "^\s*(Mod|Super|Alt|Shift|Ctrl|Print|XF86)"\
 $HOME/.config/niri/config.kdl |\
 rofi -dmenu -p "Buscar :> " -matching regex -no-sort -l 20 -width 40 # for version >= 1.11.0-1
