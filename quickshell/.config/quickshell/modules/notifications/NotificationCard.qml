import QtQuick
import QtQuick.Layouts

import Quickshell
import Quickshell.Widgets
import Quickshell.Services.Notifications

import qs.services
import qs.config

Rectangle {
    id: card

    required property var n
    readonly property bool hovered: hover.hovered
    readonly property bool critical: n?.urgency === NotificationUrgency.Critical
    readonly property var colors: ["#FF3C3C", "#FF7B3C", "#FFB03C", "#A3EE43", "#3CA3FF", "#7B3CFF"]
    property real t: 0

    readonly property string picture: {
        if(n?.image){ return n.image }

        const icon = n?.appIcon ?? ""

        if(icon.startsWith("/") || icon.startsWith("file:")){ return icon }

        return (icon) ? Quickshell.iconPath(icon, true) : ""
    }

    function edge(i){
        if(critical){ return ["#E6052A", "#E6052A", "#FF3C3C", "#FF3C3C", "#FFB03C", "#FFB03C"][i] }

        const a = Qt.color(colors[i])
        const b = Qt.color(colors[5 - i])

        return Qt.rgba(a.r + (b.r - a.r) * t, a.g + (b.g - a.g) * t, a.b + (b.b - a.b) * t, 1)
    }

    implicitHeight: content.implicitHeight + 22
    radius: 10

    gradient: Gradient {
        orientation: Gradient.Horizontal
        GradientStop { position: 0.0; color: card.edge(0) }
        GradientStop { position: 0.2; color: card.edge(1) }
        GradientStop { position: 0.4; color: card.edge(2) }
        GradientStop { position: 0.6; color: card.edge(3) }
        GradientStop { position: 0.8; color: card.edge(4) }
        GradientStop { position: 1.0; color: card.edge(5) }
    }

    SequentialAnimation on t {
        loops: Animation.Infinite
        running: card.visible && !card.critical

        NumberAnimation { to: 1; duration: 1500 }
        NumberAnimation { to: 0; duration: 1500 }
    }

    Rectangle {
        anchors.fill: parent
        anchors.margins: 1
        radius: card.radius - 1

        color: Colors.notificationsTheme.cardBackgroundColor
    }

    HoverHandler { id: hover }

    MouseArea {
        anchors.fill: parent

        onClicked: {
            const def = card.n.actions.find(a => a.identifier === "default")

            if(def){
                Notifications.panel_open = false
                def.invoke()
            }
        }
    }

    ColumnLayout {
        id: content

        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
            margins: 11 
        }
        spacing: 8

        RowLayout {
            spacing: 10

            ClippingRectangle {
                visible: card.picture !== ""
                Layout.preferredWidth: 64
                Layout.preferredHeight: 64
                Layout.alignment: Qt.AlignTop
                radius: 32

                color: "transparent"

                Image {
                    anchors.fill: parent

                    source: card.picture
                    fillMode: Image.PreserveAspectCrop
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 2

                RowLayout {
                    Text {
                        Layout.fillWidth: true

                        text: card.n?.summary ?? ""
                        textFormat: Text.PlainText
                        elide: Text.ElideRight
                        color: Colors.notificationsTheme.borderColor
                        font {
                            family: "JetBrains Mono" 
                            pixelSize: 16
                            bold: true
                        }
                    }

                    Text {
                        text: (card.n) ? Notifications.ago(card.n) : ""
                        color: Colors.notificationsTheme.textColor
                        font {
                            family: "JetBrains Mono"
                            pixelSize: 12
                        }
                    }

                    PanelButton {
                        implicitWidth: 24
                        implicitHeight: 24
                        radius: 12

                        text: "✕"

                        onClicked: card.n.dismiss()
                    }
                }

                Text {
                    Layout.fillWidth: true

                    text: card.n?.body ?? ""
                    textFormat: Text.StyledText
                    wrapMode: Text.Wrap
                    maximumLineCount: 5
                    elide: Text.ElideRight
                    color: Colors.notificationsTheme.textColor
                    font {
                        family: "JetBrains Mono"
                        pixelSize: 14
                    }
                }
            }
        }

        Flow {
            Layout.fillWidth: true
            spacing: 8

            Repeater {
                model: (card.n) ? card.n.actions.filter(a => a.identifier !== "default") : []

                PanelButton {
                    required property var modelData

                    text: modelData.text

                    onClicked: {
                        Notifications.panel_open = false
                        modelData.invoke()
                    }
                }
            }
        }
    }
}
