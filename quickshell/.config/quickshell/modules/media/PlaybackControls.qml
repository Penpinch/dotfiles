import QtQuick
import QtQuick.Layouts

import qs.services.media

RowLayout {
    Layout.alignment: Qt.AlignHCenter
    spacing: 15    

    MediaButton {
        text: "⏮"
        enabled: MediaService.player?.canGoPrevious ?? false
        onClicked: MediaService.player.previous()
    }

    MediaButton {
        text: (MediaService.isPlaying) ? "⏸" : "⏵" 
        enabled: MediaService.player?.canTogglePlaying ?? false
        onClicked: MediaService.player.togglePlaying()
    }

    MediaButton {
        text: "⏭"
        enabled: MediaService.player?.canGoNext ?? false
        onClicked: MediaService.player.next()
    }
}
