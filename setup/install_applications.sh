#!/usr/bin/env bash
# =========================================================================== #
# Name:        install_applications.sh
# Author:      botus99
# Created:     2026-04-10
# Description: This script is a constant work-in-progress for Debian Testing.
#              
#              I WILL add or remove apps from here, change things around,
#              or just rewrite things for no good reason. Enjoy!
#              
#              Substitute your own preferred options wherever you want them.
# =========================================================================== #

source "$(dirname "$0")/common.sh"
set -euo pipefail

# =========================================================================== #
#                               OS DECTECTION                                 #
# =========================================================================== #

# I have not tested this script in anything but Debian Testing
# Probably could work with tweaking for other Debian-based distros

source /etc/os-release

case "$ID" in
    debian|ubuntu)
        ;;
    *)
        echo "Unsupported distro: $ID"
        exit 1
        ;;
esac

# =========================================================================== #
#                              SET YOUR VARIABLES                             #
# =========================================================================== #

# if I were starting a fresh system now, I would probably use...
# ~/.local/src instead of ~/.git-stuff
# ~/.local/bin instead of ~/.my-scripts

GIT_STUFF="$HOME/.git-stuff"
SCRIPTS_DIR="$HOME/.my-scripts"

# =========================================================================== #
#                            MAKE YOUR DIRECTORIES                            #
# =========================================================================== #

cd "$HOME" || exit
xdg-user-dirs-update
mkdir -p "$GIT_STUFF" "$SCRIPTS_DIR"

# =========================================================================== #
#                                 DEB INSTALLS                                #
# =========================================================================== #

# apt helper for later in the script
apt_install() {
    sudo apt-get install -y "$@"
}

# just getting started here...
sudo apt-get update

INSTALL_DEPS() {
    log "🛠️ Installing Dependencies 🛠️"
    sudo apt-get install -y \
        apt-transport-https \
        aria2 \
        bash-completion \
        ca-certificates \
        curl \
        debian-archive-keyring \
        eza \
        flatpak \
        git \
        gpg \
        librsvg2-bin \
        lolcat \
        micro \
        nala \
        nano \
        fastfetch \
        figlet \
        fonts-font-awesome \
        fonts-inter \
        fonts-material-design-icons-iconfont \
        fonts-noto-color-emoji \
        fonts-recommended \
        fonts-weather-icons \
        zoxide
}

INSTALL_DEPS

# nala
nala --install-completion bash

declare -A DEB_GROUPS

DEB_GROUPS[cinnamon]="cinnamon-desktop-environment"

DEB_GROUPS[devel]="
    build-essential cargo dos2unix gawk golang npm pastel pipx
    python3 python3-feedparser python3-genshi python3-geopy
    python3-i3ipc python3-pkgconfig python3-pip python-is-python3
"

DEB_GROUPS[desktop]="
    dialog flameshot galternatives jgmenu libimlib2-dev lxappearance
    nfoview pcmanfm plymouth plymouth-themes polybar rofi
    wayland-protocols wayland-utils xdg-desktop-portal
    xdg-desktop-portal-gtk xdg-desktop-portal-wlr
    xdg-desktop-portal-xapp xdg-terminal-exec xdg-utils
    xdotool xwayland
"

DEB_GROUPS[files]="
    exfat-fuse ntfs-3g p7zip-full unzip zip
"

DEB_GROUPS[media]="
    ffmpeg gstreamer1.0-alsa gtk2-engines-murrine gtk2-engines-pixbuf
    jpegoptim jpegqs libasound2-dev libcairo2-dev libglib2.0-dev
    libgtk-3-dev libsndfile1-dev libspa-0.2-jack libssl-dev
    libxcb-xkb-dev mediainfo mediainfo-gui mencoder mpc mpd
    mpDris2 mpv ncmpcpp paprefs pavucontrol pavumeter
    pipewire-alsa pipewire-audio pipewire-audio-client-libraries
    playerctl pulseaudio pulsemixer qt5-image-formats-plugins
    qt5-qmltooling-plugins shotwell webp wire-jack
"

DEB_GROUPS[terminal]="
    alacritty batcat bmon btop calcurse cava cbonsai cht.sh cmatrix
    ddgr duf faker fzf glow jq kitty less netselect-apt pwgen
    qrencode ripgrep speedtest-cli timg tldr vhs xxhash yt-dlp
"

DEB_GROUPS[system]="
    appstream-util exiv2 inotify-tools libpam0g-dev
    libxcb-xkb-dev ostree vrms xdg-user-dirs
"

# generic group installer
install_group() {
    local group="$1"

    if [[ -z "${DEB_GROUPS[$group]:-}" ]]; then
        echo "Invalid group: $group"
        return 1
    fi

    log "Installing $group packages"
    # shellcheck disable=SC2086
    apt_install ${DEB_GROUPS[$group]}
}

# generic prompt for app groups
prompt_install() {
    local label="$1"
    local group="$2"
    local post_hook="${3:-}"

    read -rp "Install $label? [y/n]: " choice
    if [[ "${choice,,}" == "y" ]]; then
        install_group "$group"
        [[ -n "$post_hook" ]] && "$post_hook"
    fi
}

post_media() {
    # tell all apps that use JACK to now use the Pipewire JACK
    # credit to sikorak666 for the lines below
    sudo cp /usr/share/doc/pipewire/examples/ld.so.conf.d/pipewire-jack-*.conf /etc/ld.so.conf.d/
    sudo ldconfig
    sudo usermod -a -G pipewire "$USER"
}

post_terminal() {
    git_sync "https://gitlab.com/dwt1/shell-color-scripts.git" "$GIT_STUFF/shell-color-scripts"

    (
        cd "$GIT_STUFF/shell-color-scripts"
        sudo make install
    )

    git_sync "https://github.com/alacritty/alacritty-theme.git" "$HOME/.config/alacritty/themes"
}


log "Package selection"

prompt_install "developer applications (python, rust, go, etc...)" devel
prompt_install "desktop applications (plymouth, polybar, rofi, etc...)" desktop
prompt_install "file utilities (exfat, ntfs, zip tools)" files
prompt_install "media applications (ffmpeg, mpd, mpv, mediainfo, etc...)" media post_media
prompt_install "terminal applications (btop, speedtest-cli, yt-dlp, etc...)" terminal post_terminal
prompt_install "system utilities (inotify-tools, ostree, xdg-user-dirs, etc...)" system

# =========================================================================== #
#                               FLATPAK INSTALLS                              #
# =========================================================================== #

ADD_FLATHUB_REMOTE() {
    flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
}

INSTALL_UTILITIES() {
    flatpak install -y net.nokyan.Resources com.github.tchx84.Flatseal com.usebottles.bottles com.vscodium.codium com.makemkv.MakeMKV io.github.giantpinkrobots.flatsweep org.upscayl.Upscayl xyz.tytanium.DoorKnocker it.mijorus.gearlever
}

INSTALL_BROWSERS() {
    flatpak install -y io.github.zen_browser.zen io.gitlab.librewolf-community io.github.ungoogled_software.ungoogled_chromium
}

INSTALL_GAMING() {
    flatpak install -y com.valvesoftware.Steam com.valvesoftware.Steam.Utility.steamtinkerlaunch com.vysp3r.ProtonPlus org.libretro.RetroArch
}

INSTALL_FLATPAKS() {
    ADD_FLATHUB_REMOTE

    read -p "Install flatpak utilities? (Flatseal, Bottles, Resources, Doorknocker...) [y/n]: " UTILITY_CHOICE
    if [[ $UTILITY_CHOICE == 'y' ]]; then
        INSTALL_UTILITIES
    fi

    read -p "Install flatpak browsers? (Zen, Librewolf, Ungoogled Chromium) [y/n]: " BROWSER_CHOICE
    if [[ $BROWSER_CHOICE == 'y' ]]; then
        INSTALL_BROWSERS
    fi

    read -p "Install flatpak gaming apps? (ProtonPlus, RetroArch, Steam) [y/n]: " GAMING_CHOICE
    if [[ $GAMING_CHOICE == 'y' ]]; then
        INSTALL_GAMING
    fi
}

INSTALL_FLATPAKS

# =========================================================================== #
#                             INSTALL PYTHON APPS                             #
# =========================================================================== #

INSTALL_PYTHON_APPS() {
    log "🐍 Installing Python Apps 🐍"

    local PIPX_APPS=(
        "drmeter"
        "fart"
        "ffmpeg-normalize"
        "fuck-data-brokers"
        "future"
        "jellyfin-tools"
        "maigret"
        "manim"
        "markdown"
        "pdfplumber"
        "protontricks"
        "pwnedpasswords"
        "pyflac"
        "pymupdf"
        "pywal16"
        "rembg[gpu,cli]"
        "rtcqs"
        "sacad"
        "social-analyzer"
        "streamrip"
        "tqdm"
    )

    for APP in "${PIPX_APPS[@]}"; do
        if ! pipx install "$APP"; then
            echo "⚠️ Failed to install $APP"
        fi
    done
    log "All Python applications installed successfully!"
}

read -p "Install python apps? (drmeter, fart, gruvbox-factory, etc...) [y/n]: " PYTHON_CHOICE
if [[ $PYTHON_CHOICE == 'y' ]]; then
    INSTALL_PYTHON_APPS
fi

# =========================================================================== #
#                              INSTALL RUST APPS                              #
# =========================================================================== #

INSTALL_RUST_APPS() {
    log "🦀 Installing Rust Apps 🦀"

    local CARGO_APPS=(
        "bandwhich"
        "bropages"
        "cargo-update"
        "cfonts"
        "charasay"
        "code-radio-cli"
        "feedtui"
        "gifski"
        "lovesay"
        "mfp --locked"
        "n64romconvert"
        "names"
        "oxipng"
        "oxker"
        "presenterm"
        "scrbrd"
        "soma-player"
        "systemd-manager-tui"
        "tunein-cli"
    )

    for APP in "${CARGO_APPS[@]}"; do
        if ! cargo install "$APP"; then
            echo "⚠️ Failed to install $APP"
        fi
    done
    log "All Cargo applications installed successfully!"
}

read -p "Install rust apps? (bandwhich, oxipng, presenterm, etc...) [y/n]: " RUST_CHOICE
if [[ $RUST_CHOICE == 'y' ]]; then
    INSTALL_RUST_APPS
fi

# =========================================================================== #
#                                 INSTALL TGPT                                #
# =========================================================================== #

INSTALL_TGPT() {
    curl -sSL https://raw.githubusercontent.com/aandrew-me/tgpt/main/install | bash -s /usr/local/bin
}

read -p "Install tgpt? (LLM terminal cli) [y/n]: " TGPT_CHOICE
if [[ $TGPT_CHOICE == 'y' ]]; then
    INSTALL_TGPT
fi

# =========================================================================== #
#                                INSTALL TERMV                                #
# =========================================================================== #

INSTALL_TERMV() {
    log "📥 Downloading & Installing termv 📥"
    cd "$GIT_STUFF" || exit
    git clone https://github.com/kilisio/termv.git
    cd termv || exit
    sudo make install
    cd "$HOME" || exit
}

read -p "Install termv app? (IPTV cli using MPV) [y/n]: " TERMV_CHOICE
if [[ $TERMV_CHOICE == 'y' ]]; then
    INSTALL_TERMV
fi

# =========================================================================== #
#                                    REAPER                                   #
# =========================================================================== #

INSTALL_REAPER() {
    BASE_URL="https://reaper.fm/files/7.x"

    # get latest tarball name
    TARBALL=$(curl -s "$BASE_URL/" | grep -oP 'reaper[0-9]+_linux_x86_64\.tar\.xz' | sort -V | tail -n1)

    if [[ -z "$TARBALL" ]]; then
        error "Failed to find latest REAPER version."
    fi

    log "Downloading $TARBALL..."
    wget -O reaper.tar.xz "$BASE_URL/$TARBALL"

    TMP_DIR=$(mktemp -d)
    tar -C "$TMP_DIR" -xf reaper.tar.xz
    "$TMP_DIR/reaper_linux_x86_64/install-reaper.sh" --install ~/ --integrate-desktop
    rm -rf "$TMP_DIR"
    rm reaper.tar.xz
}

read -p "Install Reaper DAW? (native install) [y/n]: " REAPER_CHOICE
if [[ $REAPER_CHOICE == 'y' ]]; then
    INSTALL_REAPER
fi

# =========================================================================== #
#                                   SUCCESS!                                  #
# =========================================================================== #

echo -e "🎊 (੭˃ᴗ˂)੭ OOOOOOOOOO YEAHHHHHH!!!"
echo -e "🎉 d-(´▽｀)-b Looks like we're good here"
echo -e "🗘 Restart me now & then we can party!"
