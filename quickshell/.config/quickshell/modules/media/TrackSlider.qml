import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Slider {
    id: progressBar

    Layout.fillWidth: true
    Layout.preferredHeight: 5

    from: 0
    to: 100
    value: 50

    background: Rectangle {
        x: progressBar.leftPadding
        y: progressBar.topPadding + (progressBar.availableHeight / 2) - (height / 2)

        width: progressBar.availableWidth
        height: 5
        radius: 5

        color: "#575757"

        Rectangle {
            width: progressBar.visualPosition * parent.width
            height: parent.height
            radius: parent.radius

            color: "#4D4FE3"
        }
    }

    handle: Rectangle {
        x: progressBar.leftPadding + progressBar.visualPosition * (progressBar.availableWidth - width)
        y: progressBar.topPadding + (progressBar.availableHeight / 2) - (height / 2)

        width: 20
        height: width
        radius: width / 2

        color: "#2443BD"
        border.color: "#142B8F"
        border.width: 2
    }
}
