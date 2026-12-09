import QtQuick
import QtQuick.Layouts

Rectangle {
    id: image

    Layout.alignment: Qt.AlignHCenter
    Layout.preferredWidth: 250
    Layout.preferredHeight: 250
    radius: 30

    color: "#245CB3"

    property string title: ""
    property string artist: ""
    property url artUrl: ""

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        Item { Layout.fillHeight: true }

        Text {
            Layout.alignment: Qt.AlignHCenter

            // -- usl --
            text: "Here will be the song image"
            color: "#CDD6F4"
            font.pixelSize: 15
        }

        Item { Layout.fillHeight: true }

        Text {
            Layout.alignment: Qt.AlignHCenter

            text: image.title
            color: "#CDD6F4"
            font.pixelSize: 15
        }

        Text {
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: 2
            Layout.bottomMargin: 15

            text: image.artist
            color: "#CDD6F4"
            font.pixelSize: 10
        }
    }
}
