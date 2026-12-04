#!/usr/bin/env bash

wifi-connection

cp /mkinitcpio/mkinitcpio.conf /etc/mkinitcpio.conf
# Don't copy archiso.conf - Calamares will read from it and copy archiso hooks to installed system
# cp /mkinitcpio/archiso.conf /etc/mkinitcpio.conf.d/archiso.conf

pacman -Sy
sudo pacman -S pacman --noconfirm --overwrite '*'
sudo pacman -S calamares-config-wayland --noconfirm --overwrite '*'

# Run through XWayland (not a native Wayland surface) so wmctrl below can
# find and maximize the window - Cinnamon's Wayland/Muffin session gives
# native Wayland clients no external way to force a maximized state.
QT_QPA_PLATFORM=xcb calamares -d 8 > /root/calamares.log &
calamares_pid=$!

# Poll for the Calamares window and maximize it as soon as it appears.
for i in $(seq 1 50); do
    win_id=$(wmctrl -l | awk '/[Cc]alamares/ {print $1; exit}')
    if [ -n "$win_id" ]; then
        wmctrl -i -r "$win_id" -b add,maximized_vert,maximized_horz
        break
    fi
    sleep 0.2
done

wait "$calamares_pid"

