#!/bin/bash

sudo apt install -y mc jq zip curl wget \
    git git-lfs imagemagick openvpn \
    net-tools openssh-client xdg-user-dirs gitleaks \
    fonts-noto-core fonts-noto-color-emoji

sudo fc-cache -fv

sudo apt install -y libglib2.0-bin

sudo apt install -y firmware-linux

sudo apt install -y network-manager bluez pipewire-audio alsa-utils

sudo cp -rf configs/udev/* /etc/udev/rules.d/
sudo udevadm control --reload-rules
sudo udevadm trigger

sudo sed -i 's/#GRUB_DISABLE_OS_PROBER=false/GRUB_DISABLE_OS_PROBER=false/' /etc/default/grub
sudo update-grub
