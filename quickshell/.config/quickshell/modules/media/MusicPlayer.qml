import QtQuick
import QtQuick.Layouts

import Quickshell.Services.Mpris

Rectangle {
    anchors.fill: parent
    anchors.margins: 15

    color: "#00000000"

    QtObject {
        id: media

        readonly property var players: Mpris.players.values
        readonly property MprisPlayer player: players.length > 0 ? players[0] : null
    }

    ColumnLayout {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.leftMargin: 15
        anchors.rightMargin: 15

        spacing: 0
        
        TrackInfo {
            title: media.player?.trackTitle || "Unknown title"
            artist: media.player?.trackArtist || "Unknown artist"
            artUrl: media.player?.trackArtUrl || ""
        }

        TrackSlider {
            Layout.topMargin: 20

            from: 0
            to: {
                const len = media.player?.length
                return (typeof len === "number" && Number.isFinite(len) && len > 0) ? len : 0
            }
            value: {
                const pos = media.player?.position
                return (typeof pos === "number" && Number.isFinite(pos) && pos > 0) ? pos : 0
            }
        }
    
        PlaybackControls {
            Layout.topMargin: 20
        }
    }
}
