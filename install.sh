#!/bin/sh
set -eu

repo_url="https://github.com/Rush/wayland-push-to-talk-fix.git"
src_dir="$HOME/.local/src/wayland-push-to-talk-fix"
bin_dir="$HOME/.local/bin"
autostart_dir="$HOME/.config/autostart"
apps_dir="$HOME/.local/share/applications"

need() {
    if ! command -v "$1" >/dev/null 2>&1; then
        printf '%s\n' "Missing required command: $1" >&2
        exit 1
    fi
}

need git
need make
need g++

mkdir -p "$HOME/.local/src" "$bin_dir" "$autostart_dir" "$apps_dir"

if [ ! -d "$src_dir/.git" ]; then
    git clone "$repo_url" "$src_dir"
fi

make -C "$src_dir"

install -m 0755 "bin/discord-ptt-forwarder" "$bin_dir/discord-ptt-forwarder"
install -m 0644 "desktop/discord-ptt-forwarder.desktop" "$autostart_dir/discord-ptt-forwarder.desktop"
install -m 0644 "desktop/discord.desktop" "$apps_dir/discord.desktop"

printf '%s\n' "Installed Discord F12 PTT forwarder."
printf '%s\n' "Set Discord Push-to-Talk to F12, then launch Discord from your app launcher."
printf '%s\n' "Run now with: $bin_dir/discord-ptt-forwarder"
