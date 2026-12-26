import QtQuick
import QtQuick.Controls

import Quickshell
import Quickshell.Io
import Quickshell.Wayland

import qs.config
import "../media"

pragma ComponentBehavior: Bound

PanelWindow {
    id: root

    property bool open: false
    property real progress: (open) ? 1 : 0
    visible: open || progress > 0

    Behavior on progress { NumberAnimation { duration: 320; easing.type: Easing.InOutCubic } }

    property string page: "calendar"
    readonly property bool expanded: page !== "calendar"

    property Item anchor_item
    property real offset_x: 0
    property real offset_y: 0
    property rect tab: Qt.rect(0, 0, 0, 0)

    readonly property real neck: 10

    property real panel_width: (expanded) ? 744 : 320
    property real panel_height: (expanded) ? 382 : 450

    Behavior on panel_width {
        enabled: root.open
        NumberAnimation { duration: 300; easing.type: Easing.InOutCubic }
    }

    Behavior on panel_height {
        enabled: root.open
        NumberAnimation { duration: 300; easing.type: Easing.InOutCubic }
    }

    function mix(a, b){ return a + (b - a) * progress }

    function toggle(){ open = !open }

    function openPage(name){
        if(open && page === name){ open = false; return }

        page = name
        open = true
    }

    function switchPage(name){ page = (page === name) ? "calendar" : name }

    onOpenChanged: {
        if(!open){ return }

        const p = anchor_item.mapToItem(null, 0, 0)

        tab = Qt.rect(p.x + offset_x, p.y + offset_y, anchor_item.width, anchor_item.height)
        view.currentIndex = 1
        calendarPage.reset()
    }

    onVisibleChanged: { if(!visible){ page = "calendar"} }

    IpcHandler {
        target: "wallpapers"

        function toggle(): void { root.openPage("wallpapers") }
    }

    IpcHandler {
        target: "palettes"

        function toggle(): void { root.openPage("palettes") }
    }

    anchors { top: true; bottom: true; left: true; right: true }

    exclusionMode: ExclusionMode.Ignore

    color: "transparent"
    property color backgroundColor: Colors.sliderTheme.backgroundColor
    property color borderColor: Colors.sliderTheme.borderColor
    property color currentPageColor: Colors.sliderTheme.indicatorsColor

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "swipeview-popup"
    WlrLayershell.keyboardFocus: (open) ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

    component HeaderButton: Button {
        id: button

        implicitHeight: 28
        implicitWidth: height
        leftPadding: 12
        rightPadding: 12

        focusPolicy: Qt.NoFocus

        contentItem: Text {
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter

            text: button.text
            color: Colors.calendarTheme.textColor
            font.pixelSize: 12
        }

        background: Rectangle {
            radius: width / 2
            color: (button.hovered) ? Colors.sliderTheme.borderColor : "transparent"
            border.color: Colors.sliderTheme.borderColor
            border.width: 1
        }
    }

    Item {
        anchors.fill: parent
        focus: true

        Keys.onEscapePressed: root.open = false
        Keys.onLeftPressed: {
            if(!root.expanded){ view.decrementCurrentIndex() }
            else if(picker.item){ picker.item.previous() }
        }
        Keys.onRightPressed: {
            if(!root.expanded){ view.incrementCurrentIndex() }
            else if(picker.item){ picker.item.next() }
        }
        Keys.onPressed: event => {
            if(event.key === Qt.Key_Backspace && root.page === "wallpapers" && picker.item){
                picker.item.goUp()
                event.accepted = true
            }
        }

        MouseArea {
            anchors.fill: parent

            onClicked: root.open = false
        }

        Canvas {
            id: shape

            anchors.fill: parent

            property color topColor: Colors.clockTheme.backgroundColor
            property color bottomColor: root.backgroundColor
            property color topBorder: Colors.clockTheme.borderColor
            property color bottomBorder: root.borderColor

            property var redraw: [card.x, card.y, card.width, card.height, root.tab, topColor, bottomColor, topBorder, bottomBorder]
            onRedrawChanged: requestPaint()

            onPaint: {
                const ctx = getContext("2d")
                ctx.reset()

                const tx = root.tab.x + 0.5, ty = root.tab.y + 0.5
                const tr = root.tab.x + root.tab.width - 0.5
                const bx = card.x + 0.5, by = card.y
                const br = card.x + card.width - 0.5, bb = card.y + card.height - 0.5
                const half = Math.max(0, (bb - by) / 2)

                const t = Math.min(16, root.tab.height / 2)
                const r = Math.min(16, half)
                const fl = Math.max(0, Math.min(root.neck, by - ty - t, tx - bx))
                const fr = Math.max(0, Math.min(root.neck, by - ty - t, br - tr))
                const rl = Math.max(0, Math.min(16, half, tx - bx - fl))
                const rr = Math.max(0, Math.min(16, half, br - tr - fr))

                ctx.beginPath()
                ctx.moveTo(tx, ty + t)
                ctx.arcTo(tx, ty, tx + t, ty, t)
                ctx.lineTo(tr - t, ty)
                ctx.arcTo(tr, ty, tr, ty + t, t)
                ctx.lineTo(tr, by - fr)
                ctx.arcTo(tr, by, tr + fr, by, fr)
                ctx.lineTo(br - rr, by)
                ctx.arcTo(br, by, br, by + rr, rr)
                ctx.arcTo(br, bb, bx, bb, r)
                ctx.arcTo(bx, bb, bx, by, r)
                ctx.arcTo(bx, by, tx, by, rl)
                ctx.lineTo(tx - fl, by)
                ctx.arcTo(tx, by, tx, by - fl, fl)
                ctx.closePath()

                const fill = ctx.createLinearGradient(0, ty, 0, by + 110)
                fill.addColorStop(0, topColor)
                fill.addColorStop(1, bottomColor)
                ctx.fillStyle = fill
                ctx.fill()

                const line = ctx.createLinearGradient(0, ty, 0, by + 110)
                line.addColorStop(0, topBorder)
                line.addColorStop(1, bottomBorder)
                ctx.strokeStyle = line
                ctx.lineWidth = 1
                ctx.stroke()
            }
        }

        Item {
            x: root.tab.x
            y: root.tab.y
            width: root.tab.width
            height: root.tab.height

            ClockContent {
                anchors.centerIn: parent

                textColor: Colors.clockTheme.textColor
            }

            MouseArea {
                anchors.fill: parent

                cursorShape: Qt.PointingHandCursor
                onClicked: root.open = false
            }
        }

        Item {
            id: card

            readonly property real finalX: Math.max(8, Math.min(root.tab.x + root.tab.width / 2 - root.panel_width / 2, parent.width - root.panel_width - 8))

            x: root.mix(root.tab.x, finalX)
            y: root.tab.y + root.tab.height + root.neck * root.progress
            width: root.mix(root.tab.width, root.panel_width)
            height: root.panel_height * root.progress
            opacity: root.progress
            clip: true

            MouseArea { anchors.fill: parent }

            Item {
                id: header

                readonly property bool shown: root.expanded || view.currentItem === calendarPage

                anchors { 
                    top: parent.top
                    left: parent.left
                    right: parent.right
                    margins: 8
                }

                height: (shown) ? 32 : 0
                opacity: (shown) ? 1 : 0
                visible: opacity > 0
                clip: true

                Behavior on height { NumberAnimation { duration: 200; easing.type: Easing.OutCubic } }
                Behavior on opacity { NumberAnimation { duration: 200 } }

                Row {
                    anchors.right: parent.right

                    spacing: 8

                    HeaderButton {
                        text: (root.page === "palettes") ? "🗓" : "🖌"

                        onClicked: root.switchPage("palettes")
                    }
    
                    HeaderButton {
                        text: (root.page === "wallpapers") ? "🗓" : "󰋩"

                        onClicked: root.switchPage("wallpapers")
                    }
                }
            }

            SwipeView {
                id: view

                clip: true

                anchors.top: header.bottom
                anchors.topMargin: header.height / 4
                anchors.horizontalCenter: parent.horizontalCenter

                width: 296
                height: 450 - y - 39

                opacity: (root.expanded) ? 0 : 1
                visible: opacity > 0
                enabled: !root.expanded

                Behavior on opacity {
                    enabled: root.open
                    NumberAnimation { duration: 200 }
                }

                currentIndex: 1

                MusicPlayer {}

                CalendarPage {
                    id: calendarPage

                    daysRowColor: Colors.calendarTheme.dayNamesColor
                    dayBackgroundColor: Colors.calendarTheme.todayBackgroundColor
                    dayBorderColor: Colors.calendarTheme.todayBorderColor
                    textColor: Colors.calendarTheme.textColor
                }

                // Item {} // Other thing
            }

            Loader {
                id: picker

                anchors.top: header.bottom
                anchors.topMargin: 8
                anchors.horizontalCenter: parent.horizontalCenter

                width: 720
                height: 318

                active: root.visible && root.expanded
                sourceComponent: (root.page === "wallpapers") ? wallpaperPicker : palettePicker
            }

            Component {
                id: wallpaperPicker

                WallpaperPicker {
                    backgroundColor: Colors.pickersTheme.backgroundColor
                    borderColor: Colors.pickersTheme.borderColor
                    textColor: Colors.pickersTheme.textColor
                }
            }

            Component {
                id: palettePicker

                PalettePicker {
                    backgroundColor: Colors.pickersTheme.backgroundColor
                    borderColor: Colors.pickersTheme.borderColor
                    textColor: Colors.pickersTheme.textColor
                }
            }

            PageIndicator {
                id: dots

                anchors.bottom: parent.bottom
                anchors.bottomMargin: 8
                anchors.horizontalCenter: parent.horizontalCenter

                visible: !root.expanded

                count: view.count
                currentIndex: view.currentIndex

                delegate: Rectangle {
                    required property int index

                    implicitWidth: 7
                    implicitHeight: 7
                    radius: 4

                    color: (index === dots.currentIndex) ? root.currentPageColor : "#555555"
                }
            }
        }
    }
}
