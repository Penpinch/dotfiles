import QtQuick
import QtQuick.Controls

import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Widgets

pragma ComponentBehavior: Bound

PanelWindow {
    id: root

    readonly property string root_dir: Quickshell.env("HOME") + "/Wallpapers"
    readonly property string thumb_dir: Quickshell.env("HOME") + "/.cache/wallpaper-thumbs"
    property string current_dir: root_dir
    property var entries: []
    readonly property int per_page: 6
    readonly property int page_count: Math.max(1, Math.ceil(entries.length / per_page))

    function toggle(){ visible = !visible }

    function refresh(){
        lister.running = false;
        lister.command = ["find", "-L", current_dir, "-mindepth", "1", "-maxdepth", "1", "-not", "-name", ".*", "-printf", "%y\t%f\n"]
        lister.running = true
    }

    function open_dir(dir){
        entries = []
        current_dir = dir
        refresh()
    }

    function goUp(){ if(current_dir !== root_dir){ open_dir(current_dir.substring(0, current_dir.lastIndexOf("/"))) } }

    function parse(output){
        const list = []

        for(const line of output.split("\n")){
            if(!line){ continue }

            const tab = line.indexOf("\t")
            const name = line.substring(tab + 1)
            const isDir = line.substring(0, tab) === "d"
            const isVideo = /\.(mp4|mkv|webm|mov)$/i.test(name)
            const isImage = /\.(png|jpe?g|webp|gif|bmp)$/i.test(name)

            if(isDir || isVideo || isImage){ 
                list.push({ 
                    name: name, 
                    path: current_dir + "/" + name, 
                    isDir: isDir, 
                    isVideo: isVideo 
                }) 
            }
        }

        list.sort((a, b) => (b.isDir - a.isDir) || a.name.localeCompare(b.name, undefined, { numeric: true }))
        entries = list
        swipe.currentIndex = 0
    }


    function fileUrl(path){ return "file://" + path.split("/").map(encodeURIComponent).join("/") }

    function apply(entry){
        const script = (entry.isVideo) ? 'pkill -x mpvpaper; exec mpvpaper -o "loop no-audio hwdec=vaapi panscan=1.0" "*" "$1"' 
        : 'pkill -x mpvpaper; exec awww img "$1" --transition-type random --transition-duration 1'

        Quickshell.execDetached(["sh", "-c", script, "sh", entry.path])
        visible = false
    }

    visible: false

    color: "transparent"
    property color backgroundColor: "#000000"
    property color folderbackgroundColor: Qt.lighter(backgroundColor, 1.44)
    property color borderColor: "#FFFFFF"
    property color textColor: "#FFFFFF"

    exclusiveZone: 0
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

    anchors { top: true; bottom: true; left: true; right: true }

    onVisibleChanged: {
        if(visible){
            refresh()
            keys.forceActiveFocus()
        }
    }

    IpcHandler {
        target: "wallpapers"

        function toggle(): void { root.toggle() }
    }

    Process {
        id: lister

        stdout: StdioCollector { onStreamFinished: root.parse(text) }
    }

    MouseArea {
        anchors.fill: parent

        onClicked: root.visible = false
    }

    Rectangle {
        id: card

        anchors.top: parent.top
        anchors.topMargin: 8
        anchors.horizontalCenter: parent.horizontalCenter

        width: 744
        height: 342
        radius: 14

        color: root.backgroundColor

        border.width: 1
        border.color: root.folderbackgroundColor

        MouseArea { anchors.fill: parent }

        Item {
            id: keys

            anchors.fill: parent
            anchors.margins: 12
            focus: true

            Keys.onEscapePressed: root.visible = false
            Keys.onLeftPressed: swipe.decrementCurrentIndex()
            Keys.onRightPressed: swipe.incrementCurrentIndex()
            Keys.onPressed: event => {
                if(event.key === Qt.Key_Backspace){
                    root.goUp()
                    event.accepted = true
                }
            }

            Item {
                id: header

                width: parent.width
                height: 32

                Text {
                    id: back

                    visible: root.current_dir !== root.root_dir
                    anchors.verticalCenter: parent.verticalCenter
            
                    text: "‹ Back"
                    color: root.borderColor
                    font.family: "Rubik"
                    font.pixelSize: 15

                    MouseArea {
                        anchors.fill: parent
                        anchors.margins: -6

                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.goUp()
                    }
                }

                Text {
                    anchors.centerIn: parent
                    horizontalAlignment: Text.AlignHCenter

                    width: 500
                    elide: Text.ElideMiddle

                    text: "Wallpapers" + root.current_dir.substring(root.root_dir.length)
                    color: root.textColor
                    font .family: "Rubik"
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

                                    required property var modelData
                                    readonly property string thumb_path: root.thumb_dir + "/" + Qt.md5(modelData.path) + ".jpg"
                                    property string video_thumb: ""

                                    width: 232
                                    height: 131
                                    radius: 10

                                    color: root.folderbackgroundColor
                                    border.width: (hover.containsMouse) ? 3 : 0
                                    border.color: root.borderColor

                                    Process {
                                        running: tile.modelData.isVideo
                                        command: ["sh", "-c", '[ -f "$2" ] && exit 0; mkdir -p "${2%/*}"; t="$2.$$.jpg"; ' +
                                            'for s in 1 0; do ffmpeg -loglevel error -y -ss $s -i "$1" -frames:v 1 -vf scale=480:-2 "$t"; ' +
                                            '[ -s "$t" ] && break; done; mv "$t" "$2"', "sh", tile.modelData.path, tile.thumb_path]

                                        onExited: code => { if(code === 0){ tile.video_thumb = root.fileUrl(tile.thumb_path) } }
                                    }

                                    Image {
                                        anchors.fill: parent
                                        source: (tile.modelData.isDir) ? "" : ((tile.modelData.isVideo) ? tile.video_thumb : root.fileUrl(tile.modelData.path))
                                        sourceSize.width: 480

                                        fillMode: Image.PreserveAspectCrop
                                        asynchronous: true
                                    }

                                    Text {
                                        anchors.centerIn: parent
                                        anchors.verticalCenterOffset: -10

                                        visible: tile.modelData.isDir

                                        text: "📁"
                                        font.pixelSize: 40
                                    }

                                     Rectangle {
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
                                            text: ((tile.modelData.isVideo) ? "▶ " : "") + tile.modelData.name
                                            color: root.textColor
                                            font.family: "Rubik"
                                            font.pixelSize: 12
                                        }
                                    }

                                    MouseArea {
                                        id: hover

                                        anchors.fill: parent

                                        hoverEnabled: true
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: {
                                            if(tile.modelData.isDir){ root.open_dir(tile.modelData.path) }
                                            else { root.apply(tile.modelData) }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            
            MouseArea {
                property int delta: 0

                anchors.fill: swipe

                acceptedButtons: Qt.NoButton
                onWheel: wheel => {
                    delta += wheel.angleDelta.y || wheel.angleDelta.x

                    if(Math.abs(delta) < 120){ return }
                    if(delta < 0){ swipe.incrementCurrentIndex() }
                    else { swipe.decrementCurrentIndex() }
                    delta = 0
                }
            }
        }       
    }
}
