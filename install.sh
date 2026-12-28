#!/usr/bin/env bash
# Set up this rice: packages, symlinks (existing files are backed up first), then
# questions about monitors, keyboard and look.
#
#   ./install.sh            everything
#   ./install.sh --no-ask   only the symlinks and colors
set -euo pipefail

DOTFILES="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

ASK=1
case "${1:-}" in
    "") [ -t 0 ] || ASK=0 ;;
    --no-ask) ASK=0 ;;
    *) sed -n '2,6s/^# \{0,1\}//p' "$0"; exit 1 ;;
esac

PACKAGES=(
    hyprland xdg-desktop-portal-hyprland hyprlock hyprpicker rofi kitty dunst
    pipewire pipewire-pulse wireplumber gtk-layer-shell python python-gobject ttf-jetbrains-mono-nerd
    papirus-icon-theme adw-gtk-theme qt6ct cliphist wl-clipboard grim slurp jq playerctl brightnessctl
    pavucontrol thunar lxsession btop cava fastfetch neovim git libnotify awww
    zsh zsh-autosuggestions zsh-syntax-highlighting zsh-history-substring-search fzf eza bat
)
AUR_PACKAGES=(waybar-cava-git fzf-tab-git)

# offer <what> <package...> -- <install command...>: ask, then install the missing ones
offer() {
    local what="$1" answer; shift
    local wanted=() missing
    while [ "$1" != -- ]; do wanted+=("$1"); shift; done
    shift
    mapfile -t missing < <(pacman -T "${wanted[@]}")
    [ "${#missing[@]}" -gt 0 ] || return 0
    printf 'Missing %s: %s\n' "$what" "${missing[*]}"
    read -rp "Install them now? (y/n) [y]: " answer
    case "${answer:-y}" in
        [Yy]*) "$@" "${missing[@]}" || echo "Some packages were not installed. Continuing with the configs." ;;
    esac
}

if [ "$ASK" = 1 ] && command -v pacman >/dev/null; then
    offer packages "${PACKAGES[@]}" -- sudo pacman -S --needed
    helper="$(command -v yay || command -v paru || true)"
    if [ -n "$helper" ]; then
        offer "AUR packages" "${AUR_PACKAGES[@]}" -- "$helper" -S --needed
    else
        echo "No yay or paru found. Install these from the AUR yourself: ${AUR_PACKAGES[*]}"
    fi
fi

link() {
    local src="$1" dst="$2"
    if [ -L "$dst" ]; then
        if [ "$(readlink -f "$dst")" = "$src" ]; then
            echo "already linked: $dst"
            return
        fi
        echo "replacing stale symlink: $dst"
        rm "$dst"
    elif [ -e "$dst" ]; then
        mkdir -p "$BACKUP/$(dirname "$dst")"
        echo "backing up $dst -> $BACKUP$dst"
        mv "$dst" "$BACKUP$dst"
    fi
    mkdir -p "$(dirname "$dst")"
    ln -s "$src" "$dst"
    echo "linked: $dst -> $src"
}

link "$DOTFILES/.config/waybar" "$HOME/.config/waybar"
link "$DOTFILES/.config/rofi"   "$HOME/.config/rofi"
link "$DOTFILES/.config/kitty"  "$HOME/.config/kitty"
link "$DOTFILES/.config/hypr"   "$HOME/.config/hypr"
for d in dunst fastfetch gtk-3.0 gtk-4.0 qt6ct nvim; do
    link "$DOTFILES/.config/$d" "$HOME/.config/$d"
done
link "$DOTFILES/.config/btop/btop.conf" "$HOME/.config/btop/btop.conf"
link "$DOTFILES/.config/rice" "$HOME/.config/rice"
link "$DOTFILES/.config/rice/rice" "$HOME/.local/bin/rice"
link "$DOTFILES/.config/rice/setup" "$HOME/.local/bin/rice-setup"
mkdir -p "$HOME/.config/zsh"
link "$DOTFILES/.zshrc"         "$HOME/.zshrc"
link "$DOTFILES/.bashrc"        "$HOME/.bashrc"
link "$DOTFILES/rice-switch"    "$HOME/.local/bin/rice-switch"

# qt6ct needs a full path here
if [ "$HOME" != /home/elias ]; then
    sed -i "s|/home/elias/|$HOME/|" "$DOTFILES/.config/qt6ct/qt6ct.conf"
fi

# Write the colors for the active rice (cyberpunk on a new install)
"$DOTFILES/.config/rice/rice" use "$(cat "$DOTFILES/.config/rice/current" 2>/dev/null || echo cyberpunk)"

if [ "$ASK" = 1 ]; then
    "$DOTFILES/.config/rice/setup" || echo "Setup was not finished. Run it again with: rice-setup"
fi

echo "Done. Reload Waybar with Super+R and open a new terminal."
