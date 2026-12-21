pragma Singleton

import QtQuick
import Quickshell

Singleton {
    id: root

    property string name: "mainPalette"

    readonly property var palettes: ({
        mainPalette: mainPalette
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
    readonly property var wallpaperPickerTheme: current.wallpaperPickerTheme

    function setPalette(new_name){ if(palettes[new_name]){ name = new_name } }

    MainPalette { id: mainPalette }
}
