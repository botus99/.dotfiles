#!/usr/bin/env bash
# =========================================================================== #
# Name:        install_gtk_themes.sh
# Author:      botus99
# Created:     2026-04-10
# Description: still needs work
#              just a quick and dirty download/install for gtk themes
# =========================================================================== #

source "$(dirname "$0")/common.sh"

log "Installing GTK theme"

# install colloid-red-dark-compact-gruvbox
cd "$GIT_DIR" || exit
git_sync \
    "https://github.com/vinceliuice/Colloid-gtk-theme.git" \
    "$GIT_DIR/Colloid-gtk-theme"
cd Colloid-gtk-theme || exit

sudo ./install.sh --theme red --libadwaita system --size compact --tweaks gruvbox
./install.sh --theme red --libadwaita system --size compact --tweaks gruvbox

# setup gtk-4.0 links
# leaving for potential future experiments
# installing both light and dark versions fixed the issues that these links attempted to fix
#ln -sf "$HOME/.local/share/themes/Colloid-Red-Dark-Compact-Gruvbox/gtk-4.0/assets/" "$HOME/.config/gtk-4.0/assets"
#ln -sf "$HOME/.local/share/themes/Colloid-Red-Dark-Compact-Gruvbox/gtk-4.0/gtk.css" "$HOME/.config/gtk-4.0/gtk.css"
#ln -sf "$HOME/.local/share/themes/Colloid-Red-Dark-Compact-Gruvbox/gtk-4.0/gtk-dark.css" "$HOME/.config/gtk-4.0/gtk-dark.css"
#ln -sf "$HOME/.local/share/themes/Colloid-Red-Dark-Compact-Gruvbox/gtk-4.0/thumbnail.png" "$HOME/.config/gtk-4.0/thumbnail.png"

log "Colloid-gtk-theme installed"

# Matcha-dark-aliz
#cd "$GIT_DIR"
#git_sync \
#    "https://github.com/vinceliuice/Matcha-gtk-theme.git" \
#    "$GIT_DIR/Matcha-gtk-theme"
#cd Matcha-gtk-theme
#sudo ./install.sh --color dark --theme aliz --libadwaita
#./install.sh --color dark --theme aliz --libadwaita
#
#log "Matcha-gtk-theme installed"

# flatpak theming
command -v flatpak >/dev/null && {
    sudo flatpak override --filesystem=xdg-config/gtk-3.0
    sudo flatpak override --filesystem=xdg-config/gtk-4.0
}

log "GTK themes installed"
