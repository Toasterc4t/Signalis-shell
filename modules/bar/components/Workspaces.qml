import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import Quickshell.Io
import qs.config

Repeater {
    model: 9
    id: workspaces

    Rectangle {
        Layout.preferredWidth: 20
        Layout.preferredHeight: 10
        property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1)
        property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1)
        color: isActive ? Theme.colWhite : (ws ? Theme.colRed : Theme.colGrey)
        border.width: (!isActive && !ws) ? 2 : 0
        border.color: Theme.colBorder
        MouseArea {
                anchors.fill: parent
                onClicked: Hyprland.dispatch("hl.dsp.focus({workspace = " + (index + 1) + "})")
            }
        }
}