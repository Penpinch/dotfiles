import QtQuick

import qs.config

Rectangle {
    id: root

    implicitWidth: content.implicitWidth + 28
    implicitHeight: content.implicitHeight + 3
    radius: 16

    color: Colors.clockTheme.backgroundColor
    property color textColor: Colors.clockTheme.textColor

    border.color: Colors.clockTheme.borderColor
    border.width: 1

    opacity: (sliderPanel.visible) ? 0 : 1

    ClockContent {
        id: content

        anchors.centerIn: parent
        textColor: root.textColor
    }

    MouseArea {
        anchors.fill: parent

        cursorShape: Qt.PointingHandCursor
        onClicked: sliderPanel.toggle()
    }

    SlidePanel {
        id: sliderPanel
    
        anchor_item: root
    }
}
