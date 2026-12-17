#!/usr/bin/env bash
# =========================================================================== #
# Name:        run_all.sh
# Author:      botus99
# Created:     2026-04-10
# Description: runs all the install scripts within the directory... duh
#              ok, not all. just the ones that I "recommend for everyone"
# =========================================================================== #

set -e

DIR="$(dirname "$0")"

"$DIR/install_applications.sh"
"$DIR/install_dotfiles.sh"
"$DIR/install_fonts.sh"
"$DIR/install_gtk_theme.sh"
"$DIR/install_icons.sh"
"$DIR/install_gtk_apps.sh"
"$DIR/install_wallpapers.sh"

echo "Done."
echo "Open nwg-look to apply your theme."
echo "Run stylepak afterwards to apply gtk theme to flatpak apps."
