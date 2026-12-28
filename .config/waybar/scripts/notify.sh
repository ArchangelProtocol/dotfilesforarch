#!/usr/bin/env bash
# Do-not-disturb status and toggle for dunst
if [ "$1" = toggle ]; then dunstctl set-paused toggle; pkill -RTMIN+8 -x waybar; exit; fi
if [ "$(dunstctl is-paused 2>/dev/null)" = true ]; then
    echo '{"text":"","class":"off","tooltip":"Notifications off (click to turn on)"}'
else
    echo '{"text":"","class":"on","tooltip":"Notifications on (click to silence)"}'
fi
