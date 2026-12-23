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
        textColor: "#B464F5"
    }

    notificationsTheme {
        panelBackgroundColor: Qt.alpha("#140E1E", 00.88)
        widgetBackgroundColor: Qt.alpha("#241C36", 0.9)
        borderColor: "#B388FF"
        hoveredColor: Qt.alpha("#B388FF", 0.1)
        accent: "#7E57C2"
        textColor: "#E4D9F7"
        cardBackgroundColor: Qt.alpha("#1A1328", 0.95)
        cardBorderColor: Qt.alpha("#B388FF", 0.35)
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
        borderColor: "#303030"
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
