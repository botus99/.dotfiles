#!/usr/bin/env bash
# =========================================================================== #
# Name:        common.sh
# Author:      botus99
# Created:     2026-04-10
# Description: variables and helper functions for external installation scripts
# =========================================================================== #

# exit script if something fails
set -euo pipefail

# prevent running script as root
if [ "$(id -u)" -eq 0 ]; then
    echo "Run as a regular user (no sudo)."
    exit 1
fi

# set directories
export GIT_DIR="$HOME/.git-stuff"
export NF_DIR="$HOME/.local/share/fonts/NerdFonts"

mkdir -p "$GIT_DIR"
mkdir -p "$NF_DIR"

# prefix for log text
log() {
    printf "\n==> %s\n" "$1"
}

# clone repo if missing, otherwise update it
git_sync() {
    local repo_url="$1"
    local target_dir="$2"

    if [ -d "$target_dir/.git" ]; then
        log "Updating $(basename "$target_dir")"
        git -C "$target_dir" pull --ff-only
		# if you tweaked things and do not want pull to fail
		#git -C "$target_dir" pull --rebase --autostash
    else
        log "Cloning $(basename "$target_dir")"
        git clone "$repo_url" "$target_dir"
    fi
}

# progress bar
progress_parallel() {
    local jobs="$1"
    local worker="$2"
    shift 2
    local items=("$@")

    local total=${#items[@]}
    local progress_file
    progress_file="$(mktemp)"

    : > "$progress_file"

    draw_progress() {
        local current
        current=$(wc -l < "$progress_file")
        local percent=$(( current * 100 / total ))

        local width bar_width filled empty
        width=$(tput cols 2>/dev/null || echo 80)
        bar_width=$(( width - 30 ))
        (( bar_width < 10 )) && bar_width=10

        filled=$(( percent * bar_width / 100 ))
        empty=$(( bar_width - filled ))

        printf "\r["
        printf "%*s" "$filled" "" | tr ' ' '#'
        printf "%*s" "$empty" "" | tr ' ' '-'
        printf "] %3d%% (%d/%d)" "$percent" "$current" "$total"
    }

    export -f "$worker"

    # run jobs in parallel
    printf "%s\n" "${items[@]}" | xargs -P"$jobs" -I{} bash -c '
        item="$1"
        worker="$2"
        progress_file="$3"

        "$worker" "$item"

        printf "%s\n" "$item" >> "$progress_file"
    ' _ {} "$worker" "$progress_file" &

    local pid=$!

    # show progress while running
    while kill -0 "$pid" 2>/dev/null; do
        draw_progress
        sleep 0.2
    done

    wait "$pid"

    draw_progress
    echo ""

    rm -f "$progress_file"
}
