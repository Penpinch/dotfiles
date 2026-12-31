pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

import "palettes/"

Singleton {
    id: root

    property alias name: saved.name

    FileView {
        path: Quickshell.env("HOME") + "/.cache/quickshell-palette.json"
        blockLoading: true

        onAdapterUpdated: writeAdapter()

        JsonAdapter {
            id: saved

            property string name: "mainPalette"
        }
    }

    readonly property var palettes: ({
        mainPalette: mainPalette,
        nordPalette: nordPalette,
        tokyoNightPalette: tokyoNightPalette,
        crimsonPalette: crimsonPalette
    })

    readonly property PaletteBase current: palettes[name] ?? mainPalette

    readonly property var trackTheme: current.trackTheme
    readonly property var currentPageTheme: current.currentPageTheme
    readonly property var clockTheme: current.clockTheme
    readonly property var notificationsTheme: current.notificationsTheme
    readonly property var genericBarTextTheme: current.genericBarTextTheme
    readonly property var wifiTheme: current.wifiTheme
    readonly property var batteryTheme: current.batteryTheme
    readonly property var popupWindowTheme: current.popupWindowTheme
    readonly property var sliderTheme: current.sliderTheme
    readonly property var calendarTheme: current.calendarTheme
    readonly property var pickersTheme: current.pickersTheme

    function setPalette(new_name){ if(palettes[new_name]){ name = new_name } }

    MainPalette { id: mainPalette }
    NordPalette { id: nordPalette }
    TokyoNight { id: tokyoNightPalette }
    CrimsonPalette { id: crimsonPalette }
}
