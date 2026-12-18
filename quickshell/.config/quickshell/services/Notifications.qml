pragma Singleton

import QtQuick

import Quickshell
import Quickshell.Services.Notifications

Singleton {
    id: root

    property bool dnd: false
    property bool panel_open: false
    property var popups: []
    property var times: ({})
    property date now: new Date()
    readonly property var history: [...server.trackedNotifications.values].reverse()

    Timer {
        interval: 30000
        running: true
        repeat: true

        onTriggered: root.now = new Date()
    }

    function ago(n){
        const t = times[n.id]
        const min = (t) ? Math.floor((now - t) / 60000) : 0

        if(min < 1){ return "ahora" }

        return (min < 60) ? min + " min" : Math.floor(min / 60) + " h"
    }

    function hidePopup(n){ popups = popups.filter(x => x !== n) }

    function clearAll(){
        for(const n of [...server.trackedNotifications.values]){ n.dismiss() }
    }

    NotificationServer {
        id: server

        keepOnReload: true
        actionsSupported: true
        bodyMarkupSupported: true
        imageSupported: true
        persistenceSupported: true

        onNotification: n => {
            n.tracked = true
            root.times[n.id] = new Date()
            n.closed.connect(() => root.hidePopup(n))

            const critical = n.urgency === NotificationUrgency.Critical

            if(!n.lastGeneration && !root.panel_open && (!root.dnd || critical)){ root.popups = [n, ...root.popups] }
        }
    }
}
