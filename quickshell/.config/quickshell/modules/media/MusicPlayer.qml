import QtQuick
import QtQuick.Layouts

import qs.services.media

Rectangle {
    anchors.fill: parent
    anchors.margins: 15

    color: "#00000000"

    Timer {
        interval: 500
        repeat: true
        running: MediaService.isPlaying && !progressSlider.pressed

        onTriggered: MediaService.player.positionChanged()
    }

    ColumnLayout {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.leftMargin: 15
        anchors.rightMargin: 15

        spacing: 0
        
        TrackInfo {
            title: MediaService.player?.trackTitle || "Unknown title"
            artist: MediaService.player?.trackArtist || "Unknown artist"
            artUrl: MediaService.player?.trackArtUrl || ""
        }

        TrackSlider {
            id: progressSlider

            Layout.topMargin: 20

            accent: MediaService.accent

            from: 0
            to: {
                const len = MediaService.player?.length
                return (typeof len === "number" && Number.isFinite(len) && len > 0) ? len : 0
            }
            value: MediaService.player?.position ?? 0
            
            onPressedChanged: {
                const m_p = MediaService.player

                if(!pressed && m_p && m_p.canSeek && m_p.positionSupported){ m_p.position = value }
            }
        }
    
        PlaybackControls {
            Layout.topMargin: 12
        }
    }
}
