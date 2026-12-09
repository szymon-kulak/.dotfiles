import QtQuick
import QtQuick.Controls
import Quickshell

PopupWindow {
    id: calendarWindow
    visible: false
    grabFocus: true

    width: 560 + calendarWidget.anchors.rightMargin
    height: 280 + calendarWidget.anchors.bottomMargin
    color: "transparent"

    anchor {
        item: clockWidget
        edges: Edges.Top
        gravity: Edges.Top
    }

    Rectangle {
        id: calendarWidget
        anchors {
            fill: parent
            bottomMargin: 8
            rightMargin: 8
        }
        color: Qt.alpha(ThemeColours.surface, 0.60)
        radius: 16
        border {
            width: 2
            color: Qt.alpha(ThemeColours.rose, 0.60)
            pixelAligned: true
        }
    }
}
