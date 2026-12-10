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
        readonly property MprisPlayer player: players.find(p => p.isPlaying) ??players[0] ?? null
        readonly property bool isPlaying: player?.isPlaying ?? false
    }

    Timer {
        interval: 500
        repeat: true
        running: media.isPlaying && !progressSlider.pressed

        onTriggered: media.player.positionChanged()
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
            id: progressSlider

            Layout.topMargin: 20

            from: 0
            to: {
                const len = media.player?.length
                return (typeof len === "number" && Number.isFinite(len) && len > 0) ? len : 0
            }
            value: media.player?.position ?? 0
            
            onPressedChanged: {
                const m_p = media.player

                if(!pressed && m_p && m_p.canSeek && m_p.positionSupported){ m_p.position = value }
            }
        }
    
        PlaybackControls {
            Layout.topMargin: 20
        }
    }
}
