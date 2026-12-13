import QtQuick
import QtQuick.Controls

import Quickshell
import Quickshell.Wayland

import "../media"

PanelWindow {
    id: popup

    visible: false

    function toggle(){ visible = !visible }

    onVisibleChanged: { 
        if(!visible){ return } 
    
        view.currentIndex = 1
        calendarPage.reset()
    }

    anchors { 
        top: true
        bottom: true
        left: true
        right: true 
    }

    exclusionMode: ExclusionMode.Ignore
    color: "transparent"

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "swipeview-popup"
    WlrLayershell.keyboardFocus: (visible) ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

    Item {
        anchors.fill: parent
        focus: true

        Keys.onEscapePressed: popup.visible = false
        Keys.onLeftPressed: view.decrementCurrentIndex()
        Keys.onRightPressed: view.incrementCurrentIndex()

        MouseArea {
            anchors.fill: parent

            onClicked: popup.visible = false
        }

        Rectangle {
            id: card

            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 40

            width: 320
            height: 450
            radius: 16

            color: "#E6000000"
            border.color: "#303030"
            border.width: 1

            MouseArea { anchors.fill: parent }

            SwipeView {
                id: view

                clip: true

                anchors {
                    top: parent. top
                    bottom: dots.top
                    left: parent.left
                    right: parent.right
                    margins: 12
                }
            
                currentIndex: 1

                MusicPlayer {}

                CalendarPage { id: calendarPage }

                Item {} // Other thing
            }

            PageIndicator {
                id: dots

                anchors.bottom: parent.bottom
                anchors.bottomMargin: 8
                anchors.horizontalCenter: parent.horizontalCenter

                count: view.count
                currentIndex: view.currentIndex

                delegate: Rectangle {
                    required property int index

                    implicitWidth: 7
                    implicitHeight: 7
                    radius: 4

                    color: (index === dots.currentIndex) ? "#B464F5" : "#555555"
                }
            }
        }
    }
}
