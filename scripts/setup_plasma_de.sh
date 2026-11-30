#!/bin/bash

sudo apt install -y libkf6config-bin libkf6service-bin kpackagetool6 qdbus-qt6 xdg-utils

sudo apt install -y sddm sddm-theme-breeze

sudo apt install -y plasma-desktop plasma-workspace kwin-wayland kscreen systemsettings kde-cli-tools

sudo apt install -y powerdevil

kwriteconfig6 --file powerdevilrc --group AC --group Display --key DimDisplayWhenIdle false
kwriteconfig6 --file powerdevilrc --group AC --group Display --key DimDisplayIdleTimeoutSec -- -1
kwriteconfig6 --file powerdevilrc --group AC --group Display --key TurnOffDisplayWhenIdle true
kwriteconfig6 --file powerdevilrc --group AC --group Display --key TurnOffDisplayIdleTimeoutSec 3600
kwriteconfig6 --file powerdevilrc --group AC --group Display --key TurnOffDisplayIdleTimeoutWhenLockedSec 300
kwriteconfig6 --file powerdevilrc --group AC --group SuspendAndShutdown --key AutoSuspendAction 0
kwriteconfig6 --file powerdevilrc --group AC --group SuspendAndShutdown --key LidAction 32

kwriteconfig6 --file powerdevilrc --group Battery --group Display --key DimDisplayIdleTimeoutSec 600
kwriteconfig6 --file powerdevilrc --group Battery --group Display --key TurnOffDisplayWhenIdle true
kwriteconfig6 --file powerdevilrc --group Battery --group Display --key TurnOffDisplayIdleTimeoutSec 3600
kwriteconfig6 --file powerdevilrc --group Battery --group Display --key TurnOffDisplayIdleTimeoutWhenLockedSec 300
kwriteconfig6 --file powerdevilrc --group Battery --group SuspendAndShutdown --key AutoSuspendAction 0
kwriteconfig6 --file powerdevilrc --group Battery --group SuspendAndShutdown --key LidAction 32

for power_profile in AC Battery LowBattery; do
    kwriteconfig6 --file powerdevilrc --group "$power_profile" --key PowerProfile performance
done

sudo apt install -y libnotify-bin

install -D -m 755 configs/bin/dismiss-notifications ~/.local/bin/dismiss-notifications
kwriteconfig6 --file plasmanotifyrc --group Applications --group dismiss-notifications --key ShowPopups false
kwriteconfig6 --file plasmanotifyrc --group Applications --group dismiss-notifications --key ShowInHistory false

sudo apt install -y dolphin ark kio-extras kdegraphics-thumbnailers ffmpegthumbs
xdg-mime default org.kde.dolphin.desktop inode/directory

kwriteconfig6 --file dolphinrc --group General --key GlobalViewProps false
kwriteconfig6 --file dolphinrc --group General --key RememberOpenedTabs false
kwriteconfig6 --file ~/Downloads/.directory --group Dolphin --key Version 4
kwriteconfig6 --file ~/Downloads/.directory --group Dolphin --key SortRole modificationtime
kwriteconfig6 --file ~/Downloads/.directory --group Dolphin --key SortOrder 1
kwriteconfig6 --file ~/Downloads/.directory --group Dolphin --key GroupedSorting false
kwriteconfig6 --file ~/Downloads/.directory --group Dolphin --key SortFoldersFirst true
kwriteconfig6 --file ~/Downloads/.directory --group Dolphin --key Timestamp "2100,1,1,0,0,0"

kwriteconfig6 --file dolphinrc --group IconsMode --key IconSize 96
kwriteconfig6 --file dolphinrc --group IconsMode --key PreviewSize 96
for dolphin_view_mode in DetailsMode CompactMode; do
    kwriteconfig6 --file dolphinrc --group "$dolphin_view_mode" --key IconSize 64
    kwriteconfig6 --file dolphinrc --group "$dolphin_view_mode" --key PreviewSize 64
done

sudo apt install -y plasma-nm bluedevil plasma-pa

sudo apt install -y konsole fonts-jetbrains-mono

sudo apt install -y kde-spectacle

sudo apt install -y gwenview okular haruna

sudo apt install -y kate kcalc filelight plasma-systemmonitor

sudo apt install -y print-manager

sudo apt install -y kwalletmanager libpam-kwallet5 ksshaskpass

sudo apt install -y plasma-widgets-addons

sudo apt install -y xdg-desktop-portal-kde kde-config-gtk-style breeze-gtk-theme

echo "/usr/bin/sddm" | sudo tee /etc/X11/default-display-manager > /dev/null
sudo systemctl enable sddm

sudo install -D -m 644 configs/wallpaper/wall.png /usr/share/wallpapers/wall.png
sudo kwriteconfig6 --file /usr/share/sddm/themes/breeze/theme.conf \
    --group General --key background /usr/share/wallpapers/wall.png

sudo pam-auth-update --enable kde-kwallet

kwriteconfig6 --file kdeglobals --group General --key ColorScheme BreezeDark
kwriteconfig6 --file kdeglobals --group KDE --key LookAndFeelPackage org.kde.breezedark.desktop
kwriteconfig6 --file plasmarc --group Theme --key name breeze-dark

kwriteconfig6 --file kxkbrc --group Layout --key Use true
kwriteconfig6 --file kxkbrc --group Layout --key LayoutList "us,ru"
kwriteconfig6 --file kxkbrc --group Layout --key VariantList ","
kwriteconfig6 --file kxkbrc --group Layout --key Options "grp:caps_toggle"
kwriteconfig6 --file kxkbrc --group Layout --key ResetOldOptions true

echo "locales locales/locales_to_be_generated multiselect en_US.UTF-8 UTF-8, en_IE.UTF-8 UTF-8" | sudo debconf-set-selections
sudo rm -f /etc/locale.gen
sudo dpkg-reconfigure --frontend noninteractive locales
kwriteconfig6 --file plasma-localerc --group Formats --key LANG en_US.UTF-8
kwriteconfig6 --file plasma-localerc --group Formats --key LC_TIME en_IE.UTF-8
kwriteconfig6 --file plasma-localerc --group Formats --key LC_PAPER en_IE.UTF-8
kwriteconfig6 --file plasma-localerc --group Formats --key LC_MEASUREMENT en_IE.UTF-8
kwriteconfig6 --file plasma-localerc --group Formats --key LC_MONETARY en_IE.UTF-8

mkdir -p ~/screenshots
kwriteconfig6 --file spectaclerc --group General --key autoSaveImage true
kwriteconfig6 --file spectaclerc --group General --key showCaptureInstructions false
kwriteconfig6 --file spectaclerc --group ImageSave --key imageSaveLocation "file://$HOME/screenshots"
kwriteconfig6 --file spectaclerc --group ImageSave --key imageFilenameTemplate "<yyyy>-<MM>-<dd>_<HH>-<mm>-<ss>"

kwriteconfig6 --file kscreenlockerrc --group Greeter --key WallpaperPlugin org.kde.image
kwriteconfig6 --file kscreenlockerrc --group Greeter --group Wallpaper --group org.kde.image \
    --group General --key Image "file://$HOME/.local/share/wallpapers/wall.png"

mkdir -p ~/.local/share/konsole
cp -rf configs/konsole/* ~/.local/share/konsole/
kwriteconfig6 --file konsolerc --group "Desktop Entry" --key DefaultProfile "Clutcher.profile"
kwriteconfig6 --file konsolerc --group KonsoleWindow --key ShowMenuBarByDefault false
kwriteconfig6 --file konsolerc --group MainWindow --key MenuBar Disabled
kwriteconfig6 --file konsolerc --group TabBar --key TabBarVisibility ShowTabBarWhenNeeded

__installed_krunner_runners=$(
    find /usr/lib/*/qt6/plugins/kf6/krunner -maxdepth 1 -name '*.so' -printf '%f\n' | sed 's/\.so$//'
    grep -h '^X-KDE-PluginInfo-Name=' /usr/share/krunner/dbusplugins/*.desktop | cut -d= -f2
)
for krunner_runner in $__installed_krunner_runners; do
    kwriteconfig6 --file krunnerrc --group Plugins --key "${krunner_runner}Enabled" false
done
unset __installed_krunner_runners

for krunner_runner in krunner_services krunner_systemsettings krunner_sessions; do
    kwriteconfig6 --file krunnerrc --group Plugins --key "${krunner_runner}Enabled" true
done

kwriteconfig6 --file krunnerrc --group General --key RetainPriorSearch false

mkdir -p ~/.local/share/kglobalaccel/
cp -rf configs/kglobalaccel/* ~/.local/share/kglobalaccel/
cp -rf configs/kglobalaccel/* ~/.local/share/applications/

kbuildsycoca6 --noincremental
