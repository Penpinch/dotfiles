import QtQuick
import QtQuick.Layouts

import Quickshell
import Quickshell.Wayland

pragma ComponentBehavior: Bound

PanelWindow {
    id: menu

    visible: false

    function toggle(){ visible = !visible }

    function run(command){
        visible = false
        Quickshell.execDetached(command)
    }

    readonly property var actions: [
        { label: "Apagar", icon: "⏻ ", command: ["systemctl", "poweroff"] },
        { label: "Reiniciar", icon: " ", command: ["systemctl", "reboot"] },
        { label: "Suspender", icon: "⏾ ", command: ["systemctl", "suspend"] },
        { label: "Hibernar", icon: "❄ ", command: ["systemctl", "hibernate"] }
    ]

    anchors { top: true; bottom: true; left: true; right: true }

    exclusionMode: ExclusionMode.Ignore

    color: "transparent"
    property color backgroundColor: "transparent"
    property color borderColor: "transparent"
    property color textColor: "#FFFFFF"

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "power-menu"
    WlrLayershell.keyboardFocus: (visible) ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

    Item {
        anchors.fill: parent

        focus: true
        Keys.onEscapePressed: menu.visible = false

        MouseArea {
            anchors.fill: parent

            onClicked: menu.visible = false
        }

        Rectangle {
            id: card

            anchors.top: parent.top
            anchors.right: parent.right
            anchors.topMargin: 40
            anchors.rightMargin: 6

            width: 170
            height: column.implicitHeight + 16
            radius: 16

            color: Qt.alpha(menu.backgroundColor, 0.9)
            border.color: menu.borderColor
            border.width: 1

            MouseArea { anchors.fill: parent }

            ColumnLayout {
                id: column

                anchors.fill: parent
                anchors.margins: 8
                spacing: 2

                Repeater {
                    model: menu.actions

                    delegate: Rectangle {
                        id: entry

                        required property var modelData

                        Layout.fillWidth: true
                        implicitHeight: 34
                        radius: 10

                        color: (hover.hovered) ? menu.borderColor : "transparent"

                        Behavior on color { ColorAnimation { duration: 100 } }

                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 12
                            spacing: 10

                            Text {
                                text: entry.modelData.icon
                                color: entry.modelData.color ?? menu.textColor
                                font.pixelSize: 14
                            }

                            Text {
                                Layout.fillWidth: true

                                text: entry.modelData.label
                                color: menu.textColor
                                font.family: "Comfortaa"
                                font.pixelSize: 12
                                font.bold: true
                            }
                        }

                        HoverHandler {
                            id: hover

                            cursorShape: Qt.PointingHandCursor
                        }

                        TapHandler { onTapped: menu.run(entry.modelData.command) }
                    }
                }
            }
        }
    }
}
