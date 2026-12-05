import Quickshell
import Quickshell.Hyprland
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts

ListView {
    model: Hyprland.focusedWorkspace?.toplevels

    orientation: ListView.Horizontal
    implicitWidth: contentWidth
    implicitHeight: 34
    spacing: 4

    interactive: true
    clip: true
    boundsBehavior: Flickable.StopAtBounds

    add: Transition {
        ParallelAnimation {
            PropertyAction {
                property: "width"
                value: 32
            }
            NumberAnimation {
                property: "height"
                from: 0
                to: 34
                duration: 200
                easing.type: Easing.InOutQuad
            }
            NumberAnimation {
                property: "y"
                from: 17
                to: 0
                duration: 200
                easing.type: Easing.InOutQuad
            }

            SequentialAnimation {
                PauseAnimation {duration: 200}
                NumberAnimation {
                    property: "width"
                    from: 32
                    to: 240
                    duration: 400
                    easing.type: Easing.InOutQuad
                }
            }
        }
    }

    displaced: Transition {
        NumberAnimation {
            properties: "x,y";
            duration: 250
            easing.type: Easing.InOutQuad
        }
    }

    delegate: Rectangle {
        id: taskPill
        width: 240
        height: 34
        radius: 4

        border {
            width: 1
            pixelAligned: true

            color:
            mouse.hovered || modelData?.activated ? ThemeColours.rose
            : ThemeColours.subtle

            Behavior on color {
                ColorAnimation {
                    duration: 250
                    easing.type: Easing.InOutQuad
                }
            }
        }

        color:
        mouse.hovered ? ThemeColours.muted
        : ThemeColours.base

        Behavior on color {
            ColorAnimation {
                duration: 250
                easing.type: Easing.InOutQuad
            }
        }

        opacity:
        modelData?.activated ? 1
        : mouse.hovered ? 0.8
        : 0.6

        Behavior on opacity {
            NumberAnimation {
                duration: 250
                easing.type: Easing.InOutQuad
            }
        }

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 10
            anchors.rightMargin: 10
            spacing: 6

            IconImage {
                implicitSize: 16
                anchors.verticalCenter: parent.verticalCenter

                readonly property string appId:
                modelData?.wayland?.appId ?? modelData?.wayland?.lastIpcObject?.class ?? ""
                readonly property var desktopEntry:
                appId !== "" ? DesktopEntries.heuristicLookup(appId) : null

                source: Quickshell.iconPath(desktopEntry?.icon ?? appId, "application-x-executable")
            }

            Text {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignVCenter
                horizontalAlignment: Text.AlignHCenter
                elide: Text.ElideRight

                text: modelData?.title
                color: ThemeColours.text

                font {
                    family: ThemeFonts.sans
                    weight: Font.DemiBold
                    pointSize: 12.0
                }
            }
        }

        HoverHandler {
            id: mouse
            acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
            cursorShape: Qt.PointingHandCursor
        }

        TapHandler {
            onTapped: {
                modelData?.wayland?.activate()
            }
        }

    }
}
