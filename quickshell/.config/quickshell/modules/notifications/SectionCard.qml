import QtQuick
import QtQuick.Layouts

import qs.config

Rectangle {
    id: card

    default property alias content: column.data
    property int padding: 10
    property int spacing: 10

    Layout.fillWidth: true
    implicitHeight: column.implicitHeight + padding * 2
    radius: 14

    color: Colors.notificationsTheme.widgetBackgroundColor
    border.color: Colors.notificationsTheme.cardBorderColor

    Behavior on implicitHeight { NumberAnimation { duration: 120; easing.type: Easing.OutCubic } }

    ColumnLayout {
        id: column

        anchors {
            fill: parent
            margins: card.padding
        }

        spacing: card.spacing
    }
}
