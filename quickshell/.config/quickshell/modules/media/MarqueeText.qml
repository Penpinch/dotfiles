import QtQuick

Item {
    id: root

    property alias text: label.text
    property alias color: label.color
    property alias font: label.font
    property real speed: 40

    implicitHeight: label.implicitHeight
    clip: true

    function restart(){
        animation.stop()

        if(label.implicitWidth > width){ animation.start() }
        else { label.x = (width - label.implicitWidth) / 2 }
    }

    onWidthChanged: Qt.callLater(restart)
    Component.onCompleted: Qt.callLater(restart)

    Text {
        id: label

        textFormat: Text.PlainText

        onTextChanged: Qt.callLater(root.restart)
        onImplicitWidthChanged: Qt.callLater(root.restart)
    }

    NumberAnimation {
        id: animation

        target:label
        property: "x"

        from: root.width
        to: -label.implicitWidth

        duration: (root.width + label.implicitWidth) / root.speed * 1000
        loops: Animation.Infinite
    }
}
