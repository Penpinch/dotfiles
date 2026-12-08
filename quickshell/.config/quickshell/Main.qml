import QtQuick
import Quickshell
import "modules/media"

FloatingWindow {
    visible: true
    implicitWidth: 400
    implicitHeight: 250

    minimumSize: Qt.size(350, 400)
    maximumSize: Qt.size(350, 400)

    title: "Quickshell Tests"

    color: "#1e1e2e"

    MusicPlayer {
        anchors.fill: parent
    }
}
