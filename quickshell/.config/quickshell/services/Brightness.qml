pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property int percent: 0
    property bool available: false

    function change(up){
        setter.command = ["brightnessctl", "-c", "backlight", "set", (up) ? "5%+" : "5%-"]
        setter.running = true
    }

    Process {
        id: reader

        command: ["brightnessctl", "-c", "backlight", "-m"]

        stdout: StdioCollector {
            onStreamFinished: {
                const f = text.trim().split(",")

                if(f.length >= 4){
                    root.percent = parseInt(f[3])
                    root.available = true
                }
            }
        }
    }

    Process {
        id: setter

        onExited: reader.running = true
    }

    Timer {
        interval: 2000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: reader.running = true
    }
}
