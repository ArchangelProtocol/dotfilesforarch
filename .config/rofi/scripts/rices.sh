#!/usr/bin/env bash
# Pick a rice (Super+T)
rice="$HOME/.config/rice/rice"
name=$("$rice" list | rofi -dmenu -i -no-custom -p RICE -theme "$HOME/.config/rofi/theme/menu.rasi" -theme-str 'listview { lines: 6; }') || exit 0
exec "$rice" use "${name:2}"
