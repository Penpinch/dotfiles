pragma Singleton

import Quickshell
import QtQuick

Singleton {
    id: root

    readonly property string day: Qt.formatDateTime(clock.date, "d")
    readonly property string month: Qt.formatDateTime(clock.date, "MM")
    readonly property string year: Qt.formatDateTime(clock.date, "yyyy")
    readonly property string hours: { 
        const h = clock.date.getHours() % 12

        return String((h === 0) ? 12 : h).padStart(2, "0")
    }
    readonly property string minutes: Qt.formatDateTime(clock.date, "mm")
    readonly property string period: (clock.date.getHours() < 12) ? "AM" : "PM"

    SystemClock {
        id: clock

        precision: SystemClock.Minutes
    }
}
