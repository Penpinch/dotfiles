import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import qs.config

RowLayout {
    id: row

    property string icon
    property real value: 0
    signal moved(real v)
    spacing: 10

    Text {
        text: row.icon
        color: Colors.notificationsTheme.textColor
        font.pixelSize: 18
    }

    Slider {
        id: slider

        Layout.fillWidth: true
        onMoved: row.moved(value)

        background: Rectangle {
            x: slider.leftPadding
            y: slider.topPadding + (slider.availableHeight - height) / 2
            width: slider.availableWidth
            height: 6
            radius: 3

            color: "#140E1E"

            Rectangle {
                width: slider.visualPosition * parent.width
                height: parent.height
                radius: 3

                color: Colors.notificationsTheme.borderColor
            }
        }

        handle: Rectangle {
            x: slider.leftPadding + slider.visualPosition * (slider.availableWidth - width)
            y: slider.topPadding + (slider.availableHeight - height) / 2
            implicitWidth: 16
            implicitHeight: 16
            radius: 8
    
            color: Colors.notificationsTheme.textColor
        }
    }

    Binding {
        target: slider
        property: "value"
        value: row.value
        when: !slider.pressed
    }
}
