import "../../theme"
import "../ui"
import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    required property var networkPopup

    implicitWidth: networkRow.implicitWidth + 24
    implicitHeight: ThemeStyle.barHeight
    radius: ThemeStyle.radius
    color: networkMouseArea.containsMouse ? ThemeColors.bgButtonHover : ThemeColors.bgBase
    border.width: ThemeStyle.borderWidth
    border.color: ThemeColors.borderBase

    RowLayout {
        id: networkRow

        anchors.centerIn: parent
        spacing: 8

        UiText {
            text: networkPopup.wifiDevice && networkPopup.wifiDevice.connected ? ThemeIcons.wifi : ThemeIcons.wifiAlert
            color: ThemeColors.accentPrimary
            font.pixelSize: ThemeFonts.lg
        }

        UiText {
            text: networkPopup.bluetoothAdapter && networkPopup.bluetoothAdapter.enabled ? ThemeIcons.bluetooth : ThemeIcons.bluetoothOff
            color: networkPopup.bluetoothAdapter && networkPopup.bluetoothAdapter.enabled ? ThemeColors.accentPrimary : ThemeColors.fgMuted
            font.pixelSize: ThemeFonts.lg
        }

    }

    MouseArea {
        id: networkMouseArea

        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: networkPopup.isOpened = !networkPopup.isOpened
    }

}
