#!/usr/bin/env bash
# screenshot.sh area|screen
dir="$HOME/Pictures/Screenshots"; mkdir -p "$dir"
file="$dir/$(date +%Y-%m-%d_%H-%M-%S).png"
if [ "$1" = area ]; then
    geo=$(slurp -b 0b071499 -c 00e5ffff -s ff005522 -w 2) || exit 0
    grim -g "$geo" "$file"
else
    grim -o "$(hyprctl monitors -j | jq -r '.[] | select(.focused) | .name')" "$file"
fi || { notify-send -u critical "Screenshot failed"; exit 1; }
wl-copy --type image/png < "$file"
notify-send -i "$file" "Screenshot captured" "$(basename "$file")"
