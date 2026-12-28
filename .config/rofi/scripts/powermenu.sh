#!/usr/bin/env bash
theme="$HOME/.config/rofi/cyberpunk/menu.rasi"
menu() { rofi -dmenu -i -no-custom -p "$1" -theme "$theme" -theme-str "listview { lines: $2; }"; }
confirm() { [ "$(printf 'No\nYes' | menu "$1?" 2)" = Yes ]; }
choice=$(printf '%s\n' "  Lock" "  Suspend" "  Log out" "  Restart" "  Shut down" | menu "POWER" 5)
case "$choice" in
    *Lock)        "$HOME/.config/hypr/scripts/lock.sh" ;;
    *Suspend)     systemctl suspend ;;
    *"Log out")   confirm "Log out" && hyprctl dispatch 'hl.dsp.exit()' ;;
    *Restart)     confirm "Restart" && systemctl reboot ;;
    *"Shut down") confirm "Shut down" && systemctl poweroff ;;
esac
