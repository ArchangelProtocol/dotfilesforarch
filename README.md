# .dotfiles — Hyprland Rice

A minimal floating-pill **Waybar** rice in **Gruvbox Material**, paired with a matching rounded **Rofi** launcher, a **Cyberpunk**-themed **Kitty** terminal, and the **Hyprland** config that ties it together.

## Look

- **Waybar**: 48px floating pill at the top of each monitor, 1000px wide, uniform 12px corners, 8px symmetric inset around inner bubbles. Gruvbox Material accents: aqua volume + cava wave, blue network + active workspace, orange CPU, purple memory, yellow clock minutes, cream hours, red muted/disconnected.
- **Volume control**: click the audio pill for a Gruvbox slider popup (`wpctl` + Python GTK3 layer-shell); right-click mutes, scroll adjusts ±5%.
- **Audio wave**: calm 6-bar `cava` visualizer (`autosens: 0`, `sensitivity: 45`, Monstercat smoothing).
- **Rofi**: Gruvbox Material launcher with 12px corners, positioned lower on screen (`Super + D`).
- **Kitty**: Cyberpunk theme (`#120B10` plum background, neon cyan typed commands, cyberpunk red `#FF0055` Bash prompt, hot pink cursor, no close-confirmation warning).
- **Font**: `JetBrainsMono Nerd Font Propo` throughout.

## Contents

```
.config/waybar/   config.jsonc, style.css, colors/, scripts/ (launch.sh, volume-popup.py)
.config/rofi/     launchers/type-2/ (launcher.sh, style-7.rasi, shared/, colors/)
.config/kitty/    kitty.conf, cyberpunk.conf
.config/hypr/     hyprland.lua, modules/*.lua
.bashrc           cyberpunk red prompt + bold cyan typed input
install.sh        symlink installer (backs up existing files)
```

## Dependencies

- Hyprland, Waybar (with `cava` module), Rofi, Kitty, PipeWire (`wpctl`, `paplay`)
- Python 3 with `PyGObject` (`gi`) and `gtk-layer-shell` 0.1 bindings
- `JetBrainsMono Nerd Font Propo`

## Install

```bash
git clone <your-repo-url> ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

`install.sh` symlinks each config into `~/.config` and backs up any existing non-symlink file/directory to `~/.dotfiles-backup/` before replacing it. Reload Waybar with `Super + R` (or `~/.config/waybar/scripts/launch.sh`) and open a new terminal for the Bash prompt.

## Customization

- Palette: `.config/waybar/colors/gruvbox-material.css` and `.config/rofi/launchers/type-2/colors/gruvbox-material.rasi`
- Kitty colors: `.config/kitty/cyberpunk.conf`; other Kitty options are commented out in `.config/kitty/kitty.conf`
- Rofi vertical position: `margin` in `.config/rofi/launchers/type-2/style-7.rasi`
- Waybar size: `height` in `.config/waybar/config.jsonc`
