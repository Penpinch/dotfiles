import QtQuick

PaletteBase {
    id: root

    barBackgroundColor: Qt.alpha("#000000", 0.5)

    trackTheme.textColor: "#FF6188"
    
    currentPageTheme.textColor: "#A9DC76"

    clockTheme {
        backgroundColor: "#3E0178"
        textColor: "#B464F5"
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

    wallpaperPickerTheme {
        textColor: "#FCFCFC"
        backgroundColor: "#2D2A2D"
        borderColor: "#AB9DF2"
    }
}
