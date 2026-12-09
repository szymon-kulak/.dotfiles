import QtQuick
import QtQuick.Controls
import Quickshell

Rectangle {
    id: clockWidget
    implicitHeight: clockText.implicitHeight + 16
    implicitWidth: clockText.implicitWidth + 16

    color:  calMouse.containsMouse ? ThemeColours.overlay : "transparent"

    Text {
        id: clockText
        anchors.centerIn: parent

        color: ThemeColours.rose
        font {
            family: ThemeFonts.sans
            pointSize: 14
            weight: 900
        }

        text: Time.time
    }

    MouseArea {
        id: calMouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: calendarWindow.visible = !calendarWindow.visible
    }

    CalendarWindow {
        id: calendarWindow
    }
}
