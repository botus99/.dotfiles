#!/usr/bin/env bash
# =========================================================================== #
# Name:        install_dotfiles.sh
# Author:      botus99
# Created:     2026-04-10
# Description: Creates a ~/.dotfiles directory and symlinks configs from there
# =========================================================================== #

source "$(dirname "$0")/common.sh"

shopt -s nullglob

DF_DIR="$HOME/.dotfiles"
DF_CONFS="$DF_DIR/.config"

log "Downloading dotfiles"
git_sync "https://github.com/botus99/.dotfiles.git" "$DF_DIR" || { echo "dotfiles sync failed. check repo URL/network"; exit 1; }

backup_if_exists() {
    local target="$1"

    if [ -e "$target" ] && [ ! -L "$target" ]; then
        local backup="${target}.bak"
        local i=1

        # create numbered backups
        while [ -e "$backup" ]; do
            backup="${target}.bak.$i"
            ((i++))
        done

        mv "$target" "$backup"
    fi
}

link_config_dirs() {
    # make config directories
    local src_dir="$1"
    local name
    name="$(basename "$src_dir")"
    local dest_dir="$HOME/.config/$name"
    mkdir -p "$dest_dir"

    # backup existing configs & create dotfile links
    for item in "$src_dir"/*; do
        local target="$dest_dir/$(basename "$item")"
        backup_if_exists "$target"
        log "Linking $name"
        ln -sf "$item" "$target"
    done
}

log "Installing dotfiles"

for dir in "$DF_CONFS"/*; do
    [ -d "$dir" ] || continue
    link_config_dirs "$dir"
done

log "Done!"
echo "🎉 Dotfiles installed"
