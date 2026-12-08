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
}
