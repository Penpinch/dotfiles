pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property string kind: "none"
    property string ssid: ""
    property int signal: 0

    Process {
        id: proc

        command: ["sh", "-c", "nmcli -t -f TYPE,STATE dev; echo '---'; nmcli -t -f IN-USE,SSID,SIGNAL dev wifi list --rescan no 2>/dev/null"]

        stdout: StdioCollector {
            onStreamFinished: {
                const parts = text.split("---\n")
                const devs = parts[0].trim().split("\n")
                const wifi = (parts[1] ?? "").split("\n")

                if(devs.some(l => l.startsWith("ethernet:connected"))){ root.kind = "ethernet" }
                else if(devs.some(l => l.startsWith("wifi:connected"))){ root.kind = "wifi" }
                else{ root.kind = "none" }

                let ssid = "", signal = 0

                for(const l of wifi){
                    if(!l.startsWith("*:")){ continue }

                    const rest = l.slice(2)
                    const i = rest.lastIndexOf(":")

                    ssid = rest.slice(0, i).replace(/\\:/g, ":")
                    signal = Number(rest.slice(i + 1)) || 0
                    break
                }
                root.ssid = ssid
                root.signal = signal
            }
        }
    }

    Timer {
        interval: 5000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: proc.running = true
    }
}
