import QtQuick
import QtQuick.Controls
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
    property color accent: "#CDD6F4"
    property int playerCount: 0
    property int playerIndex: 0
    readonly property bool sliderPressed: playerSlider.pressed
    property bool pageSettled: true
    property bool swipeReady: false
    readonly property bool capturingSwipe: swipeReady && playerCount > 1 && artHover.hovered

    signal playerSelected(int index)

    onPageSettledChanged: {
        swipeReady = false
        gestureEnd.restart()
    }

    Component.onCompleted: gestureEnd.start()

    HoverHandler { id: artHover }

    WheelHandler {
        id: swipeHandler

        acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
        target: null
        enabled: image.playerCount > 1

        blocking: image.swipeReady

        property real accumulated: 0
        property bool locked: false

        onWheel: event => {
            gestureEnd.restart()
            if(!image.swipeReady || locked){ return }

            const dx = event.angleDelta.x
            const dy = event.angleDelta.y

            accumulated += Math.abs(dx) > (Math.abs(dy)) ? dx : dy

            if(Math.abs(accumulated) < 120){ return }

            const step = (accumulated < 0) ? 1 : -1
            const next = Math.max(0, Math.min(image.playerCount - 1, image.playerIndex + step))

            if(next !== image.playerIndex){ image.playerSelected(next) }

            locked = true
        }
    }

    Timer {
        id: gestureEnd
        interval: 200

        onTriggered: {
            swipeHandler.accumulated = 0
            swipeHandler.locked = false
            image.swipeReady = image.pageSettled
        }
    }

    Rectangle {
        id: artMask

        width: image.width
        height: image.height
        radius: image.radius

        visible: false
        layer.enabled: true
        layer.smooth: true
    }

    Image {
        id: coverArt

        anchors.fill: parent
        source: image.artUrl
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        visible: status === Image.Ready

        layer.enabled: true
        layer.effect: MultiEffect {
            maskEnabled: true
            maskSource: artMask
            maskThresholdMin: 0.5
            maskSpreadAtMin: 1.0
        }
    }

    Rectangle {
        anchors.fill: parent
        radius: image.radius

        visible: coverArt.visible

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

        MarqueeText {
            Layout.fillWidth: true
            Layout.leftMargin: 15
            Layout.rightMargin: 15

            text: image.title
            color: "#CDD6F4"
            font.pixelSize:15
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

    Slider {
        id: playerSlider

        anchors.top: parent.top
        anchors.topMargin: 12
        anchors.horizontalCenter: parent.horizontalCenter

        width: 120
        height: 16
        padding: 0

        visible: image.playerCount > 1

        from: 0
        to: Math.max(1, image.playerCount - 1)
        stepSize: 1
        snapMode: Slider.SnapAlways
        value: image.playerIndex

        onMoved: image.playerSelected(Math.round(value))

        background: Rectangle {
            y: (playerSlider.height - height) / 2
            width: playerSlider.width
            height: 6
            radius: 3

            color: Qt.alpha("#000000", 0.6)
        }

        handle: Rectangle {
            x: playerSlider.visualPosition * (playerSlider.availableWidth - width)
            y: (playerSlider.height - height) / 2
            width: playerSlider.availableWidth / Math.max(1, image.playerCount)
            height: 6
            radius: 3

            color: image.accent

            Behavior on x { NumberAnimation { duration: 120 } }
        }
    }
}
