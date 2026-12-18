import QtQuick

import qs.config

Rectangle {
    id: button

    property alias text: label.text
    property bool checked: false
    signal clicked()

    implicitWidth: label.implicitWidth + 24
    implicitHeight: 34
    radius: NotificationTheme.radius

    border.color: NotificationTheme.border
    color: (checked) ? NotificationTheme.accent : ((area.containsMouse) ? NotificationTheme.hover : NotificationTheme.cardBg)

    Text {
        id: label

        anchors.centerIn: parent

        color: NotificationTheme.text
        font.family: NotificationTheme.font
        font.pixelSize: 14
    }

    MouseArea {
        id: area

        anchors.fill: parent

        hoverEnabled: true
        onClicked: button.clicked()
    }
}
