import QtQuick
import QtQuick.Controls

Button {
    id: startbtn
    checkable: true

    property alias iconColor: startbtn.icon.color
    property alias gradientTop: stopTop.color
    property alias gradientBottom: stopBottom.color
    property alias startHovered: startbtn
    property bool menuOpen: false

    onClicked: menuOpen = !menuOpen

    hoverEnabled: true
    height: 56
    width: 56
    bottomPadding: 6

    background: Rectangle {
        gradient: Gradient {
            orientation: Gradient.Vertical
            stops: [
                GradientStop {
                    id: stopTop
                    position: 0.0
                    color: startbtn.checked ? ThemeColours.highlightLow
                        : startbtn.hovered ? ThemeColours.pine
                        : ThemeColours.rose
                    Behavior on color { ColorAnimation {
                        duration: 500
                        easing.type: Easing.InOutQuad
                    }}
                },
                GradientStop {
                    id: stopBottom
                    position: 1.0

                    color: startbtn.checked ? ThemeColours.highlightLow
                        : startbtn.hovered ? ThemeColours.highlightLow
                        : ThemeColours.highlightHigh

                    Behavior on color {
                        ColorAnimation {
                            duration: 250
                            easing.type: Easing.InOutQuad
                        }
                    }
                }
            ]
        }
        radius: parent.width / 2
    }

    icon {
        source: "arch.svg"
        width: 32
        height: 32

        color: startbtn.hovered || startbtn.checked ? ThemeColours.rose
        : ThemeColours.pine

        Behavior on color {
            ColorAnimation {
                duration: 750
                easing.type: Easing.InOutQuad
            }
        }
    }

    HoverHandler {
        acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
        cursorShape: Qt.PointingHandCursor
    }
}
