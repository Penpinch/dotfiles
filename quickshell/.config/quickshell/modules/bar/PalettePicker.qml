import QtQuick
import QtQuick.Controls

import Quickshell.Widgets

import qs.config

pragma ComponentBehavior: Bound

Item {
    id: root

    readonly property var entries: Object.keys(Colors.palettes)
    readonly property int per_page: 6
    readonly property int page_count: Math.max(1, Math.ceil(entries.length / per_page))

    signal picked()

    function previous(){ swipe.decrementCurrentIndex() }

    function next(){ swipe.incrementCurrentIndex() }

    function apply(name){
        Colors.setPalette(name)
        picked()
    }

    implicitWidth: 720
    implicitHeight: 318

    property color backgroundColor: "#000000"
    property color tileColor: Qt.lighter(backgroundColor, 1.44)
    property color borderColor: "#FFFFFF"
    property color textColor: "#FFFFFF"

    Item {
        id: header

        width: parent.width
        height: 32

        Text {
            anchors.centerIn: parent

            text: "Themes"
            color: root.textColor
            font.family: "Rubik"
            font.pixelSize: 16
            font.bold: true
        }

        Text {
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter

            text: (swipe.currentIndex + 1) + " / " + root.page_count
            color: root.textColor
            font.family: "Rubik"
            font.pixelSize: 13
        }
    }

    SwipeView {
        id: swipe

        anchors.top: header.bottom
        anchors.topMargin: 12

        width: parent.width
        height: 274

        clip: true

        Repeater {
            model: root.page_count

            Item {
                id: page

                required property int index
                readonly property bool near: Math.abs(index - swipe.currentIndex) <= 1

                Grid {
                    columns: 3
                    spacing: 12

                    Repeater {
                        model: (page.near) ? root.entries.slice(page.index * root.per_page, (page.index + 1) * root.per_page) : []

                        ClippingRectangle {
                            id: tile

                            required property string modelData
                            readonly property var preview: Colors.palettes[modelData].preview

                            width: 232
                            height: 131
                            radius: 10

                            color: root.tileColor
                            border.width: (hover.containsMouse) ? 3 : ((modelData === Colors.name) ? 2 : 0)
                            border.color: root.borderColor

                            Row {
                                width: parent.width
                                height: parent.height - label.height

                                Repeater {
                                    model: 3

                                    Column {
                                        id: column

                                        required property int index

                                        width: parent.width / 3
                                        height: parent.height

                                        Repeater {
                                            model: 3

                                            Rectangle {
                                                required property int index

                                                width: column.width
                                                height: column.height / 3

                                                color: tile.preview?.[column.index]?.[index] ?? "transparent"
                                            }
                                        }
                                    }
                                }
                            }

                            Rectangle {
                                id: label

                                anchors.bottom: parent.bottom

                                width: parent.width
                                height: 24

                                color: Qt.alpha(root.backgroundColor, 0.72)

                                Text {
                                    anchors.fill: parent
                                    anchors.leftMargin: 8
                                    anchors.rightMargin: 8
                                    verticalAlignment: Text.AlignVCenter

                                    elide: Text.ElideMiddle
                                    text: tile.modelData
                                    color: root.textColor
                                    font.family: "Rubik"
                                    font.pixelSize: 12
                                }
                            }

                            MouseArea {
                                id: hover

                                anchors.fill: parent
                                anchors.margins: -tile.border.width

                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: root.apply(tile.modelData)
                            }
                        }
                    }
                }
            }
        }
    }

    MouseArea {
        id: wheelArea

        property int delta: 0
        property bool locked: false

        anchors.fill: swipe
        acceptedButtons: Qt.NoButton

        Timer {
            id: cooldown

            interval: 250
            onTriggered: {
                wheelArea.locked = false
                wheelArea.delta = 0
            }
        }

        onWheel: wheel => {
            cooldown.restart()
            if(locked){ return }

            const x = wheel.angleDelta.x
            const y = wheel.angleDelta.y
            delta += (Math.abs(x) > Math.abs(y)) ? x : y

            if(Math.abs(delta) < 120){ return }

            if(delta < 0){ swipe.incrementCurrentIndex() }
            else { swipe.decrementCurrentIndex() }

            delta = 0
            locked = true
        }
    }
}
