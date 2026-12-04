import Quickshell
import Quickshell.Hyprland
import QtQuick

Row {
    spacing: 8

    Repeater {
        model: Hyprland.workspaces

        height: parent.height

        delegate: Rectangle {
            width: 30
            height: 20
            radius: 2

            anchors {
                verticalCenter: parent.verticalCenter
            }

            color: mouse.hovered ? ThemeColours.foam : modelData?.active ? ThemeColours.pine : ThemeColours.rose
            opacity: mouse.hovered ? 0.9 : 0.75
            Behavior on color {
                ColorAnimation {
                    duration: 500
                    easing.type: Easing.InOutQuad
                }
            }
            Behavior on opacity {
                NumberAnimation {
                    duration: 500
                    easing.type: Easing.InOutQuad
                }
            }

            Text {
                text: modelData?.id
                anchors{
                    centerIn: parent
                }
                color: ThemeColours.base
                font {
                    family: ThemeFonts.sans
                    pointSize: 12
                    weight: mouse.hovered ? 900 : 500
                }

                Behavior on font.weight {
                    NumberAnimation {
                        duration: 500
                        easing.type: Easing.InOutQuad
                    }
                }
            }

            Behavior on width {
                        NumberAnimation {
                            duration: 450
                            easing.type: Easing.InOutQuad
                        }
            }

            TapHandler {
                onTapped: {
                    modelData?.activate()
                }
            }

            HoverHandler {
                id: mouse
                acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
                cursorShape: Qt.PointingHandCursor
            }
        }
    }

    Rectangle {
        id: goToNext
        property int nextWorkspace: Hyprland.workspaces.values.length + 1

        width: nextMouse.hovered ? 30 : 16
        height: 20
        radius: 2
        color: nextMouse.hovered ? ThemeColours.foam : "transparent"
        opacity: nextMouse.hovered ? 0.9 : 0.75

        Behavior on width {
            NumberAnimation {
                duration: 500
                easing.type: Easing.InOutQuad
            }
        }

        Behavior on color {
            ColorAnimation {
                duration: 500
                easing.type: Easing.InOutQuad
            }
        }

        Behavior on opacity {
            NumberAnimation {
                duration: 500
                easing.type: Easing.InOutQuad
            }
        }

        Text {
            anchors.centerIn: parent
            text: "+"
            color: nextMouse.hovered ? ThemeColours.base : ThemeColours.gold
            font {
                family: ThemeFonts.sans
                pointSize: 14
                weight: 900
            }
            Behavior on color {
                ColorAnimation {
                    duration: 450
                    easing.type: Easing.InOutQuad
                }
            }
        }

        TapHandler {
            onTapped: {
                Hyprland.dispatch("hl.dsp.focus({workspace = " + goToNext.nextWorkspace + " })")
            }
        }

        HoverHandler {
            id: nextMouse
            acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
            cursorShape: Qt.PointingHandCursor
        }
    }

}
