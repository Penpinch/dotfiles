import QtQuick

QtObject {
    id: root

    property var preview: [
        ["#111111", "#222222", "#333333"],
        ["#555555", "#777777", "#999999"],
        ["#BBBBBB", "#DDDDDD", "#FFFFFF"]
    ]

    property color barBackgroundColor

    component TrackTheme: QtObject {
        property color textColor
    }

    component CurrentPageTheme: QtObject {
        property color textColor
    }

    component ClockTheme: QtObject {
        property color backgroundColor
        property color borderColor
        property color textColor
    }

    component NotificationsTheme: QtObject {
        property color panelBackgroundColor
        property color widgetBackgroundColor
        property color borderColor
        property color hoveredColor
        property color accent
        property color textColor
        property color cardBackgroundColor
        property color cardBorderColor
        property var gradientColors
    }

    component GenericBarTextTheme: QtObject {
        property color textColor
    }

    component WifiTheme: QtObject {
        property color textColor
    }

    component BatteryTheme: QtObject {
        property color textColor
        property color alertTextColor
        property color lowBackgroundColor
        property color criticalBackgroundColor
    }

    component PopupWindowTheme: QtObject {
        property color textColor
        property color criticalTextColor
        property color backgroundColor
        property color borderColor
    }

    component SliderTheme: QtObject {
        property color backgroundColor
        property color borderColor
        property color textColor
        property color indicatorsColor
    }

    component CalendarTheme: QtObject {
        property color dayNamesColor
        property color todayBackgroundColor
        property color todayBorderColor
        property color textColor
    }

    component PickersTheme: QtObject {
        property color textColor
        property color backgroundColor
        property color borderColor
    }

    property TrackTheme trackTheme: TrackTheme {} 
    property CurrentPageTheme currentPageTheme: CurrentPageTheme {}
    property ClockTheme clockTheme: ClockTheme {}
    property NotificationsTheme notificationsTheme: NotificationsTheme {}
    property GenericBarTextTheme genericBarTextTheme: GenericBarTextTheme {}
    property WifiTheme wifiTheme: WifiTheme {}
    property BatteryTheme batteryTheme: BatteryTheme {}
    property PopupWindowTheme popupWindowTheme: PopupWindowTheme {}
    property SliderTheme sliderTheme: SliderTheme {}
    property CalendarTheme calendarTheme: CalendarTheme {}
    property PickersTheme pickersTheme: PickersTheme {}
}
