import QtQuick

import Quickshell
import Quickshell.Wayland
import Quickshell.Services.Notifications

import qs.services

PanelWindow {
    implicitWidth: 400
    implicitHeight: Math.max(1, column.implicitHeight + 12)

    anchors { 
        top: true
        right: true
    }

    visible: Notifications.popups.length > 0

    color: "transparent"

    WlrLayershell.layer: WlrLayer.Overlay

    Column {
        id: column

        anchors {
            left: parent.left
            right: parent.right
            top: parent.top
            margins: 6
        }
        spacing: 8

        Repeater {
            model: ScriptModel { values: Notifications.popups }

            NotificationCard {
                id: popup

                required property var modelData
                n: modelData
                width: column.width

                Timer {
                    interval: popup.n?.urgency === (NotificationUrgency.Low) ? 5000 : 10000
                    running: !popup.critical && !popup.hovered

                    onTriggered: {
                        const n = popup.n

                        Notifications.hidePopup(n)
                        if(n.transient){ n.expire() }
                    }
                }
            }
        }
    }
}
