#!/usr/bin/env bash
# =========================================================================== #
# Name:        install_gtk_apps.sh
# Author:      botus99
# Created:     2026-04-10
# Description: nwg-look and stylepak are not in the debian repos
#              I use this script to install/update them
# =========================================================================== #

source "$(dirname "$0")/common.sh"

log "Installing theming apps"

# nwg-look
#
# manually building/installing is no longer required on debian
# installing nwg-look with apt is preferable in most situations
# leaving here for posterity
#
#require make
#cd "$GIT_DIR" || exit
#git_sync \
#    "https://github.com/nwg-piotr/nwg-look.git" \
#    "$GIT_DIR/nwg-look"
#cd nwg-look || exit
#make build
#sudo make install

# stylpak
cd "$GIT_DIR" || exit
git_sync \
    "https://github.com/refi64/stylepak.git" \
    "$GIT_DIR/stylepak"
cd stylepak || exit
./stylepak install-user

log "Apps installed"
