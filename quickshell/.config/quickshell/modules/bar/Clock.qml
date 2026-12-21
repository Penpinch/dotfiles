import QtQuick
import QtQuick.Layouts

import qs.services
import qs.config

Rectangle {
    id: root

    implicitWidth: row.implicitWidth + 28
    implicitHeight: row.implicitHeight + 3
    radius: 16

    color: Colors.clockTheme.backgroundColor
    property color textColor: Colors.clockTheme.textColor

    RowLayout {
        id: row

        anchors.centerIn: parent
        spacing: 10

        Text { // Time
            text: ` ${Time.hours}:${Time.minutes} ${Time.period} `
            color: root.textColor
            font.family: "Iosevka"
            font.pixelSize: 12
            font.bold: true
        }

        Rectangle { // Separator
            Layout.preferredWidth: 1
            Layout.preferredHeight: 12

            color: root.textColor
            opacity: 0.4
        }

        Text { // Date
            text: ` ${Time.day}/${Time.month}/${Time.year} `
            color: root.textColor
            font.family: "Iosevka"
            font.pixelSize: 12
            font.bold: true
        }
    }

    MouseArea {
        anchors.fill: parent

        cursorShape: Qt.PointingHandCursor
        onClicked: sliderPanel.toggle()
    }

    SlidePanel { id: sliderPanel }
}
