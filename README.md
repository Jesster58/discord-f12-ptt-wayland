# Discord F12 Push-to-Talk on niri/Wayland

Focus-neutral Discord push-to-talk for Wayland gaming sessions.

This setup keeps your game focused, listens for the physical `F12` key through evdev, and forwards `F12` into Xwayland so the official Discord Linux client can trigger its real Push-to-Talk binding.

It does not mute/unmute your microphone. It uses Discord's actual Push-to-Talk behavior.

## Why this exists

On Wayland, unfocused applications normally cannot receive arbitrary keyboard events. That is good for security, but it breaks Discord Push-to-Talk while a native Wayland game has focus.

For Discord, the practical workaround is:

1. Run official Discord under Xwayland.
2. Let Discord keep `F12` configured as its Push-to-Talk key.
3. Use a small evdev-to-X11 forwarder to replay physical `F12` into Xwayland without changing compositor focus.

## Tested Environment

- niri `26.04`
- official Discord package
- Xwayland via `xwayland-satellite`
- Arch Linux style package names

This should work on other Wayland compositors too if Discord is running as an Xwayland app and `DISPLAY` points at the Xwayland display.

## Requirements

- `git`
- `make`
- `gcc`/`g++`
- `libevdev`
- `xdotool` or `libxdo`
- official `discord`
- an Xwayland bridge such as `xwayland-satellite`
- your user in the `input` group

On Arch:

```sh
sudo pacman -S --needed git make gcc libevdev xdotool discord xwayland-satellite
sudo usermod -aG input "$USER"
```

Log out and back in after adding yourself to `input`.

## Install

```sh
./install.sh
```

Then launch Discord from your app launcher and set Discord Push-to-Talk to `F12`.

The installer creates:

- `~/.local/bin/discord-ptt-forwarder`
- `~/.config/autostart/discord-ptt-forwarder.desktop`
- `~/.local/share/applications/discord.desktop`
- `~/.local/src/wayland-push-to-talk-fix/`

The launcher override forces Discord to use Xwayland:

```sh
env ELECTRON_OZONE_PLATFORM_HINT=x11 /usr/bin/discord --ozone-platform=x11 --url -- %u
```

## Run Now

The autostart entry takes effect after your next login. To start immediately:

```sh
~/.local/bin/discord-ptt-forwarder
```

## Verify

```sh
ps -u "$USER" -o pid,comm,args | grep -E 'discord-ptt-forwarder|push-to-talk'
```

Expected processes look like:

```text
discord-ptt-forwarder
push-to-talk -k KEY_F12 -n F12 /dev/input/by-id/...event-kbd
```

## Uninstall

```sh
./uninstall.sh
```

## Notes

- Use official Discord, not Vesktop, for this workaround.
- Keep Discord's in-app Push-to-Talk key set to `F12`.
- The forwarder listens to every `/dev/input/by-id/*event-kbd` device by default, which handles keyboards, keypad devices, and mouse/footswitch keyboard interfaces.
- If `F12` appears twice in a focused Xwayland app, narrow the device list in `~/.local/bin/discord-ptt-forwarder` to your real keyboard.

## Credit

This setup uses Rush's `wayland-push-to-talk-fix` as the evdev-to-X11 forwarder:

https://github.com/Rush/wayland-push-to-talk-fix
