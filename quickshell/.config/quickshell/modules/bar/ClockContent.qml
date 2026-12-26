import QtQuick
import QtQuick.Layouts

import qs.services

RowLayout {
    id: row

    property color textColor

    spacing: 10

    Text { // Time
        text: ` ${Time.hours}:${Time.minutes} ${Time.period} `
        color: row.textColor
        font.family: "Iosevka"
        font.pixelSize: 12
        font.bold: true
    }

    Rectangle { // Separator
        Layout.preferredWidth: 1
        Layout.preferredHeight: 12

        color: row.textColor
        opacity: 0.4
    }

    Text { // Date
        text: ` ${Time.day}/${Time.month}/${Time.year} `
        color: row.textColor
        font.family: "Iosevka"
        font.pixelSize: 12
        font.bold: true
    }
}
