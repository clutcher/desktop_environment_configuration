#!/bin/bash

KROHNKITE_VERSION="0.9.10.0"

function __install_kwin_script() {
    local plugin_id="$1"
    local package_path="$2"

    if kpackagetool6 --type=KWin/Script --show "$plugin_id" > /dev/null 2>&1; then
        kpackagetool6 --type=KWin/Script --upgrade "$package_path"
    else
        kpackagetool6 --type=KWin/Script --install "$package_path"
    fi
}

curl -L "https://codeberg.org/anametologin/Krohnkite/releases/download/${KROHNKITE_VERSION}/krohnkite.kwinscript" -o /tmp/krohnkite.kwinscript
__install_kwin_script krohnkite /tmp/krohnkite.kwinscript
kwriteconfig6 --file kwinrc --group Plugins --key krohnkiteEnabled true

kwriteconfig6 --file kwinrc --group Windows --key PerOutputVirtualDesktops true

kwriteconfig6 --file kwinrc --group Windows --key SeparateScreenFocus true

kwriteconfig6 --file kwinrc --group Desktops --key Number 5
kwriteconfig6 --file kwinrc --group Desktops --key Rows 1
kwriteconfig6 --file kwinrc --group Desktops --key Name_1 "α"
kwriteconfig6 --file kwinrc --group Desktops --key Name_2 "β"
kwriteconfig6 --file kwinrc --group Desktops --key Name_3 "γ"
kwriteconfig6 --file kwinrc --group Desktops --key Name_4 "δ"
kwriteconfig6 --file kwinrc --group Desktops --key Name_5 "ε"

kwriteconfig6 --file kwinrc --group Windows --key FocusPolicy FocusFollowsMouse
kwriteconfig6 --file kwinrc --group Windows --key AutoRaise false
kwriteconfig6 --file kwinrc --group Windows --key ClickRaise true
kwriteconfig6 --file kwinrc --group Windows --key DelayFocusInterval 0

kwriteconfig6 --file kwinrc --group Windows --key Placement UnderMouse

kwriteconfig6 --file kwinrc --group EdgeBarrier --key EdgeBarrier 0
kwriteconfig6 --file kwinrc --group EdgeBarrier --key CornerBarrier false

kwriteconfig6 --file kwinrc --group Effect-overview --key BorderActivate 9
kwriteconfig6 --file kwinrc --group Effect-overview --key GridBorderActivate 9

kwriteconfig6 --file kwinrulesrc --group General --key count 1
kwriteconfig6 --file kwinrulesrc --group General --key rules 1
kwriteconfig6 --file kwinrulesrc --group 1 --key Description "No titlebar for all windows"
kwriteconfig6 --file kwinrulesrc --group 1 --key wmclass ".*"
kwriteconfig6 --file kwinrulesrc --group 1 --key wmclassmatch 3
kwriteconfig6 --file kwinrulesrc --group 1 --key wmclasscomplete false
kwriteconfig6 --file kwinrulesrc --group 1 --key noborder true
kwriteconfig6 --file kwinrulesrc --group 1 --key noborderrule 2

__install_kwin_script osdtopright configs/kwin/osd-top-right
kwriteconfig6 --file kwinrc --group Plugins --key osdtoprightEnabled true

kwriteconfig6 --file kwinrc --group Script-krohnkite --key tileLayoutOrder 1
kwriteconfig6 --file kwinrc --group Script-krohnkite --key monocleLayoutOrder 2
kwriteconfig6 --file kwinrc --group Script-krohnkite --key floatingLayoutOrder 3
for layout in threeColumn spiral quarter stacked columns spread stair binaryTree cascade; do
    kwriteconfig6 --file kwinrc --group Script-krohnkite --key "${layout}LayoutOrder" 0
done

for gap in Left Right Top Bottom; do
    kwriteconfig6 --file kwinrc --group Script-krohnkite --key "screenGap${gap}" 0
done
kwriteconfig6 --file kwinrc --group Script-krohnkite --key screenGapBetween 2

kwriteconfig6 --file kwinrc --group Script-krohnkite --key noTileBorder true
kwriteconfig6 --file kwinrc --group Script-krohnkite --key soleWindowNoBorders true
kwriteconfig6 --file kwinrc --group Script-krohnkite --key soleWindowNoGaps true
kwriteconfig6 --file kwinrc --group Script-krohnkite --key layoutPerDesktop true

kwriteconfig6 --file kwinrc --group Script-krohnkite --key newWindowPosition 0

kwriteconfig6 --file kwinrc --group Script-krohnkite --key shortcutConf \
    $'MoveDownSC:ma=SwapDown\nMoveUpSC:ma=SwapUp'

kwriteconfig6 --file kwinrc --group Script-krohnkite --key floatConfig \
    "DTA,copyq,pinentry,Arandr,Blueman-manager,Gpick,Kruler,MessageWin,Sxiv,Tor Browser,Wpa_gui,veromix,xtightvncviewer"
kwriteconfig6 --file kwinrc --group Script-krohnkite --key ignoreTitle "Event Tester"

unset -f __install_kwin_script
