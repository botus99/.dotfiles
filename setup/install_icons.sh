#!/usr/bin/env bash
# =========================================================================== #
# Name:        install_icons.sh
# Author:      botus99
# Created:     2026-04-10
# Description: installs papirus and my fork of gruvbox-papirus-folders
# =========================================================================== #

source "$(dirname "$0")/common.sh"

log "Installing icons"

# install papirus icons
wget -qO- https://git.io/papirus-icon-theme-install | env DESTDIR="$HOME/.local/share/icons" sh

# gruvbox red folders
cd "$GIT_DIR" || exit
git_sync \
    "https://github.com/botus99/gruvbox-papirus-folders" \
    "'$GIT_DIR/'gruvbox-papirus-folders"
cd gruvbox-papirus-folders || exit
cp -r src/* "$HOME/.local/share/icons/Papirus/"
./papirus-folders -C gruvbox-original-red --theme Papirus

log "Icons installed"
