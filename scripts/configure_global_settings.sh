#!/bin/bash

mkdir -p ~/Downloads ~/projects ~/screenshots

xdg-user-dirs-update --set DOWNLOAD "$HOME/Downloads"
xdg-user-dirs-update --set DOCUMENTS "$HOME/projects"
xdg-user-dirs-update --set PICTURES "$HOME/screenshots"

xdg-user-dirs-update --set DESKTOP "$HOME"

cat <<EOT > ~/.config/user-dirs.conf
enabled=False
EOT

if [ ! -f ~/.ssh/id_rsa ]; then
    ssh-keygen -t rsa -C "iclutcher@gmail.com" -f ~/.ssh/id_rsa -q -N ""
fi

git config --global user.name "Igor Zarvanskyi"
git config --global user.email "iclutcher@gmail.com"
git config --global init.defaultbranch main
git config --global core.autocrlf input
git config --global credential.credentialstore secretservice
git config --global gui.encoding utf-8
git config --global i18n.commit.encoding utf-8
git config --global i18n.logoutputencoding utf-8
