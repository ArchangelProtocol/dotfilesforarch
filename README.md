# .dotfiles: Cyberpunk Hyprland rice

Hot pink, neon cyan, acid yellow and violet on near-black, for Hyprland on Arch Linux.

| Part | Config |
|---|---|
| Hyprland, lock screen, screenshots | `.config/hypr` |
| Waybar and volume popup | `.config/waybar` |
| Rofi launcher, power, clipboard, window and shortcut menus | `.config/rofi` |
| Kitty, zsh, bash, fastfetch | `.config/kitty`, `.zshrc`, `.bashrc`, `.config/fastfetch` |
| Notifications | `.config/dunst` |
| GTK, Qt, btop, cava, LazyVim | `.config/gtk-*`, `.config/qt6ct`, `.config/btop`, `.config/cava`, `.config/nvim` |
| Discord theme (for Vesktop) | `.config/vesktop/themes` |
| LibreWolf theme | `.config/librewolf-theme` |

Press **Super+F1** for the full shortcut list.

## Install

```bash
sudo pacman -S --needed hyprland xdg-desktop-portal-hyprland hyprlock hyprpicker rofi kitty dunst \
  pipewire pipewire-pulse wireplumber gtk-layer-shell python-gobject ttf-jetbrains-mono-nerd \
  papirus-icon-theme adw-gtk-theme qt6ct cliphist wl-clipboard grim slurp jq playerctl brightnessctl \
  pavucontrol thunar lxsession btop cava fastfetch neovim git \
  zsh zsh-autosuggestions zsh-syntax-highlighting zsh-history-substring-search fzf eza bat
yay -S waybar-cava-git awww fzf-tab-git

git clone https://github.com/ArchangelProtocol/dotfilesforarch.git ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

`install.sh` symlinks everything into place and moves existing files to `~/.dotfiles-backup/`.

- **Paths:** some configs contain `/home/elias/`. For another username, run
  `grep -rl /home/elias ~/.dotfiles --exclude-dir=.git | xargs sed -i "s|/home/elias|$HOME|g"`.
- **Monitors:** set for three displays in `.config/hypr/hyprland.lua`; the compact bar is tied to `HDMI-A-1` in `.config/waybar/config.jsonc`.
- **Wallpaper:** not included. The lock screen expects `~/Pictures/wallpapers/cyberpunk.jpg`; set the desktop with `awww img <file>`.
- **LibreWolf:** not linked by `install.sh`. Copy `chrome/` and `user.js` from `.config/librewolf-theme` into your profile folder (see `about:profiles`).
- **Vesktop:** an unofficial Discord client, which Discord's terms do not allow.

## Switching rices

```bash
rice-switch save <name>   # snapshot the active configs
rice-switch use <name>    # restore a snapshot (saves the current state first)
rice-switch list
```
