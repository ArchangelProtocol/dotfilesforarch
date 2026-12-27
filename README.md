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

## Fresh Arch Linux install

1. Install Arch with Hyprland (base + `linux` + firmware + your GPU drivers/DRM), then boot into Hyprland.
2. Install the packages this rice uses:

```bash
sudo pacman -S hyprland xdg-desktop-portal-hyprland \
  rofi kitty pipewire pipewire-pulse wireplumber \
  gtk-layer-shell python-gobject ttf-jetbrains-mono-nerd \
  bash git playerctl brightnessctl thunar grim ffmpeg
```

3. Install `waybar-cava-git` from the AUR (this is the Waybar build with the `cava` audio-wave module; `libcava` is pulled in as a dependency):

```bash
yay -S waybar-cava-git
```

4. Start the audio services:

```bash
systemctl --user enable --now pipewire pipewire-pulse wireplumber
```

5. Clone and symlink the dotfiles:

```bash
git clone https://github.com/ArchangelProtocol/dotfilesforarch.git ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

6. Launch Waybar with `Super + R` (or `~/.config/waybar/scripts/launch.sh`), and `Super + D` for Rofi. Open a new Kitty window for the cyberpunk Bash prompt.

> **Note:** `binds.lua`, `config.jsonc`, and `volume-popup.py` contain absolute `/home/<user>/...` paths. If your fresh install uses a different username, replace them with your home directory (e.g. `sed -i "s|/home/[^/]*|$HOME|g" ~/.dotfiles/.config/hypr/modules/binds.lua ~/.dotfiles/.config/waybar/config.jsonc`), then run `./install.sh` again.
>
> Waybar is not auto-started by `autostart.lua`; to start it on Hyprland launch, uncomment `hl.exec_cmd("waybar")` in `~/.config/hypr/modules/autostart.lua`.

## Install (on an existing machine)

```bash
git clone https://github.com/ArchangelProtocol/dotfilesforarch.git ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

`install.sh` symlinks each config into `~/.config` and backs up any existing non-symlink file/directory to `~/.dotfiles-backup/` before replacing it. Reload Waybar with `Super + R` (or `~/.config/waybar/scripts/launch.sh`) and open a new terminal for the Bash prompt.

## Switching to another rice (and back without hiccups)

`rice-switch` snapshots your active configs (including symlinks) and your login shell, then restores them on demand. Every `use` automatically snapshots the current state first, so you can never lose configs by switching.

```bash
# 1. Save this rice before trying another one
rice-switch save gruvbox

# 2. Run the other rice's installer (follow its README)
#    e.g. gh0stzk/dotfiles: https://github.com/gh0stzk/dotfiles#-installation

# 3. Save the other rice once installed
rice-switch save gh0stzk

# 4. Switch back and forth any time
rice-switch use gruvbox     # back to this rice
rice-switch use gh0stzk     # back to gh0stzk

rice-switch list            # show saved profiles
rice-switch status          # show current shell + linked paths
rice-switch link            # hard-reset this rice from ~/.dotfiles/install.sh
```

Notes:
- `gh0stzk/dotfiles` is a **BSPWM/X11** environment and its `RiceInstaller` changes your login shell to `zsh`. `rice-switch use gruvbox` restores both the configs and `bash` as your login shell (`chsh -s /usr/bin/bash` if it prompts for a password).
- Switching window managers requires logging out and picking the right WM in your display manager. Within Hyprland, `rice-switch use gruvbox` reloads Waybar automatically.
- Snapshots are stored in `~/.rice-profiles/<name>/`; the installer's own backup is in `~/.RiceBackup/<timestamp>/`, and `install.sh` backups are in `~/.dotfiles-backup/<timestamp>/`.

## Customization

- Palette: `.config/waybar/colors/gruvbox-material.css` and `.config/rofi/launchers/type-2/colors/gruvbox-material.rasi`
- Kitty colors: `.config/kitty/cyberpunk.conf`; other Kitty options are commented out in `.config/kitty/kitty.conf`
- Rofi vertical position: `margin` in `.config/rofi/launchers/type-2/style-7.rasi`
- Waybar size: `height` in `.config/waybar/config.jsonc`
