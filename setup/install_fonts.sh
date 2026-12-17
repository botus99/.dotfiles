#!/usr/bin/env bash
# =========================================================================== #
# Name:        install_fonts.sh
# Author:      botus99
# Created:     2026-04-10
# Description: just a nerd font installer
#              set the fonts you want in the array below
# =========================================================================== #

source "$(dirname "$0")/common.sh"

log "Installing Nerd Fonts"

cd "$NF_DIR" || exit

FONTS=(
    CascadiaCode
    CodeNewRoman
    DaddyTimeMono
    DejaVuSansMono
    FantasqueSansMono
    Iosevka
    JetBrainsMono
    Monofur
    Mononoki
    NerdFontsSymbolsOnly
    OpenDyslexic
    RobotoMono
)

install_font() {
    local FONT="$1"
    local URL="https://github.com/ryanoasis/nerd-fonts/releases/latest/download/${FONT}.tar.xz"

    wget -q "$URL"
    tar xf "${FONT}.tar.xz"
    rm -f "${FONT}.tar.xz"
}

progress_parallel 4 install_font "${FONTS[@]}"

# link user NerdFonts directory to system fonts directory
# leaving commented out for now...
#cd "$HOME"
#sudo ln -sf "$HOME/.local/share/fonts/NerdFonts/" "/usr/share/fonts/"

# update font cache
log "Updating font cache"

fc-cache -fv >/dev/null

log "Nerd Fonts installed"
