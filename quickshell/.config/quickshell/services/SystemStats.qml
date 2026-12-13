pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property int cpu: 0
    property int ram: 0
    property real _prevTotal: 0
    property real _prevIdle: 0

    Process {
        id: proc

        command: ["sh", "-c", "head -n1 /proc/stat; grep -E '^(MemTotal|MemAvailable):' /proc/meminfo"]

        stdout: StdioCollector {
            onStreamFinished: {
                const lines = text.trim().split("\n")
                const f = lines[0].trim().split(/\s+/).slice(1).map(Number)
                const idle = f[3] + f[4]
                const total = f.slice(0, 8).reduce((a, b) => a + b, 0)
                const dTotal = total - root._prevTotal
                const dIdle = idle - root._prevIdle

                if(root._prevTotal > 0 && dTotal > 0){ root.cpu = Math.round((1 - dIdle / dTotal) * 100) }
                root._prevTotal = total
                root._prevIdle = idle

                let memTotal = 0
                let memAvailable = 0
                for(const l of lines.slice(1)){
                    const p = l.split(/\s+/)

                    if(p[0] === "MemTotal:"){ memTotal = Number(p[1]) }
                    else if(p[0] === "MemAvailable:"){ memAvailable = Number(p[1]) }
                }
                if(memTotal > 0){ root.ram = Math.round((1 - memAvailable / memTotal) * 100) }
            }
        }
    }

    Timer {
        interval: 3000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: proc.running = true
    }
}
