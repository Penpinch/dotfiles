import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects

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

    property color accent: "#575757"

    background: RowLayout {
        id: track

        x: progressBar.leftPadding
        y: progressBar.topPadding + (progressBar.availableHeight / 2) - (height / 2)

        width: progressBar.availableWidth
        height: 5
        spacing: 0

        readonly property real gap: 6
        readonly property real handle_x: progressBar.visualPosition * (width - progressBar.handle.width)
        readonly property real left_width: handle_x + progressBar.handle.width / 2
        readonly property real right_start: Math.min(width, handle_x + progressBar.handle.width + gap)

        Rectangle {
            Layout.preferredWidth: track.left_width
            Layout.fillHeight: true
            radius: 5

            color: progressBar.accent
        }

        Item {
            Layout.preferredWidth: track.right_start - track.left_width
            Layout.fillHeight: true
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: 5

            color: "#575757"
        }
    }    

    handle: Item {
        x: progressBar.leftPadding + progressBar.visualPosition * (progressBar.availableWidth - width)
        y: progressBar.topPadding + (progressBar.availableHeight / 2) - (height / 2)

        width: 20
        height: width

        Rectangle {
            id: pos_circle
        
            anchors.fill: parent
            radius: width / 2     

            color: progressBar.accent
            border.color: Qt.darker(progressBar.accent, 1.4)
            border.width: 2
            visible: false
        }

        MultiEffect {
            source: pos_circle
            anchors.fill: pos_circle
            shadowEnabled: true
            shadowColor: Qt.lighter(progressBar.accent, 1.5)
            shadowBlur: 0.6
            shadowScale: 1.2
            shadowHorizontalOffset: 0
            shadowVerticalOffset: 0
        }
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
