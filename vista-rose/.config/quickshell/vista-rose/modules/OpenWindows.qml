import Quickshell
import Quickshell.Hyprland
import QtQuick

Row {
    spacing: 4

    Repeater {
        model: Hyprland.focusedWorkspace?.toplevels

        delegate: Rectangle {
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
                : ThemeColours.surface

            Behavior on color {
                ColorAnimation {
                    duration: 250
                    easing.type: Easing.InOutQuad
                }
            }

            opacity:
                modelData?.activated ? 0.9
                : mouse.hovered ? 0.8
                : 0.6

            Behavior on opacity {
                NumberAnimation {
                    duration: 250
                    easing.type: Easing.InOutQuad
                }
            }

            Text {
                padding: 8
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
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
}
