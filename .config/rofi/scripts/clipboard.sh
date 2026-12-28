#!/usr/bin/env bash
command -v cliphist >/dev/null || { notify-send "Clipboard history" "cliphist is not installed"; exit 1; }
sel=$(cliphist list | rofi -dmenu -i -p CLIPBOARD -display-columns 2 -theme "$HOME/.config/rofi/cyberpunk/menu.rasi") || exit 0
[ -n "$sel" ] && printf '%s' "$sel" | cliphist decode | wl-copy
