import QtQuick
import QtQuick.Layouts

import Quickshell
import Quickshell.Bluetooth
import Quickshell.Services.UPower

import qs.services
import "../media"

Rectangle {
    id: root

    width: parent.width
    height: parent.height
    radius: 25

    color: "#80000000"

    Clock { anchors.centerIn: parent }

    PowerMenu { id: powerMenu }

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
            color: "#FF6188"
        }

        BarText { // Niri current page
            Layout.maximumWidth: 350

            text: Niri.title
            textColor: "#A9DC76"
        }

        Item { Layout.fillWidth: true }

        BarText { // Bluetooth adapter
            readonly property var adapter: Bluetooth.defaultAdapter
            readonly property int connected : (adapter) ? Bluetooth.devices.values.filter(d => d.connected).length : 0

            visible: true
            text: (parent.connected > 0) ? `󰂱 ${parent.connected}` : "󰂯"
            textColor: "#AB9DF2"
            fontSize: 14

            MouseArea {
                anchors.fill: parent

                cursorShape: Qt.PointingHandCursor
                onClicked: Quickshell.execDetached(["blueman-manager"])
            }
        }

        BarText { // Wifi
            text: "󰖩"
            textColor: "#AB9DF2"
            fontSize: 14

            MouseArea {
                anchors.fill: parent
        
                cursorShape: Qt.PointingHandCursor
                onClicked: Quickshell.execDetached(["kcmshell6", "kcm_networkmanagement"])
            }
        }

        BarText { // Conneccted wifi 
            text: (Network.kind === "wifi") ? `${Network.ssid} (${Network.signal}%) 󰖩` : ((Network.kind === "ethernet") ? "Ethernet 󰈀" : "Disconnected ⚠")
            textColor: "#FFD866"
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
            textColor: "#AB9DF2"

            MouseArea {
                anchors.fill: parent

                cursorShape: Qt.PointingHandCursor
                onClicked: profile.cycle()
            }
        }

        BarText { // CPU
            readonly property int usage: SystemStats.cpu
            
            text: `${usage}% ${(usage >= 75) ? "󰀨" : ""}`
            textColor: (usage >= 90) ? "#000000" : "#FF6188"
            color: (usage >= 90) ? "#FF6188" : "transparent"
        }

        BarText { // RAM
            readonly property int usage: SystemStats.ram

            text: `${usage}% ${(usage >= 75) ? "󰀧" : "󰘚"}`
            textColor: (usage >= 90) ? "#000000" : "#FF6188"
            color: (usage >= 90) ? "#FF6188" : "transparent"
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
            readonly property var dev: UPower.displayDevice
            readonly property int pct: Math.round(dev.percentage * 100)
            readonly property bool charging: dev.state === UPowerDeviceState.Charging
            readonly property var icons: ["󰂎", "󰁻", "󰁼", "󰁽", "󰁾", "󰁿", "󰂀", "󰂁", "󰂂", "󰁹"]
            readonly property string remiaining_time: {
                const seconds = (charging) ? dev.timeToFull : dev.timeToEmpty
                const hours = Math.floor(seconds / 3600)
                const minutes = Math.floor((seconds % 3600) / 60)

                return (hours > 0) ? `${hours}h ${minutes}m` : `${minutes}m`
            }
            property bool is_remaining: false

            visible: dev.isPresent

            text: `${(is_remaining) ? remiaining_time : `${pct}%`} ${(charging) ? "󰉁" : icons[Math.min(9, Math.floor(pct / 10))]}`
            textColor: (!charging && pct <= 20) ? "#000000" : "#FF6188"

            color: (charging) ? "transparent" : ((pct <= 10) ? "#FF6188" : ((pct <= 20) ? "#B3FC9867" : "transparent"))

            TapHandler { onTapped: parent.is_remaining = !parent.is_remaining }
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
