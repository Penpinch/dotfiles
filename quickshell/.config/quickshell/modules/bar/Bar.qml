import QtQuick
import QtQuick.Layouts

import Quickshell
import Quickshell.Bluetooth
import Quickshell.Services.UPower

import qs.services
import qs.config
import "../media"
import "../notifications"

Rectangle {
    id: root

    width: parent.width
    height: parent.height
    radius: 25

    color: Colors.current.barBackgroundColor

    Clock { anchors.centerIn: parent }

    PowerMenu {
        id: powerMenu 

        backgroundColor: Colors.popupWindowTheme.backgroundColor
        borderColor: Colors.popupWindowTheme.borderColor
        textColor: Colors.popupWindowTheme.textColor
    }

    WallpaperPicker {
        id:wallpapers

        backgroundColor: Colors.pickersTheme.backgroundColor
        borderColor: Colors.pickersTheme.borderColor
        textColor: Colors.pickersTheme.textColor
    }

    PalettePicker {
        id: palettePicker

        backgroundColor: Colors.pickersTheme.backgroundColor
        borderColor: Colors.pickersTheme.borderColor
        textColor: Colors.pickersTheme.textColor
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.rightMargin: 10
        spacing: 1

        MarqueeText { // Current track
            visible: MediaService.player !== null

            Layout.preferredWidth: 200
            Layout.alignment: Qt.AlignVCenter

            text: (MediaService.player) ? [MediaService.player.trackArtist, MediaService.player.trackTitle].filter(Boolean).join(" - ") : ""
            color: Colors.trackTheme.textColor
        }

        BarText { // Niri current page
            Layout.maximumWidth: 350

            text: Niri.title
            textColor: Colors.currentPageTheme.textColor
        }

        Item { Layout.fillWidth: true }

        PanelButton { // Notifications Panel
            implicitHeight: 23

            text: (Notifications.dnd) ? "󰂛" : "󰂚"
            checked: Notifications.panel_open

            onClicked: Notifications.panel_open = !Notifications.panel_open
        }

        BarText { // Palettes
            text: "🖌"
            textColor: Colors.genericBarTextTheme.textColor
            fontSize: 12

            MouseArea {
                anchors.fill: parent
        
                cursorShape: Qt.PointingHandCursor
                onClicked: palettePicker.toggle()
            }
        }


        BarText { // Wallpapers
            text: "󰋩"
            textColor: Colors.genericBarTextTheme.textColor
            fontSize: 14

            MouseArea {
                anchors.fill: parent
        
                cursorShape: Qt.PointingHandCursor
                onClicked: wallpapers.toggle()
            }
        }

        BarText { // Bluetooth adapter
            id: bluetooth

            readonly property var adapter: Bluetooth.defaultAdapter
            readonly property var connected_devices: (adapter) ? Bluetooth.devices.values.filter(d => d.connected) : []
            readonly property int connected: connected_devices.length

            text: (connected > 0) ? `󰂱 ${connected}` : "󰂯"
            textColor: Colors.genericBarTextTheme.textColor
            fontSize: 14

            MouseArea {
                id: mouse

                anchors.fill: parent

                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: Quickshell.execDetached(["blueman-manager"])
            }

            PopupWindow {
                id: info

                visible: mouse.containsMouse && bluetooth.connected > 0

                anchor.window: bluetooth.QsWindow.window
                anchor.edges: Edges.Bottom
                anchor.gravity: Edges.Bottom
                anchor.rect: {
                    info.visible

                    return bluetooth.mapToItem(null, 0, 0, bluetooth.width, bluetooth.height + 6)
                }

                implicitWidth: list.implicitWidth + 24
                implicitHeight: list.implicitHeight + 16
                color: "transparent"

                Rectangle {
                    anchors.fill: parent
                    radius: 10

                    color: Colors.popupWindowTheme.backgroundColor
                    border.color: "#303030"
                    border.width: 1

                    Column {
                        id: list

                        anchors.centerIn: parent
                        spacing: 4

                        Repeater {
                            model: bluetooth.connected_devices

                            delegate: Text {
                                required property var modelData

                                color: Colors.popupWindowTheme.textColor
                                font.family: "Comfortaa"
                                font.pixelSize: 12
                                font.bold: true
                                text: (modelData.batteryAvailable) ? `${modelData.name}  ${Math.round(modelData.battery * 100)}%` : modelData.name
                            }
                        }
                    }
                }
            }
        }

        BarText { // Wifi
            text: "󰖩"
            textColor: Colors.genericBarTextTheme.textColor
            fontSize: 14

            MouseArea {
                anchors.fill: parent
        
                cursorShape: Qt.PointingHandCursor
                onClicked: Quickshell.execDetached(["kcmshell6", "kcm_networkmanagement"])
            }
        }

        BarText { // Conneccted wifi 
            text: (Network.kind === "wifi") ? `${Network.ssid} (${Network.signal}%) 󰖩` : ((Network.kind === "ethernet") ? "Ethernet 󰈀" : "Disconnected ⚠")
            textColor: Colors.wifiTheme.textColor
        }

        BarText { // Power Profiles
            id: profile

            readonly property string icon: {
                switch(PowerProfiles.profile){
                    case PowerProfile.Performance: return ""
                    case PowerProfile.PowerSaver: return ""
                    default: return ""
                }
            }

            function cycle(){
                const p = PowerProfiles.profile

                if(p === PowerProfile.PowerSaver){ PowerProfiles.profile = PowerProfile.Balanced }
                else if(p === PowerProfile.Balanced && PowerProfiles.hasPerformanceProfile){ PowerProfiles.profile = PowerProfile.Performance }
                else { PowerProfiles.profile = PowerProfile.PowerSaver }
            }

            text: icon
            textColor: Colors.genericBarTextTheme.textColor

            MouseArea {
                anchors.fill: parent

                cursorShape: Qt.PointingHandCursor
                onClicked: profile.cycle()
            }
        }

        BarText { // Brightness
            readonly property var moons: ["🌑", "🌘", "🌗", "🌖", "🌕"]

            visible: Brightness.available
            text: `${Brightness.percent}% ${moons[Math.min(4, Math.floor(Brightness.percent / 20))]}`

            MouseArea {
                anchors.fill: parent
                onWheel: wheel => Brightness.change(wheel.angleDelta.y > 0)
            }
        }

        BarText { // Battery
            id: battery

            readonly property var dev: UPower.displayDevice
            readonly property int pct: Math.round(dev.percentage * 100)
            readonly property bool charging: dev.state === UPowerDeviceState.Charging
            readonly property var icons: ["󰂎", "󰁻", "󰁼", "󰁽", "󰁾", "󰁿", "󰂀", "󰂁", "󰂂", "󰁹"]
            readonly property string remaining_time: {
                const seconds = (charging) ? dev.timeToFull : dev.timeToEmpty
                const hours = Math.floor(seconds / 3600)
                const minutes = Math.floor((seconds % 3600) / 60)

                return (hours > 0) ? `${hours}h ${minutes}m` : `${minutes}m`
            }
            readonly property bool alert: SystemStats.cpu >= 90 || SystemStats.ram >= 90
            property bool is_remaining: false

            visible: dev.isPresent

            text: `${(alert) ? "󰀨 " : ""}${(is_remaining) ? remaining_time : `${pct}%`} ${(charging) ? "󰉁" : icons[Math.min(9, Math.floor(pct / 10))]}`
            textColor: (!charging && pct <= 20) ? Colors.batteryTheme.alertTextColor : Colors.batteryTheme.textColor

            color: (charging) ? "transparent" : ((pct <= 10) ? Colors.batteryTheme.criticalBackgroundColor : ((pct <= 20) ? Colors.batteryTheme.lowBackgroundColor : "transparent"))

            TapHandler { onTapped: parent.is_remaining = !parent.is_remaining }

            HoverHandler {
                id: battertHover

                cursorShape: Qt.PointingHandCursor
            }

            PopupWindow {
                id: batteryInfo

                visible: battertHover.hovered

                anchor.window: battery.QsWindow.window
                anchor.edges: Edges.Bottom
                anchor.gravity: Edges.Bottom
                anchor.rect: {
                    batteryInfo.visible

                    return battery.mapToItem(null, 0, 0, battery.width, battery.height + 6)
                }

                implicitHeight: 50

                color: "transparent"
                surfaceFormat.opaque: false

                Rectangle {
                    anchors.fill: parent
                    radius: 10

                    color: Colors.popupWindowTheme.backgroundColor
                    border.color: Colors.popupWindowTheme.borderColor
                    border.width: 1

                    Column {
                        id: stats

                        anchors.centerIn: parent
                        spacing: 4

                        Text {
                            text: `CPU  ${SystemStats.cpu}%`
                            color: (SystemStats.cpu >= 90) ? Colors.popupWindowTheme.criticalTextColor : Colors.popupWindowTheme.textColor
                            font.family: "Comfortaa"
                            font.pixelSize: 12
                            font.bold: true
                        }

                        Text {
                            text: `RAM  ${SystemStats.ram}%`
                            color: (SystemStats.ram >= 90) ? Colors.popupWindowTheme.criticalTextColor : Colors.popupWindowTheme.textColor
                            font.family: "Comfortaa"
                            font.pixelSize: 12
                            font.bold: true
                        }
                    }
                }
            }
        }

        BarText { // Power menu
            text: "⏻"
            fontSize: 20

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: powerMenu.toggle() 
            }
        }
    }
}
