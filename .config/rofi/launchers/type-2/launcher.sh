#!/usr/bin/env bash
# App launcher (Super+D)
pkill -x rofi 2>/dev/null || rofi -show drun -theme "$HOME/.config/rofi/cyberpunk/launcher.rasi"
