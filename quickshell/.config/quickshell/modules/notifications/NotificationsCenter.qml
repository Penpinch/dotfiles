import QtQuick
import QtQuick.Layouts

import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Services.Pipewire

import qs.services
import qs.config

pragma ComponentBehavior: Bound

PanelWindow {
    id: window

    property bool wifi: false
    property bool choose_record: false
    property real brightness: 0
    readonly property var sink: Pipewire.defaultAudioSink

    visible: Notifications.panel_open

    anchors { top: true; bottom: true; left: true; right: true }

    color: "transparent"

    WlrLayershell.layer: WlrLayer.Top
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.OnDemand

    onVisibleChanged: {
        if(!visible){ return }

        choose_record = false
        Notifications.popups = []
        wifiRead.running = true
        lightRead.running = true
    }

    IpcHandler {
        target: "panel"

        function toggle(): void { Notifications.panel_open = !Notifications.panel_open }
    }

    PwObjectTracker { objects: [Pipewire.defaultAudioSink] }

    Process {
        id: wifiRead

        command: ["nmcli", "radio", "wifi"]
        environment: ({ LC_ALL: "C" })
        stdout: StdioCollector { onStreamFinished: window.wifi = text.trim() === "enabled" }
    }

    Process {
        id: lightRead

        command: ["brightnessctl", "-m"]
        stdout: StdioCollector { onStreamFinished: window.brightness = parseInt(text.split(",")[3]) / 100 || 0 }
    }

    MouseArea {
        anchors.fill: parent

        onClicked: Notifications.panel_open = false
    }

    Rectangle {
        anchors { 
            top: parent.top
            bottom: parent.bottom
            right: parent.right 
        }

        width: 390

        color:  Colors.notificationsTheme.panelBackgroundColor
        border.color: Colors.notificationsTheme.borderColor
        topLeftRadius: 16
        bottomLeftRadius: 16
        focus: true

        Keys.onEscapePressed: Notifications.panel_open = false

        MouseArea { anchors.fill: parent }

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 12
            spacing: 10

            SectionCard {
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    PanelButton {
                        Layout.fillWidth: true

                        text: (Recorder.recording) ? "󰓛" : "󰕧"
                        checked: Recorder.recording

                        onClicked: {
                            if(Recorder.recording){ Recorder.stop() }
                            else { window.choose_record = !window.choose_record }
                        }
                    }

                    PanelButton {
                        Layout.fillWidth: true

                        text: (checked) ? "󰝟" : "󰕾"
                        checked: window.sink?.audio?.muted ?? false

                        onClicked: { if(window.sink?.audio){ window.sink.audio.muted = !window.sink.audio.muted } }
                    }

                    PanelButton {
                        Layout.fillWidth: true

                        text: (window.wifi) ? "󰖩" : "󰤭"
                        checked: window.wifi

                        onClicked: {
                            window.wifi = !window.wifi
                            Quickshell.execDetached(["nmcli", "radio", "wifi", (window.wifi) ? "on" : "off"])
                        }
                    }
                }

                RowLayout {
                    Layout.fillWidth: true

                    visible: window.choose_record && !Recorder.recording
                    spacing: 10

                    PanelButton {
                        Layout.fillWidth: true

                        text: "Full Screen"

                        onClicked: Recorder.start(false)
                    }

                    PanelButton {
                        Layout.fillWidth: true

                        text: "Area"

                        onClicked: Recorder.start(true)
                    }
                }
            }

            SectionCard {
                SliderRow {
                    Layout.fillWidth: true

                    icon: "󰕾"
                    value: window.sink?.audio?.volume ?? 0

                    onMoved: v => { if (window.sink?.audio){ window.sink.audio.volume = v } }
                }

                SliderRow {
                    Layout.fillWidth: true

                    icon: "󰃟"
                    value: window.brightness

                    onMoved: v => {
                        window.brightness = v
                        Quickshell.execDetached(["brightnessctl", "set", Math.max(1, Math.round(v * 100)) + "%"])
                    }
                }
            }

            SectionCard {
                Layout.fillHeight: true

                RowLayout {
                    Layout.fillWidth: true

                    Text {
                        Layout.fillWidth: true

                        text: "Notifications"
                        color: Colors.notificationsTheme.borderColor

                        font {
                            family: "JetBrains Mono"
                            pixelSize: 16
                            bold: true
                        }
                    }

                    PanelButton {
                        text: "Clear All"

                        onClicked: Notifications.clearAll()
                    }
                }

                Item {
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    ListView {
                        id: list

                        anchors.fill: parent
                        spacing: 8

                        clip: true
                        model: ScriptModel { values: Notifications.history }

                        delegate: NotificationCard {
                            required property var modelData

                            n: modelData
                            width: list.width
                        }
                    }

                    Text {
                        anchors.centerIn: parent

                        visible: list.count === 0

                        text: "No Notifications"
                        color: Colors.notificationsTheme.textColor
                        opacity: 0.5

                        font {
                            family: "JetBrains Mono"
                            pixelSize: 14
                        }
                    }
                }

                PanelButton {
                    Layout.fillWidth: true

                    text: "Do Not Disturb: " + ((Notifications.dnd) ? "ON" : "OFF")
                    checked: Notifications.dnd

                    onClicked: Notifications.dnd = !Notifications.dnd
                }
            }
        }
    }
}
