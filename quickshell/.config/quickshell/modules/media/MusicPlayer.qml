import QtQuick
// import QtQuick.Controls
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

        Rectangle {
            id: image
            Layout.alignment: Qt.AlignHCenter
            Layout.preferredWidth: 250
            Layout.preferredHeight: 250
            radius: 30

            color: "#245CB3"

            ColumnLayout {
                anchors.fill: parent
                spacing: 0

                Item { Layout.fillHeight: true }

                Text {
                    Layout.alignment: Qt.AlignHCenter

                    text: "Here will be the song image"
                    color: "#CDD6F4"
                    font.pixelSize: 15
                }

                Item { Layout.fillHeight: true }

                Text {
                    Layout.alignment: Qt.AlignHCenter

                    text: "Song title"
                    color: "#CDD6F4"
                    font.pixelSize: 15
                }

                Text {
                    Layout.alignment: Qt.AlignHCenter
                    Layout.topMargin: 2
                    Layout.bottomMargin: 15

                    text: "Author"
                    color: "#CDD6F4"
                    font.pixelSize: 10
                }
            }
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
