pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.Mpris

Singleton {
    id: root

    readonly property var players: Mpris.players.values
    property MprisPlayer selected: null
    readonly property MprisPlayer player: (players.includes(selected)) ? selected : players.find(p => p.isPlaying) ?? players[0] ?? null
    readonly property int playerIndex: Math.max(0, players.indexOf(player))
    readonly property bool isPlaying: (player) ? player.isPlaying : false

    readonly property color accent: {
        let best = Qt.rgba(0.87, 0.87, 0.87, 1)
        let bestScore = -1
        for(const c of quantizer.colors){
            const score = c.hsvSaturation * c.hsvValue

            if(score > bestScore){
                best = c
                bestScore = score
            }
        }
        return (best.hsvValue < 0.25) ? Qt.rgba(1, 1, 1, 1) : best
    }

    function selectPlayer(index){ selected = players[index] ?? null }

    ColorQuantizer {
        id: quantizer

        source: (root.player) ? root.player.trackArtUrl : ""
        depth: 3
        rescaleSize: 64
    }
}
