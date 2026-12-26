import QtQuick
import Quickshell

import "modules/bar"
import "modules/notifications"

ShellRoot {
    PanelWindow {
        visible: true

        implicitHeight: 30

        color: "transparent"

        anchors { top: true; left: true; right: true }

        margins { top: 3; left: 3; right: 3 }

        Bar {}
        NotificationsCenter {}
        NotificationPopups {}
    }
}
