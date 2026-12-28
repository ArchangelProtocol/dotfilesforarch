# .dotfiles: Hyprland rices

Cyberpunk by default (hot pink, neon cyan, acid yellow and violet on near-black), with Gruvbox, Catppuccin and Nord one shortcut away. For Hyprland on Arch Linux.

| Part | Config |
|---|---|
| Rice switcher, palettes and templates | `.config/rice` |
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
- **Monitors:** set for three displays in `.config/hypr/hyprland.lua`. To match them by serial instead of port name, create `.config/hypr/modules/local.lua` (ignored by git) that returns `{ LEFT = "desc:...", MIDDLE = "desc:...", RIGHT = "desc:..." }`, using the descriptions from `hyprctl monitors`. The compact bar goes on whichever monitor is rotated.
- **Wallpaper:** the Cyberpunk one is not included; put yours at `~/Pictures/riceHypr/cyberpunk.jpg`.
- **LibreWolf:** not linked by `install.sh`. Copy `chrome/` and `user.js` from `.config/librewolf-theme` into your profile folder (see `about:profiles`).
- **Vesktop:** an unofficial Discord client, which Discord's terms do not allow.

## Rices

Press **Super+T** to pick a look, or use the terminal. Shortcuts, monitors and layout stay the same.

```bash
rice list          # cyberpunk, gruvbox, catppuccin, nord
rice use nord      # switch
rice new mine      # copy the active rice, then edit ~/.config/rice/rices/mine.json
rice reload        # apply your edits
```

Each rice is one file in `.config/rice/rices/` with its colors, corners, gaps and wallpaper. `rice` fills them into
`.config/rice/templates/` and overwrites the generated files, so edit the template (not, say, `waybar/style.css`) for style changes.

Each rice also has its own zsh prompt and extras (`.config/rice/zsh/<name>.zsh`) and terminal greeting
(`.config/rice/greeting/<name>.jsonc`). Shared zsh settings stay in `.zshrc`. LibreWolf tabs and start page
per rice are in `.config/rice/librewolf/`. Rices also show up in the app launcher.

Press **Super+Shift+W** to pick a wallpaper for the active rice. It lists only the pictures in
`~/Pictures/riceHypr/<name>/`, and each rice remembers its own choice (also used on the lock screen).

`rice-switch save <name>` and `rice-switch use <name>` are separate: they snapshot and restore whole config folders, shortcuts included.
