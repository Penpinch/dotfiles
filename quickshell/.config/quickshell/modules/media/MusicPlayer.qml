import QtQuick
import QtQuick.Controls

Rectangle {
    anchors.fill: parent
    anchors.margins: 20

    color: "#1e1e2e"

    Column {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: 20
        anchors.rightMargin: 20
        spacing: 30

        Rectangle {
            id: image
            anchors.horizontalCenter: parent.horizontalCenter
            
            width: 230
            height: width
            radius: 30

            color: "#245CB3"

            Text {
                anchors.centerIn: image
 
                text: "Here will be the song image"
                color: "#CDD6F4"
                font.pixelSize: 15
            }

            Text {
                anchors.horizontalCenter: image.horizontalCenter
                anchors.bottom: image.bottom
                anchors.bottomMargin: 30

                text: "Song title"
                color: "#CDD6F4"
                font.pixelSize: 15
            }

            Text {
                anchors.horizontalCenter: image.horizontalCenter
                anchors.bottom: image.bottom
                anchors.bottomMargin: 15

                text: "Author"
                color: "#CDD6F4"
                font.pixelSize: 10
            }
        }

        TrackSlider {
            from: 0        
            to: 208
            value: 37
        }

        Text {
            text: "3:28 / 3:28"
            color: "#a6adc8"
        }

        // Row {
        //     Button {
        //         id: last_song
        //
        //         width: 50
        //         height: 40
        //         anchors.left: parent.left
        //         anchors.verticalCenter: parent.verticalCenter
        //
        //         text: "<-"
        //
        //         contentItem: Text {
        //             text: last_song.text
        //             font.pixelSize: 13
        //             font.bold: true
        //             color: "#CDD6F4"
        //             horizontalAlignment: Text.AlignHCenter
        //             verticalAlignment: Text.AlignVCenter
        //             elide: Text.ElideRight
        //         }
        //
        //         background: Rectangle {
        //             width: last_song.width
        //             height: last_song.height
        //             radius: 12
        //             color: (last_song.down) ? "#6857B3" : ((last_song.hovered) ? "#45475A" : "#313244")
        //             border.color: (last_song.down || last_song.hovered) ? "#6857B3" : "#45475A"
        //             border.width: 2
        //
        //             Behavior on color { ColorAnimation { duration: 120 } }
        //         }
        //
        //         HoverHandler { cursorShape: Qt.PointingHandCursor }
        //     }
        // }


    }
}
