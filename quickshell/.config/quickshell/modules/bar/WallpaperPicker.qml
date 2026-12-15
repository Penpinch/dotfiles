import QtQuick
import QtQuick.Controls

import Quickshell
import Quickshell.Wayland

pragma ComponentBehavior: Bound

PanelWindow {
    id: root

    visible: true
    color: "transparent"

    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }

    MouseArea {
        anchors.fill: parent

        onClicked: root.visible = false
    }

    Rectangle {
        id: card

        anchors.top: parent.top
        anchors.topMargin: 8
        anchors.horizontalCenter: parent.horizontalCenter

        width: 744
        height: 342
        radius: 14

        color: "#2D2A2E"

        border.width: 1
        border.color: "#403E41"
    }

    MouseArea { anchors.fill: parent }
}
