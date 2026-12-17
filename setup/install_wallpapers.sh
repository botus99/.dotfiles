#!/usr/bin/env bash
# =========================================================================== #
# Name:        install_wallpapaers.sh
# Author:      botus99
# Created:     2026-04-10
# Description: installs my collection of wallpapers from github
#              hope you have something to kill the time with while it downloads
# =========================================================================== #

source "$(dirname "$0")/common.sh"

log "Syncing wallpapers"

git_sync \
    "https://github.com/botus99/.wallpapers.git" \
    "$HOME/.wallpapers"

log "Wallpapers ready"
