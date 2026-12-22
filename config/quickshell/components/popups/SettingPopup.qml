import "../../theme"
import "../ui"
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland

UiPopup {
    id: root

    minWidth: 320

    ColumnLayout {
        id: content

        anchors.left: parent.left
        anchors.right: parent.right
        spacing: 16

        // Popup header with title and close button
        RowLayout {
            Layout.fillWidth: true

            UiText {
                text: "System Controls"
                color: ThemeColors.fgPrimary
                font.pixelSize: ThemeFonts.lg
                font.bold: true
                Layout.fillWidth: true
            }

            UiButton {
                text: ThemeIcons.cross
                onClicked: {
                    root.toggle();
                }
            }

        }

        Rectangle {
            Layout.fillWidth: true
            height: 1
            color: ThemeColors.borderBase
        }

        UiText {
            text: "DESIGN"
            color: ThemeColors.accentPrimary
            font.pixelSize: ThemeFonts.sm
            font.bold: true
        }

        RowLayout {
            Layout.fillWidth: true

            UiButton {
                text: "Modern"
                hasBorder: ThemeStyle.designId === "modern"
                onClicked: ThemeStyle.designId = "modern"
            }

            UiButton {
                text: "90s"
                hasBorder: ThemeStyle.designId === "90s"
                onClicked: ThemeStyle.designId = "90s"
            }

        }

        Rectangle {
            Layout.fillWidth: true
            height: 1
            color: ThemeColors.borderBase
        }

        UiText {
            text: "COLOR PALETTE"
            color: ThemeColors.accentPrimary
            font.pixelSize: ThemeFonts.sm
            font.bold: true
        }

        GridLayout {
            Layout.fillWidth: true
            columns: 2

            UiButton {
                text: "Pywal"
                hasBorder: ThemeColors.paletteId === "pywal"
                onClicked: ThemeColors.paletteId = "pywal"
            }

            UiButton {
                text: "Catppuccin"
                hasBorder: ThemeColors.paletteId === "catppuccin-mocha"
                onClicked: ThemeColors.paletteId = "catppuccin-mocha"
            }

            UiButton {
                text: "Nord"
                hasBorder: ThemeColors.paletteId === "nord"
                onClicked: ThemeColors.paletteId = "nord"
            }

            UiButton {
                text: "Gruvbox"
                hasBorder: ThemeColors.paletteId === "gruvbox-dark"
                onClicked: ThemeColors.paletteId = "gruvbox-dark"
            }

            UiButton {
                text: "Dracula"
                hasBorder: ThemeColors.paletteId === "dracula"
                onClicked: ThemeColors.paletteId = "dracula"
            }

        }

        Rectangle {
            Layout.fillWidth: true
            height: 1
            color: ThemeColors.borderBase
        }

        // Section title for screen captures
        UiText {
            text: "Screen Capture"
            color: ThemeColors.accentPrimary
            font.pixelSize: ThemeFonts.sm
            font.bold: true
        }

        // Card 1 - Video Recording
        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 48
            radius: 8
            color: recMouse.containsMouse ? ThemeColors.bgButtonHover : ThemeColors.bgBase
            border.color: ThemeColors.borderBase
            border.width: 1

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 12
                anchors.rightMargin: 12
                spacing: 12

                UiText {
                    text: ThemeIcons.video
                    color: ThemeColors.urgent
                    font.pixelSize: ThemeFonts.lg
                }

                UiText {
                    text: "Record Screen"
                    color: ThemeColors.fgPrimary
                    font.pixelSize: ThemeFonts.sm
                    Layout.fillWidth: true
                }

            }

            MouseArea {
                id: recMouse

                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: {
                    root.toggle();
                    Hyprland.dispatch("hl.dsp.exec_cmd(\"~/.local/bin/hs-video-capture\")");
                }
            }

        }

        // Card 2 - Screenshot
        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 48
            radius: 8
            color: shotMouse.containsMouse ? ThemeColors.bgButtonHover : ThemeColors.bgBase
            border.color: ThemeColors.borderBase
            border.width: 1

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 12
                anchors.rightMargin: 12
                spacing: 12

                UiText {
                    text: ThemeIcons.monitorScreen
                    color: ThemeColors.accentPrimary
                    font.pixelSize: ThemeFonts.lg
                }

                UiText {
                    text: "Take Screenshot"
                    color: ThemeColors.fgPrimary
                    font.pixelSize: ThemeFonts.sm
                    Layout.fillWidth: true
                }

            }

            MouseArea {
                id: shotMouse

                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onClicked: {
                    root.toggle();
                    Hyprland.dispatch("hl.dsp.exec_cmd(\"~/.local/bin/hs-screenshot save\")");
                }
            }

        }

        Rectangle {
            Layout.fillWidth: true
            height: 1
            color: ThemeColors.borderBase
            Layout.topMargin: 2
            Layout.bottomMargin: 2
        }

        // Card 3 - Session Power Menu
        UiButton {
            Layout.fillWidth: true
            text: ThemeIcons.power + " Power Menu"
            hasBorder: true
            pixelSize: ThemeFonts.sm
            onClicked: {
                root.toggle();
                Hyprland.dispatch("hl.dsp.exec_cmd(\"wlogout\")");
            }
        }

    }

}
