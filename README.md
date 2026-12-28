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
sudo pacman -S --needed git
git clone https://github.com/ArchangelProtocol/dotfilesforarch.git ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

`install.sh` offers to install missing packages (AUR ones need `yay` or `paru`), symlinks everything into place, moves
existing files to `~/.dotfiles-backup/`, and then asks about your monitors, keyboard and rice.
`./install.sh --no-ask` only does the symlinks and colors.

## Fit it to your computer

```bash
rice-setup             # everything
rice-setup monitors    # resolution, refresh rate, rotation, scale, order, one screen only, mirroring
rice-setup input       # keyboard layout, touchpad scrolling, mouse speed
rice-setup look        # pick a rice
```

- **Monitors:** run it inside Hyprland, so it can read your screens. A new layout goes back by itself after 15 seconds
  unless you confirm it. On a first install from a TTY, let Hyprland place the screens, then run `rice-setup monitors` after login.
- **Where it is saved:** `local_monitors.lua` and `local_input.lua` in `.config/hypr/modules/`, both ignored by git. Delete one
  to return to the repo's settings (three displays, Norwegian keyboard). The compact bar goes on rotated monitors.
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
