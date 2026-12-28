#!/bin/bash
# Restart Waybar (Super+R)
# The compact bar goes on the rotated monitor. config.jsonc calls it HDMI-A-1, but port
# names can change, so fill in the port the rotated monitor is on right now.
config="$HOME/.config/waybar/config.jsonc"
# With no rotated monitor, "none" matches nothing and every monitor gets the full bar.
ports=$(hyprctl -j monitors | jq -r '[.[] | select(.transform % 2 == 1) | .name] | if . == [] then "none" else join(" ") end')
if [ -n "$ports" ]; then
    live="${XDG_RUNTIME_DIR:-/tmp}/waybar-config.jsonc"
    only=$(printf '"%s", ' $ports); not=$(printf '"!%s", ' $ports)
    sed "s/\"!HDMI-A-1\"/${not%, }/; s/\"HDMI-A-1\"/${only%, }/" "$config" > "$live" && config="$live"
fi

pkill -x waybar
while pgrep -x waybar >/dev/null; do sleep 0.05; done
setsid -f waybar -c "$config" >/dev/null 2>&1
