import QtQuick
import Quickshell
import "modules/media"

FloatingWindow {
    visible: true
    implicitWidth: 320
    implicitHeight: 400

    minimumSize: Qt.size(320, 400)
    maximumSize: Qt.size(320, 400)

    title: "Quickshell Tests"

    color: "#141414"

    MusicPlayer {
        anchors.fill: parent
    }
}
