#!/bin/bash

kwriteconfig6 --file ksmserverrc --group General --key loginMode emptySession

kwriteconfig6 --file ksplashrc --group KSplash --key Engine none
kwriteconfig6 --file ksplashrc --group KSplash --key Theme None

mkdir -p ~/.config/autostart
cp -rf configs/autostart/* ~/.config/autostart/

mkdir -p ~/.local/share/plasma-panel
cp configs/plasma/panel-layout.js ~/.local/share/plasma-panel/layout.js

mkdir -p ~/.local/share/wallpapers
cp configs/wallpaper/wall.png ~/.local/share/wallpapers/wall.png

cat <<'EOT' > ~/.local/share/plasma-panel/apply-layout.sh
#!/bin/bash

layout=$(cat ~/.local/share/plasma-panel/layout.js)

for attempt in {1..30}; do
    if qdbus6 org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript "$layout"; then
        desktop_ids=$(qdbus6 org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript \
            'var d = desktops(); var ids = []; for (var i = 0; i < d.length; i++) ids.push(d[i].id); print(ids.join(" "));')
        systemctl --user stop plasma-plasmashell.service
        for desktop_id in $desktop_ids; do
            kwriteconfig6 --file plasma-org.kde.plasma.desktop-appletsrc \
                --group Containments --group "$desktop_id" --key plugin org.kde.desktopcontainment
        done
        systemctl --user start plasma-plasmashell.service

        for wallpaper_attempt in {1..30}; do
            plasma-apply-wallpaperimage ~/.local/share/wallpapers/wall.png && break
            sleep 2
        done

        rm -f ~/.config/autostart/apply-panel-layout.desktop
        exit 0
    fi
    sleep 2
done

exit 1
EOT
chmod +x ~/.local/share/plasma-panel/apply-layout.sh

cat <<EOT > ~/.config/autostart/apply-panel-layout.desktop
[Desktop Entry]
Type=Application
Name=Apply panel layout
Exec=$HOME/.local/share/plasma-panel/apply-layout.sh
StartupNotify=false
Terminal=false
X-KDE-autostart-after=panel
EOT
