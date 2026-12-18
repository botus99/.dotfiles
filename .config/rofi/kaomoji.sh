#!/bin/sh
# =========================================================================== #
# Name:        emoji.sh
# Author:      botus99
# Created:     2026-03-08
# Description: use rofi for selecting kaomojis
# =========================================================================== #

# kaomoji list downloaded from:
# https://github.com/fdw/rofimoji/

# show kaomoji list with rofi and get selection
CHOICE=$(rofi -dmenu -p "" -config "${HOME}/.config/rofi/emoji.rasi" -i -l 12 < "${HOME}/.local/share/kaomoji/kaomoji")

# exit if no choice
[ "$CHOICE" ] || exit

# remove any words after the kaomoji
CHOICE="${CHOICE%% *}"

# copy selected kaomoji to clipboard
echo -n "$CHOICE" | xclip -i

# Paste the kaomoji using xdotool (middle mouse click)
xdotool click 2

exit 0
