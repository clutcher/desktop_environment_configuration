#!/bin/bash

function __set_shortcut() {
    local group="$1"
    local action="$2"
    local shortcut="$3"

    kwriteconfig6 --file kglobalshortcutsrc --group "$group" --key "$action" "$shortcut,none,$action"
}

function __clear_shortcut() {
    local group="$1"
    local action="$2"

    kwriteconfig6 --file kglobalshortcutsrc --group "$group" --key "$action" "none,none,$action"
}

function __set_service_shortcut() {
    local desktop_file="$1"
    local action="$2"
    local shortcut="$3"

    kwriteconfig6 --file kglobalshortcutsrc --group services --group "$desktop_file" --key "$action" "$shortcut"
}

for entry in {1..10}; do
    __clear_shortcut plasmashell "activate task manager entry $entry"
done

for action in BTreeLayout ColumnsLayout Decrease FloatAll FloatingLayout FocusDown FocusLeft \
    FocusNext FocusPrev FocusRight FocusUp GrowHeight Increase MonocleLayout NextLayout \
    PreviousLayout QuarterLayout Rotate RotatePart SetMaster ShiftDown ShiftLeft ShiftRight \
    ShiftUp ShrinkHeight ShrinkWidth SpiralLayout SpreadLayout StackedLayout StairLayout \
    TileLayout ToggleFloat TreeColumnLayout growWidth toggleDock; do
    __clear_shortcut kwin "Krohnkite$action"
done

__clear_shortcut kwin "Overview"
__clear_shortcut kwin "Window Quick Tile Left"
__clear_shortcut kwin "Window Quick Tile Right"
__clear_shortcut kwin "Edit Tiles"
__clear_shortcut kwin "Walk Through Windows of Current Application"
__clear_shortcut kwin "Show Desktop"

__set_shortcut org_kde_powerdevil "powerProfile" "Battery"

__set_service_shortcut "org.kde.spectacle.desktop" "RecordRegion" "Meta+Shift+R"
__set_service_shortcut "org.kde.spectacle.desktop" "_launch" "Meta+Shift+S"
__set_service_shortcut "org.kde.spectacle.desktop" "ActiveWindowScreenShot" "none"

__set_service_shortcut "org.kde.plasma-systemmonitor.desktop" "_launch" "Meta+S"

declare -A __move_to_desktop_keys=(
    [1]=$'Meta+!\tMeta+Ctrl+1'
    [2]=$'Meta+@\tMeta+"\tMeta+Ctrl+2'
    [3]=$'Meta+#\tMeta+Ctrl+3'
    [4]=$'Meta+$\tMeta+*\tMeta+Ctrl+4'
    [5]=$'Meta+%\tMeta+:\tMeta+Ctrl+5'
)
for tag in {1..5}; do
    __set_shortcut kwin "Switch to Desktop $tag" "Meta+$tag"
    __set_shortcut kwin "Window to Desktop $tag" "${__move_to_desktop_keys[$tag]}"
done
unset __move_to_desktop_keys
__set_shortcut kwin "Switch One Desktop to the Left" "Meta+Left"
__set_shortcut kwin "Switch One Desktop to the Right" "Meta+Right"

__set_shortcut kwin "Switch to Screen 1" "Ctrl+1"
__set_shortcut kwin "Switch to Screen 0" "Ctrl+2"
__set_shortcut kwin "Switch to Screen 2" "Ctrl+3"
__set_shortcut kwin "Switch to Next Screen" 'Meta+`'
__set_shortcut kwin "Switch to Previous Screen" "Meta+Ctrl+K"
__set_shortcut kwin "Window to Next Screen" "Meta+Esc"

__set_shortcut kwin "KrohnkiteFocusNext" "Meta+J"
__set_shortcut kwin "KrohnkiteFocusPrev" "Meta+K"
__set_shortcut kwin "KrohnkiteShiftDown" "Meta+Shift+J"
__set_shortcut kwin "KrohnkiteShiftUp" "Meta+Shift+K"
__set_shortcut kwin "KrohnkitegrowWidth" "Alt+Shift+L"
__set_shortcut kwin "KrohnkiteShrinkWidth" "Alt+Shift+H"
__set_shortcut kwin "KrohnkiteIncrease" "Meta+Shift+H"
__set_shortcut kwin "KrohnkiteDecrease" "Meta+Shift+L"
__set_shortcut kwin "KrohnkiteNextLayout" "Meta+Space"
__set_shortcut kwin "KrohnkitePreviousLayout" "Meta+Shift+Space"
__set_shortcut kwin "KrohnkiteSetMaster" "Meta+Ctrl+Return"
__set_shortcut kwin "KrohnkiteToggleFloat" "Meta+Ctrl+Space"

__set_shortcut kwin "Window Fullscreen" "Meta+F"
__set_shortcut kwin "Window Maximize" "Meta+M"
__set_shortcut kwin "Window Minimize" "Meta+N"
__set_shortcut kwin "Window Above Other Windows" "Meta+T"
__set_shortcut kwin "Window Close" "Meta+Shift+C"
__set_shortcut kwin "Walk Through Windows" "Meta+Tab"
__set_shortcut kwin "Activate Window Demanding Attention" "Meta+U"

__set_service_shortcut "terminal.desktop" "_launch" "Meta+Return"
__set_service_shortcut "browser.desktop" "_launch" "Meta+B"
__set_service_shortcut "org.kde.krunner.desktop" "_launch" "Meta+R"
__set_shortcut plasmashell "activate application launcher" "Meta+W"
__set_shortcut ksmserver "Lock Session" "Meta+L"

__set_service_shortcut "dismiss-notifications.desktop" "_launch" "Meta+D"

__set_service_shortcut "org.kde.spectacle.desktop" "RectangularRegionScreenShot" "Print"
__set_service_shortcut "org.kde.spectacle.desktop" "FullScreenScreenShot" "Meta+Print"
__set_service_shortcut "org.kde.spectacle.desktop" "WindowUnderCursorScreenShot" "Meta+Shift+Print"

unset -f __set_shortcut
unset -f __clear_shortcut
unset -f __set_service_shortcut
