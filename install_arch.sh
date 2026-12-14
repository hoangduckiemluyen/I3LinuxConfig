#!/usr/bin/env bash

# install main packages
sudo pacman -S i3-wm i3status alacritty thunar thunar-volman gvfs mousepad dmenu gtk3 gtk4 materia-gtk-theme maim ibus 
echo -e "\n\n -------------------------------------------------- \n\n"
yay -S ibus-bamboo
echo -e "\n\n -------------------------------------------------- \n\n"

# natural scrolling setup
echo -e 'Section "InputClass"\n    Identifier "touchpad natural scroll"\n    MatchIsTouchpad "on"\n    MatchDriver "libinput"\n    Option "NaturalScrolling" "true"\nEndSection' | sudo tee /etc/X11/xorg.conf.d/30-touchpad.conf > /dev/null
echo -e "\n Enabled Natural Scrolling! \n"
echo -e "\n\n -------------------------------------------------- \n\n"

# copy hidden item & folder
mkdir ~/Pictures/
cp -af ./.* ~/
echo -e "\n Copied config files\n"
echo -e "\n\n -------------------------------------------------- \n\n"

# pause program when completed
echo -e '\n\n Press return to continue...\n\n'
read
clear
