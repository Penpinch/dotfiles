import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

RowLayout {
    Layout.alignment: Qt.AlignHCenter
    spacing: 15    

    Button {
        id: last_song_button

        Layout.preferredWidth: 40
        Layout.preferredHeight: width

        text: "<-"

        contentItem: Text {
            text: last_song_button.text
            font.pixelSize: 13
            font.bold: true
            color: "#CDD6F4"
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }

        background: Rectangle {
            width: last_song_button.width
            height: last_song_button.width
            radius: last_song_button.width / 2
            color: (last_song_button.down) ? "#51504E" : ((last_song_button.hovered) ? "#363535" : "#1D1B1C")

            Behavior on color { ColorAnimation { duration: 120 } }
        }

        HoverHandler { cursorShape: Qt.PointingHandCursor }
    }

    Button {
        id: pause_resume_button

        Layout.preferredWidth: 40
        Layout.preferredHeight: width

        text: "||"

        contentItem: Text {
            text: pause_resume_button.text
            font.pixelSize: 13
            font.bold: true
            color: "#CDD6F4"
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }

        background: Rectangle {
            width: pause_resume_button.width
            height: pause_resume_button.width
            radius: pause_resume_button.width / 2
            color: (pause_resume_button.down) ? "#51504E" : ((pause_resume_button.hovered) ? "#363535" : "#1D1B1C")

            Behavior on color { ColorAnimation { duration: 120 } }
        }

        HoverHandler { cursorShape: Qt.PointingHandCursor }
    }

    Button {
        id: next_song_button

        Layout.preferredWidth: 40
        Layout.preferredHeight: width

        text: "->"

        contentItem: Text {
            text: next_song_button.text
            font.pixelSize: 13
            font.bold: true
            color: "#CDD6F4"
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }

        background: Rectangle {
            width: next_song_button.width
            height: next_song_button.width
            radius: next_song_button.width / 2
            color: (next_song_button.down) ? "#51504E" : ((next_song_button.hovered) ? "#363535" : "#1D1B1C")

            Behavior on color { ColorAnimation { duration: 120 } }
        }

        HoverHandler { cursorShape: Qt.PointingHandCursor }
    }

}
