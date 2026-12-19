pragma Singleton

import QtQuick
import Quickshell

Singleton {
    readonly property color ccBg: Qt.rgba(20/255, 14/255, 30/255, 0.88)
    readonly property color cardBg: Qt.rgba(26/255, 19/255, 40/255, 0.95)
    readonly property color widgetBg: Qt.rgba(36/255, 28/255, 54/255, 0.9)
    readonly property color hover: Qt.rgba(179/255, 136/255, 255/255, 0.18)
    readonly property color border: "#B388FF"
    readonly property color cardBorder: Qt.rgba(179/255, 136/255, 255/255, 0.35)
    readonly property color accent: "#7E57C2"
    readonly property color text: "#E4D9F7"
    readonly property string font: "JetBrains Mono"
    readonly property int radius: 10
}
