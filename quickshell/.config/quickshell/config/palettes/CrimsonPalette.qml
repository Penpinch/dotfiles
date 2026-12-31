import QtQuick
import ".."

PaletteBase {
    id: root

    preview: [
        ["#100808", "#200B0E", "#3B0D16"],
        ["#750F20", "#B5122B", "#E51B3E"],
        ["#FF304F", "#FF5268", "#FF8A50"]
    ]

    barBackgroundColor: Qt.alpha("#100808", 0.92)

    trackTheme.textColor: "#FF304F"

    currentPageTheme.textColor: "#FF5268"

    clockTheme {
        backgroundColor: "#3B0D16"
        borderColor: "#750F20"
        textColor: "#FF5268"
    }

    notificationsTheme {
        panelBackgroundColor: Qt.alpha("#100808", 0.96)
        widgetBackgroundColor: Qt.alpha("#200B0E", 0.95)
        borderColor: "#B5122B"
        hoveredColor: Qt.alpha("#FF304F", 0.14)
        accent: "#E51B3E"
        textColor: "#FCEBED"
        cardBackgroundColor: Qt.alpha("#200B0E", 0.98)
        cardBorderColor: Qt.alpha("#B5122B", 0.5)
        gradientColors: ["#5C1428", "#8C1B38", "#C2254B", "#E83B60", "#F45178", "#FF7090"]
    }

    genericBarTextTheme.textColor: "#FF5268"

    wifiTheme.textColor: "#FF8A50"

    batteryTheme {
        textColor: "#FF304F"
        alertTextColor: "#100808"
        lowBackgroundColor: Qt.alpha("#B5122B", 0.8)
        criticalBackgroundColor: "#FF304F"
    }

    popupWindowTheme {
        textColor: "#FCEBED"
        criticalTextColor: "#FF304F"
        backgroundColor: Qt.alpha("#100808", 0.96)
        borderColor: "#4A1720"
    }

    sliderTheme {
        backgroundColor: Qt.alpha("#100808", 0.95)
        borderColor: "#E51B3E"
        indicatorsColor: "#FF304F"
    }

    calendarTheme {
        dayNamesColor: "#B58B91"
        todayBackgroundColor: "#750F20"
        todayBorderColor: "#FF304F"
        textColor: "#FCEBED"
    }

    pickersTheme {
        textColor: "#FCEBED"
        backgroundColor: "#200B0E"
        borderColor: "#B5122B"
    }
}
