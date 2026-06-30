#!/bin/sh
set -eu

rm -f "$HOME/.local/bin/discord-ptt-forwarder"
rm -f "$HOME/.config/autostart/discord-ptt-forwarder.desktop"
rm -f "$HOME/.local/share/applications/discord.desktop"

printf '%s\n' "Removed Discord F12 PTT forwarder files."
printf '%s\n' "The cloned helper remains at: $HOME/.local/src/wayland-push-to-talk-fix"
