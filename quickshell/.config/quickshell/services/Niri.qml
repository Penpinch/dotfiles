pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property string title: ""

    Process {
        id: events

        running: true
        command: ["niri", "msg", "--json", "event-stream"]

        stdout: SplitParser {
            onRead: line => {
                if(/WindowFocusChanged|WindowOpenedOrChanged|WindowClosed|WindowsChanged|WorkspaceActivated/.test(line)){ debounce.restart() }
            }
        }

        onExited: reconnect.start()
    }

    Timer { 
        id: reconnect

        interval: 2000
        onTriggered: events.running = true 
    }

    Timer { 
        id: debounce
        
        interval: 50
        onTriggered: query.running = true 
    }

    Process {
        id: query

        command: ["niri", "msg", "--json", "focused-window"]

        stdout: StdioCollector {
            onStreamFinished: {
                try { root.title = JSON.parse(text)?.title ?? "" }
                catch (e){ root.title = "" }
            }
        }
    }
}
