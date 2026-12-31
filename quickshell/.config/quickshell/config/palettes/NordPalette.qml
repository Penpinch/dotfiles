import QtQuick
import ".."

PaletteBase {
    id: root

    preview: [
        ["#2E3440", "#3B4252", "#434C5E"],
        ["#5E81AC", "#81A1C1", "#88C0D0"],
        ["#D8DEE9", "#E5E9F0", "#ECEFF4"]
    ]

    barBackgroundColor: Qt.alpha("#2E3440", 0.5)

    trackTheme.textColor: "#D8DEF9"
    
    currentPageTheme.textColor: "#88C0D0"

    clockTheme {
        backgroundColor: "#3B4252"
        borderColor: "#D8DEF9"
        textColor: "#D8DEF9"
    }

    notificationsTheme {
        panelBackgroundColor: Qt.alpha("#2E3440", 0.8)
        widgetBackgroundColor: Qt.alpha("#3B4252", 0.9)
        borderColor: "#434C5E"
        hoveredColor: Qt.alpha("#434C5E", 0.7)
        accent: "#5E81AC"
        textColor: "#D8DEE9"
        cardBackgroundColor: Qt.alpha("#4C566A", 0.95)
        cardBorderColor: Qt.alpha("#434C5E", 0.35)
        gradientColors: ["#B48EAD", "#5E81AC", "#81A1C1", "#88C0D0", "#8FBCBB", "#ECEFF4"]
    }

    genericBarTextTheme.textColor: "#81A1C1"

    wifiTheme.textColor: "#D8DEF9"

    batteryTheme {
        textColor: "#D8DEF9"
        alertTextColor: root.barBackgroundColor
        lowBackgroundColor: Qt.alpha("#EBCB8B", 0.7)
        criticalBackgroundColor: "#BF616A"
    }
    
    popupWindowTheme {
        textColor: "#E5E9F0"
        criticalTextColor: "#BF616A"
        backgroundColor: Qt.alpha("#3B4252", 0.9)
        borderColor: "#D8DEF9"
    }

    sliderTheme {
        backgroundColor: Qt.alpha("#2E3440", 0.9)
        borderColor: "#D8DEF9"
        indicatorsColor: "#5E81AC"
    }

    calendarTheme {
        dayNamesColor: "#B8DEE9"
        todayBackgroundColor: "#81A1C1"
        todayBorderColor: "#5E81AC"
        textColor: "#E5E9F0"
    }

    pickersTheme {
        textColor: "#E5E9F0"
        backgroundColor: "#3B4252"
        borderColor: "#D8DEF9"
    }
}
