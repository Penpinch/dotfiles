import QtQuick
import ".."

PaletteBase {
    id: root

    preview: [
        ["#140E1E", "#241C36", "#3E0178"],
        ["#7E57C2", "#B464F5", "#AB9DF2"],
        ["#FF6188", "#FFD866", "#A9DC76"]
    ]

    barBackgroundColor: Qt.alpha("#000000", 0.5)

    trackTheme.textColor: "#FF6188"
    
    currentPageTheme.textColor: "#A9DC76"

    clockTheme {
        backgroundColor: "#3E0178"
        borderColor: "#50027A"
        textColor: "#B464F5"
    }

    notificationsTheme {
        panelBackgroundColor: Qt.alpha("#0F1124", 0.88)
        widgetBackgroundColor: Qt.alpha("#1E2140", 0.9)
        borderColor: "#8C9EFF"
        hoveredColor: Qt.alpha("#8C9EFF", 0.1)
        accent: "#5C6BC0"
        textColor: "#DDE1F9"
        cardBackgroundColor: Qt.alpha("#141730", 0.95)
        cardBorderColor: Qt.alpha("#8C9EFF", 0.35)
        gradientColors: ["#FF3C3C", "#FF7B3C", "#FFB03C", "#A3EE43", "#3CA3FF", "#7B3CFF"]
    }

    genericBarTextTheme.textColor: "#AB9DF2" 

    wifiTheme.textColor: "#FFD866"

    batteryTheme {
        textColor: "#FF6188"
        alertTextColor: root.barBackgroundColor
        lowBackgroundColor: Qt.alpha("#FC9867", 0.7)
        criticalBackgroundColor: "#FF6188"
    }
    
    popupWindowTheme {
        textColor: "#CDD6F4"
        criticalTextColor: "#FF6188"        
        backgroundColor: Qt.alpha("#000000", 0.9)
        borderColor: "#303030"
    }

    sliderTheme {
        backgroundColor: Qt.alpha("#000000", 0.9)
        borderColor: "#B464F5"
        indicatorsColor: "#B464F5"
    }

    calendarTheme {
        dayNamesColor: "#A6ADC8"
        todayBackgroundColor: "#3E0178"
        todayBorderColor: "#B464F5"
        textColor: "#F5F7FF"
    }

    pickersTheme {
        textColor: "#FCFCFC"
        backgroundColor: "#2D2A2D"
        borderColor: "#AB9DF2"
    }
}
