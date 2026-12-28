#!/usr/bin/env bash
# Shortcut cheat sheet (Super+F1)
rofi -dmenu -i -p KEYBINDS -theme "$HOME/.config/rofi/theme/menu.rasi" \
    -theme-str 'window { width: 760px; } listview { lines: 17; }' >/dev/null <<'EOF'
Super + Return            Terminal
Super + Space (or D)      App launcher
Super + E                 Files
Super + B                 LibreWolf
Super + W                 Close window
Super + F                 Fullscreen
Super + V                 Float / tile window
Super + P                 Pseudo-tile
Super + J                 Flip split direction
Super + Arrows            Move focus
Super + Ctrl + Arrows     Move window
Super + Alt + Arrows      Resize window
Super + Mouse drag        Move (left) / resize (right)
Super + 1-0               Go to workspace
Super + Ctrl + 1-0        Send window to workspace
Super + Scroll            Next / previous workspace
Super + S                 Scratchpad
Super + Shift + S         Send window to scratchpad
Super + Tab               Window switcher
Super + C                 Clipboard history
Super + Shift + C         Color picker
Super + T                 Switch rice
Super + Shift + W         Wallpaper for this rice
Super + N                 Show last notification
Super + Shift + N         Dismiss notifications
Super + Escape            System monitor
Super + Backspace         Power menu
Super + L                 Lock screen
Super + M                 Log out
Super + R                 Restart bar
Super + A                 Screenshot area
Super + Shift + A         Screenshot monitor
Super + F1                This list
EOF
