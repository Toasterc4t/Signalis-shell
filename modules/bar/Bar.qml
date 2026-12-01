import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import Quickshell.Io
import qs.config
import qs.services
import qs.modules.bar.components

PanelWindow {
    id: root 

    anchors.top: true
    anchors.left: true
    anchors.right: true
    implicitHeight: 30
    color: Theme.colBg

    //"   achtung    " +

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }

    RowLayout {
        anchors.fill: parent
        anchors.margins: 8
        
        
        Workspaces{}
        

        Item {Layout.fillWidth: true }

        Text {
        anchors.centerIn: parent
        text: Qt.formatDateTime(clock.date, "dd/MM/yyyy") + "   "  + Qt.formatDateTime(clock.date, "HH:mm:ss")
        color: Theme.colTxt
        font { family: Theme.fontFamily; pixelSize: Theme.fontSize; bold: true }
        }

        Item {Layout.fillWidth: true }


        Text {
            text: "CPU: " + SysStats.cpuUsage + "%   GPU: " + SysStats.gpuUsage + "%  SSD: " + SysStats.storageUsage + "%   RAM: " + SysStats.ramUsage + "%"
            color: Theme.colYellow
            font { family: Theme.fontFamily; pixelSize: Theme.fontSize; bold: true }
        }

    }
}




