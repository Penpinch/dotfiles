import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

pragma ComponentBehavior: Bound

Item {
    id: root

    property int viewMonth: new Date().getMonth()
    property int viewYear: new Date().getFullYear()
    readonly property var loc: Qt.locale("es_MX")

    function reset(){
        const now = new Date()

        viewMonth = now.getMonth()
        viewYear = now.getFullYear()
    }

    function shift(delta){
        let m = viewMonth + delta
        let y = viewYear

        if(m < 0){ m = 11; y -= 1 }
        else if(m > 11){ m = 0; y += 1 }

        viewMonth = m
        viewYear = y
    }

    ColumnLayout {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        spacing: 8

        RowLayout {
            Layout.fillWidth: true

            Text {
                text: "‹"
                color: "#B464F5"
                font.pixelSize: 22
                font.bold: true

                Layout.leftMargin: 6

                TapHandler { onTapped: root.shift(-1) }

                HoverHandler { cursorShape: Qt.PointingHandCursor }
            }

            Text {
                Layout.fillWidth: true
                horizontalAlignment: Text.AlignHCenter

                color: "#CDD6F4"
                font.family: "Comfortaa"
                font.pixelSize: 14
                font.bold: true
                text: {
                    const t = root.loc.standaloneMonthName(root.viewMonth) + " " + root.viewYear

                    return t.charAt(0).toUpperCase() + t.slice(1)
                }
            }

            Text {
                text: "›"
                color: "#B464F5"
                font.pixelSize: 22
                font.bold: true

                Layout.rightMargin: 6

                TapHandler { onTapped: root.shift(1) }

                HoverHandler { cursorShape: Qt.PointingHandCursor }
            }
        }

        DayOfWeekRow {
            Layout.fillWidth: true
            locale: root.loc

            delegate: Text {
                required property var model

                horizontalAlignment: Text.AlignHCenter

                text: model.narrowName
                color: "#A6ADC8"
                font.family: "Iosevka"
                font.pixelSize: 12
                font.bold: true
            }
        }

        MonthGrid {
            id: grid

            Layout.fillWidth: true
            Layout.preferredHeight: 6 * 38

            month: root.viewMonth
            year: root.viewYear
            locale: root.loc

            delegate: Item {
                id: cell

                required property var model

                Rectangle {  // Today
                    anchors.centerIn: parent
                    width: 30
                    height: 30
                    radius: 15

                    visible: cell.model.today
                    color: "#3E0178"
                    border.color: "#B464F5"
                }

                Text {
                    anchors.centerIn: parent

                    text: cell.model.day
                    color: (cell.model.today) ? "#FFFFFF" : "#CDD6F4"
                    opacity: (cell.model.month === grid.month) ? 1 : 0.25
                    font.family: "Iosevka"
                    font.pixelSize: 13
                    font.bold: cell.model.today
                }
            }
        }
    }
}
