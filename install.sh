#!/usr/bin/env bash
# Symlink this rice into $HOME. Existing targets are backed up first.
set -euo pipefail

DOTFILES="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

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
mkdir -p "$HOME/.config/zsh"
link "$DOTFILES/.zshrc"         "$HOME/.zshrc"
link "$DOTFILES/.bashrc"        "$HOME/.bashrc"
link "$DOTFILES/rice-switch"    "$HOME/.local/bin/rice-switch"

# Write the colors for the active rice (cyberpunk on a new install)
"$DOTFILES/.config/rice/rice" use "$(cat "$DOTFILES/.config/rice/current" 2>/dev/null || echo cyberpunk)"

echo "Done. Reload Waybar with Super+R and open a new terminal."
