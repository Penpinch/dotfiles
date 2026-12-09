import QtQuick
import QtQuick.Layouts

Rectangle {
    anchors.fill: parent
    anchors.margins: 15

    color: "#00000000"

    ColumnLayout {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.leftMargin: 15
        anchors.rightMargin: 15

        spacing: 0

        TrackInfo {
            title: "Die For You"
            artist: "From Ashes to New"
            artUrl: ""
        }

        TrackSlider {
            Layout.topMargin: 20

            from: 0        
            to: 208
            value: 37
        }
    
        Text {
            Layout.topMargin: 10

            text: "3:28 / 3:28"
            color: "#a6adc8"
        }

        PlaybackControls {
            Layout.topMargin: 20
        }

    }
}
