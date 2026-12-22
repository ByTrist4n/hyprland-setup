import QtQuick
pragma Singleton

QtObject {
    // Design and palette are deliberately independent.
    property string designId: "modern"
    readonly property real radius: designId === "90s" ? 0 : 8
    readonly property real popupRadius: designId === "90s" ? 0 : 8
    readonly property real barHeight: designId === "90s" ? 44 : 40
    readonly property real itemSpacing: designId === "90s" ? 10 : 8
    readonly property real borderWidth: designId === "90s" ? 2 : 1
    readonly property real horizontalPadding: designId === "90s" ? 12 : 8
}
