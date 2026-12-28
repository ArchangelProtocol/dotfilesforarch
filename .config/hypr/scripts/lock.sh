#!/usr/bin/env bash
command -v hyprlock >/dev/null || { notify-send -u critical "Screen NOT locked" "hyprlock is not installed"; exit 1; }
pgrep -x hyprlock >/dev/null || exec hyprlock
