pragma Singleton

import QtQuick

import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire

import qs.services

Singleton {
    id: root

    readonly property bool recording: proc.running
    readonly property bool selecting: slurp.running
    readonly property string dir: Quickshell.env("HOME") + "/Vídeos"
    property string file: ""
    property bool select_area: false

    function start(area){
        if(recording || selecting){ return }

        select_area = area
        Notifications.panel_open = false
        delay.restart()
    }

    function stop(){ proc.signal(2) }

    function record(geometry){
        const stamp = Qt.formatDateTime(new Date(), "yyyyMMdd_HHmmss")
        file = dir + "/recording_" + stamp + ".mp4"
        const sink = Pipewire.defaultAudioSink
        const args = ["wf-recorder", "-f", file]

        if(sink){ args.push("--audio=" + sink.name + ".monitor") }
        if(geometry){ args.push("-g", geometry) }

        Quickshell.execDetached(["mkdir", "-p", dir])
        proc.command = args
        proc.running = true
        notify("Record started", file.split("/").pop())
    }

    function notify(title, body){ Quickshell.execDetached(["notify-send", "-a", "Record", "-i", "video-x-generic", title, body]) }

    Timer {
        id: delay

        interval: 400
        onTriggered: {
            if(root.select_area){ slurp.running = true }
            else { root.record("") }
        }
    }

    Process {
        id: slurp

        command: ["sh", "-c", "exec slurp -b '#00000066' </dev/null"]

        stdout: StdioCollector {
            onStreamFinished: {
                const geometry = text.trim()

                if(geometry){ root.record(geometry) }
            }
        }

        stderr: StdioCollector {
            onStreamFinished: {
                const msg = text.trim()

                if(msg && !/cancel/i.test(msg)){ root.notify("slurp faild", msg) }
            }
        }
    }

    Process {
        id: proc

        onExited: (code, status) => {
            if(code === 0 || code === 130 || code === 2){ root.notify("Record Stopped", "Saved in " + root.dir) }
            else { root.notify("Error while recording", "wf-recorder exited with code " + code) }
        }
    }
}
