#!/bin/sh
# buscar atajos de teclado en niri/config.kdl

grep -E "^\s*(Mod|Super|Alt|Shift|Ctrl|Print|XF86)"\
 $HOME/.config/niri/config.kdl |\
 rofi -dmenu -theme ~/.config/rofi/themes/launcher.rasi -p "Buscar :> " -matching regex -no-sort
