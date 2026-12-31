#!/bin/bash
dconf load /org/cinnamon/ < /cinnamon.dconf
dconf load /org/gnome/terminal/ < /terminal-settings

# cinnamon-wayland's background renderer (backgroundManager.js) reads
# org.gnome.desktop.background, not org.cinnamon.desktop.background, so the
# wallpaper above must be mirrored here or it never shows under Wayland.
gsettings set org.gnome.desktop.background picture-uri 'file:///usr/share/backgrounds/acreetion.png'
gsettings set org.gnome.desktop.background picture-uri-dark 'file:///usr/share/backgrounds/acreetion.png'
gsettings set org.gnome.desktop.background picture-options 'zoom'

cp /usr/bin/pacman2 /usr/bin/pacman

rm $HOME/.config/autostart/dd.desktop
cp /cinnamon-configs/.bashrc /root

