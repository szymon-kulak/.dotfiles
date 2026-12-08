import Quickshell // for PanelWindow
import Quickshell.Hyprland
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Scope {

    Variants {
        model: Quickshell.screens

        PanelWindow {
            required property var modelData
            screen: modelData

           	implicitHeight: 48
            exclusiveZone: 40
            color: "transparent"

            anchors {
          		bottom: true
          		left: true
          		right: true
           	}

            Rectangle {
                id: barGround

                height: 42

                anchors {
                    left: parent.left
                    right: parent.right
                    bottom: parent.bottom
                }

                Rectangle {
                    height: 2
                    color: Qt.alpha(ThemeColours.surface, 0.40)
                    anchors {
                        top: parent.top
                        left: parent.left
                        right: parent.right
                    }
                }

                gradient: Gradient {
                    orientation: Gradient.Vertical
                    stops: [
                        GradientStop { position: 0.0; color: Qt.alpha(ThemeColours.highlightMed, 0.88) },
                        GradientStop { position: 1.0; color: Qt.alpha(ThemeColours.base, 0.88) }
                    ]
                }
            }

            RowLayout {
                spacing: 8

                anchors {
                    bottom: parent.bottom
                    left: parent.left
                    right: parent.right
                }

                StartButton {
                    Layout.alignment: Qt.AlignBottom
                    Layout.preferredHeight: 56
                    Layout.preferredWidth: 56
                    Layout.leftMargin: 8
                    Layout.rightMargin: 4
                    Layout.bottomMargin: -8
                }

                Workspaces {
                    Layout.alignment: Qt.AlignBottom
                    Layout.bottomMargin: (barGround.height - height) / 2
                }

                OpenWindows {
                    Layout.alignment: Qt.AlignBottom
                    Layout.bottomMargin: (barGround.height - height) / 2
                    Layout.fillWidth: true
                }

                ClockWidget {
                    Layout.alignment: Qt.AlignBottom
                    Layout.rightMargin: 16
                    Layout.bottomMargin: (barGround.height - height) / 2
                }
            }
        }
    }

}
