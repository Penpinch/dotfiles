import QtQuick
import QtQuick.Controls

import Quickshell
import Quickshell.Wayland

pragma ComponentBehavior: Bound

PanelWindow {
    id: root

    function toggle(){ visible = !visible }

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

        MouseArea { anchors.fill: parent }

        Item {
            id: keys

            anchors.fill: parent
            anchors.margins: 12
            focus: true

            Keys.onEscapePressed: root.visible = false

            Item {
                id: header

                width: parent.width
                height: 32

                Text {
                    id: back

                    anchors.verticalCenter: parent.verticalCenter
            
                    text: "‹ Back"
                    color: "#AB9DF2"
                    font.family: "Rubik"
                    font.pixelSize: 15

                    MouseArea {
                        anchors.fill: parent
                        anchors.margins: -6

                        cursorShape: Qt.PointingHandCursor
                        // onClicked: // go backward
                    }
                }

                Text {
                    anchors.centerIn: parent
                    horizontalAlignment: Text.AlignHCenter

                    width: 500
                    elide: Text.ElideMiddle

                    text: "Wallpapers" // + root
                    color: "#FCFCFC"
                    font .family: "Rubik"
                    font.pixelSize: 16
                    font.bold: true
                }

                SwipeView {
                    id: swipe

                    anchors.top: header.bottom
                    anchors.topMargin: 12

                    width: parent.width
                    height: 274

                    clip: true


                }



            }
        }       
    }

    MouseArea { anchors.fill: parent }
}
