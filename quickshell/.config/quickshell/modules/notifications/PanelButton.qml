import QtQuick

import qs.config

Rectangle {
    id: button

    property alias text: label.text
    property bool checked: false
    signal clicked()

    implicitWidth: label.implicitWidth + 24
    implicitHeight: 34
    radius: 10

    border.color: Colors.notificationsTheme.borderColor
    color: (checked) ? Colors.notificationsTheme.accent : ((area.containsMouse) ? Colors.notificationsTheme.hoveredColor : Colors.notificationsTheme.cardBackgroundColor)

    Text {
        id: label

        anchors.centerIn: parent

        color: Colors.notificationsTheme.textColor
        font.family: "JetBrains Mono"
        font.pixelSize: 14
    }

    MouseArea {
        id: area

        anchors.fill: parent

        hoverEnabled: true
        onClicked: button.clicked()
    }
}
