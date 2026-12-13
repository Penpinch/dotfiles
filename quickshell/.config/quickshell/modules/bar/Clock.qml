import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import qs.services

Button {
    id: clock

    Layout.alignment: Qt.AlignCenter
    Layout.preferredWidth: 75
    Layout.preferredHeight: 20

    property bool isTime: true

    contentItem: Text {
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter

        text: (clock.isTime) ? ` ${Time.hours}:${Time.minutes} ${Time.period} ` : ` ${Time.day}/${Time.month}/${Time.year} `
        font.pixelSize: 11
        font.bold: true

        color: "#B464F5"
    }

    background: Rectangle {
        width: clock.width
        height: clock.height
        radius: 20

        color: (clock.down) ? Qt.darker("#3E0178", 1.2) : "#3E0178"

        Behavior on color { ColorAnimation { duration: 120 } }
    }

    onClicked: {
        isTime = !isTime
    }
}
