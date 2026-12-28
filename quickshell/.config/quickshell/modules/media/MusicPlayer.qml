import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import qs.services

Rectangle {
    id: root

    color: "#00000000"

    readonly property bool settled: { 
        const view = root.SwipeView.view

        if(!view){ return }

        return root.SwipeView.isCurrentItem && Math.abs(view.contentItem.contentX - root.x) < 1
    }

    Binding {
        target: root.SwipeView.view
        property: "interactive"
        value: !progressSlider.pressed && !trackInfo.sliderPressed && !trackInfo.capturingSwipe
        when: root.SwipeView.view !== null
    }

    Timer {
        interval: 500
        repeat: true
        running: MediaService.isPlaying && !progressSlider.pressed

        onTriggered: MediaService.player.positionChanged()
    }

    ColumnLayout {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        width: 250

        spacing: 0
        
        TrackInfo {
            id: trackInfo

            title: MediaService.player?.trackTitle || "Unknown title"
            artist: MediaService.player?.trackArtist || "Unknown artist"
            artUrl: MediaService.player?.trackArtUrl || ""

            accent: MediaService.accent
            playerCount: MediaService.players.length
            playerIndex: MediaService.playerIndex

            onPlayerSelected: index => MediaService.selectPlayer(index)
            pageSettled: root.settled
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
