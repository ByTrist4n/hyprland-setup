import "../../theme"
import "../ui"
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io

Rectangle {
    id: root

    property var settingPopup: null

    implicitWidth: settingRow.implicitWidth + 24
    implicitHeight: ThemeStyle.barHeight
    color: settingMouseArea.containsMouse ? ThemeColors.bgButtonHover : ThemeColors.bgBase
    radius: ThemeStyle.radius
    border.color: ThemeColors.borderBase
    border.width: ThemeStyle.borderWidth

    RowLayout {
        id: settingRow

        anchors.centerIn: parent
        spacing: 16

        UiText {
            id: settingIcon

            text: ThemeIcons.setting
            color: ThemeColors.accentPrimary
            font.pixelSize: ThemeFonts.lg
        }

    }

    MouseArea {
        id: settingMouseArea

        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            if (settingPopup)
                settingPopup.toggle();

        }
    }

}
