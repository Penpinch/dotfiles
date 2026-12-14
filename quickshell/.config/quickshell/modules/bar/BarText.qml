import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    Layout.alignment: Qt.AlignVCenter
    implicitWidth: label.implicitWidth + 14
    implicitHeight: label.implicitHeight + 8
    radius: 16

    color: "transparent"

    property alias text: label.text
    property color textColor: "#FFFFFF"
    property int fontSize: 12

    Text {
        id: label

        anchors.centerIn: parent
        width: Math.min(implicitWidth, root.width - 14)
        elide: Text.ElideRight

        color: root.textColor

        font.family: "Comfortaa"
        font.pixelSize: root.fontSize
        font.bold: true
    }
}
