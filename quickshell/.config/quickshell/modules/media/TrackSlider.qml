import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Slider {
    id: progressBar

    property real unit_divisor: 1

    function formatDuration(raw_value){
        let total_seconds = raw_value / unit_divisor

        if(!Number.isFinite(total_seconds) || total_seconds < 0){ total_seconds = 0 }

        const total = Math.floor(total_seconds)
        const h = Math.floor(total / 3600)
        const m = Math.floor((total % 3600) / 60)
        const s = total % 60
        const pad = n => String(n).padStart(2, "0")

        return (h > 0) ? `${ pad(h) }:${ pad(m) }:${ pad(s) }` : `${ pad(m) }:${ pad(s) }`
    }

    Layout.fillWidth: true
    Layout.preferredHeight: 42
    bottomPadding: 18

    from: 0
    to: 0
    value: 0
    enabled: to > 0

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

            color: "#7700C2"
        }
    }

    handle: Rectangle {
        x: progressBar.leftPadding + progressBar.visualPosition * (progressBar.availableWidth - width)
        y: progressBar.topPadding + (progressBar.availableHeight / 2) - (height / 2)

        width: 20
        height: width
        radius: width / 2

        color: "#7700C2"
        border.color: "#53008C"
        border.width: 2
    }

    RowLayout {
        x: progressBar.leftPadding
        y: progressBar.height - implicitHeight
        width: progressBar.availableWidth
        spacing: 50

        Text {
            text: progressBar.formatDuration(progressBar.value)
            color: "#A6ADC8"
        }

        Item { Layout.fillWidth: true }

        Text {
            text: progressBar.formatDuration(progressBar.to)
            color: "#A6ADC8"
        }
    }
}
