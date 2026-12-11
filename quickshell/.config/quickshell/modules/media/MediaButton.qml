import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Button {
    id: button

    Layout.preferredWidth: 40
    Layout.preferredHeight: width
    opacity: enabled ? 1 : 0.4

    contentItem: Text {
        text: button.text
        font.pixelSize: 25
        font.bold: true
        color: "#CDD6F4"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    background: Rectangle {
        width: button.width
        height: button.width
        radius: button.width / 2
        color: (button.down) ? "#51504E" : ((button.hovered) ? "#363535" : "#292628")

        Behavior on color { ColorAnimation { duration: 120 } }
    }

    HoverHandler { cursorShape: Qt.PointingHandCursor }
}
