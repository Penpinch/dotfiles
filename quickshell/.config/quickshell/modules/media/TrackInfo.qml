import QtQuick
import QtQuick.Layouts
import QtQuick.Effects

pragma ComponentBehavior: Bound

Rectangle {
    id: image

    Layout.alignment: Qt.AlignHCenter
    Layout.preferredWidth: 250
    Layout.preferredHeight: 250
    radius: 30

    color: "#4D4D4F"

    property string title: ""
    property string artist: ""
    property string artUrl: ""

    Rectangle {
        id: art_mask

        width: image.width
        height: image.height
        radius: image.radius

        visible: false
        layer.enabled: true
        layer.smooth: true
    }

    Image {
        id: cover_art

        anchors.fill: parent
        source: image.artUrl
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        visible: status === Image.Ready

        layer.enabled: true
        layer.effect: MultiEffect {
            maskEnabled: true
            maskSource: art_mask
            maskThresholdMin: 0.5
            maskSpreadAtMin: 1.0
        }
    }

    Rectangle {
        anchors.fill: parent
        radius: image.radius

        visible: cover_art.visible

        gradient: Gradient {
            GradientStop { 
                position: 0.45
                color: "#00000000"
            }
            GradientStop {
                position: 1.0
                color: "#D9000000"
            }
        }
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        Item { Layout.fillHeight: true }

        Text {
            Layout.alignment: Qt.AlignHCenter
            Layout.maximumWidth: image.width - 30
            elide: Text.ElideRight

            text: image.title
            color: "#CDD6F4"
            font.pixelSize: 15
        }

        Text {
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: 2
            Layout.bottomMargin: 15
            Layout.maximumWidth: image.width - 30
            elide: Text.ElideRight

            text: image.artist
            color: "#CDD6F4"
            font.pixelSize: 10
        }
    }
}
