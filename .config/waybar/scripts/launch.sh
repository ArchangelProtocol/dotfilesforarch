#!/bin/bash
# Restart Waybar (Super+R)
# The compact bar goes on the rotated monitor. config.jsonc calls it HDMI-A-1, but port
# names can change, so fill in the port the rotated monitor is on right now.
config="$HOME/.config/waybar/config.jsonc"
port=$(hyprctl -j monitors | jq -r 'first(.[] | select(.transform % 2 == 1) | .name) // empty')
if [ -n "$port" ]; then
    live="${XDG_RUNTIME_DIR:-/tmp}/waybar-config.jsonc"
    sed "s/HDMI-A-1/$port/" "$config" > "$live" && config="$live"
fi

pkill -x waybar
while pgrep -x waybar >/dev/null; do sleep 0.05; done
setsid -f waybar -c "$config" >/dev/null 2>&1
