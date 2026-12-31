
import QtQuick
import ".."

PaletteBase {
    id: root

    preview: [
        ["#16161E", "#1A1B2E", "#24283B"],
        ["#5D8CFF", "#00D7FF", "#B66BFF"],
        ["#FF4FD8", "#00E5A8", "#C3F53C"]
    ]

    barBackgroundColor: Qt.alpha("#16161E", 0.85)

    trackTheme.textColor: "#FF4FD8"

    currentPageTheme.textColor: "#00D7FF"

    clockTheme {
        backgroundColor: "#24283B"
        borderColor: "#FF4FD8"
        textColor: "#FF4FD8"
    }

    notificationsTheme {
        panelBackgroundColor: Qt.alpha("#131C2B", 0.8)
        widgetBackgroundColor: Qt.alpha("#172638", 0.7)
        borderColor: "#00D7FF"
        hoveredColor: Qt.alpha("#00D7FF", 0.18)
        accent: "#00D7FF"
        textColor: "#DDF9FF"
        cardBackgroundColor: "#1C3045"
        cardBorderColor: Qt.alpha("#00D7FF", 0.8)
        gradientColors: ["#5D8CFF", "#00D7FF", "#00E5A8", "#C3F53C", "#FF5277", "#FF4FD8"]
    }

    genericBarTextTheme.textColor: "#B66BFF"

    wifiTheme.textColor: "#00D7FF"

    batteryTheme {
        textColor: "#29E6FF"
        alertTextColor: "#16161E"
        lowBackgroundColor: "#FFB547"
        criticalBackgroundColor: "#FF5277"
    }

    popupWindowTheme {
        textColor: "#F2F4FF"
        criticalTextColor: "#FF5277"
        backgroundColor: Qt.alpha("#1A1B2E", 0.98)
        borderColor: "#5D8CFF"
    }

    sliderTheme {
        backgroundColor: Qt.alpha("#1A1B2E", 0.8)
        borderColor: "#5D8CFF"
        indicatorsColor: "#00D7FF"
    }

    calendarTheme {
        dayNamesColor: "#00D7FF"
        todayBackgroundColor: "#24283D"
        todayBorderColor: "#5D8CFF"
        textColor: "#F2F4FF"
    }

    pickersTheme {
        textColor: "#F2F4FF"
        backgroundColor: "#24283B"
        borderColor: "#5D8CFF"
    }
}
