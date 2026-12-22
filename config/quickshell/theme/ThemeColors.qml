import QtQuick
import Quickshell
import Quickshell.Io
pragma Singleton

QtObject {
    id: root

    property FileView colorsFile
    property var walColors: null
    // "pywal" keeps the existing live ~/.cache/wal/colors.json source.
    property string paletteId: "pywal"
    readonly property var palettes: ({
        "catppuccin-mocha": {
            "background": "#1e1e2e",
            "foreground": "#cdd6f4",
            "cursor": "#f5e0dc",
            "color0": "#45475a",
            "color1": "#f38ba8",
            "color2": "#a6e3a1",
            "color3": "#f9e2af",
            "color4": "#89b4fa",
            "color5": "#cba6f7",
            "color6": "#94e2d5",
            "color7": "#bac2de",
            "color8": "#585b70",
            "color9": "#f38ba8",
            "color10": "#a6e3a1",
            "color11": "#f9e2af",
            "color12": "#89b4fa",
            "color13": "#cba6f7",
            "color14": "#94e2d5",
            "color15": "#a6adc8"
        },
        "nord": {
            "background": "#2e3440",
            "foreground": "#eceff4",
            "cursor": "#d8dee9",
            "color0": "#3b4252",
            "color1": "#bf616a",
            "color2": "#a3be8c",
            "color3": "#ebcb8b",
            "color4": "#81a1c1",
            "color5": "#b48ead",
            "color6": "#88c0d0",
            "color7": "#e5e9f0",
            "color8": "#4c566a",
            "color9": "#bf616a",
            "color10": "#a3be8c",
            "color11": "#ebcb8b",
            "color12": "#81a1c1",
            "color13": "#b48ead",
            "color14": "#8fbcbb",
            "color15": "#eceff4"
        },
        "gruvbox-dark": {
            "background": "#282828",
            "foreground": "#ebdbb2",
            "cursor": "#ebdbb2",
            "color0": "#282828",
            "color1": "#cc241d",
            "color2": "#98971a",
            "color3": "#d79921",
            "color4": "#458588",
            "color5": "#b16286",
            "color6": "#689d6a",
            "color7": "#a89984",
            "color8": "#928374",
            "color9": "#fb4934",
            "color10": "#b8bb26",
            "color11": "#fabd2f",
            "color12": "#83a598",
            "color13": "#d3869b",
            "color14": "#8ec07c",
            "color15": "#ebdbb2"
        },
        "dracula": {
            "background": "#282a36",
            "foreground": "#f8f8f2",
            "cursor": "#f8f8f2",
            "color0": "#21222c",
            "color1": "#ff5555",
            "color2": "#50fa7b",
            "color3": "#f1fa8c",
            "color4": "#bd93f9",
            "color5": "#ff79c6",
            "color6": "#8be9fd",
            "color7": "#f8f8f2",
            "color8": "#6272a4",
            "color9": "#ff6e6e",
            "color10": "#69ff94",
            "color11": "#ffffa5",
            "color12": "#d6acff",
            "color13": "#ff92df",
            "color14": "#a4ffff",
            "color15": "#ffffff"
        }
    })
    // DEFAULT PALETTE FALLBACKS (color0..color15 + background/foreground)
    readonly property var fallback: {
        "background": "#1e1e2e",
        "foreground": "#cdd6f4",
        "cursor": "#f5e0dc",
        "color0": "#181825",
        "color1": "#f38ba8",
        "color2": "#a6e3a1",
        "color3": "#f9e2af",
        "color4": "#89b4fa",
        "color5": "#cba6f7",
        "color6": "#94e2d5",
        "color7": "#bac2de",
        "color8": "#45475a",
        "color9": "#f38ba8",
        "color10": "#a6e3a1",
        "color11": "#f9e2af",
        "color12": "#89b4fa",
        "color13": "#cba6f7",
        "color14": "#94e2d5",
        "color15": "#a6adc8"
    }
    // --- 1. SURFACES & BACKGROUNDS ---
    readonly property color bgBase: getColor("background")
    readonly property color bgBaseSubtle: Qt.alpha(bgBase, 0.3)
    readonly property color bgBaseMedium: Qt.alpha(bgBase, 0.6)
    readonly property color bgBaseStrong: Qt.alpha(bgBase, 0.8)
    readonly property color bgSurfaceActive: getColor("color8")
    // --- 2. BORDERS ---
    readonly property color borderBase: getColor("color8")
    readonly property color borderActive: getColor("color4")
    // --- 3. BUTTONS ---
    readonly property color bgButton: accentPrimary
    readonly property color bgButtonSecondary: Qt.alpha(accentPrimary, 0.6)
    readonly property color bgButtonHover: Qt.alpha(accentSecondary, 0.3)
    readonly property color fgButton: getColor("background")
    // --- 4. TEXT & ICONS ---
    readonly property color fgPrimary: getColor("foreground")
    readonly property color fgMuted: Qt.alpha(getColor("color7"), 0.6)
    readonly property color fgOnAccent: getColor("background")
    // --- 5. ACCENTS & STATES ---
    readonly property color accentPrimary: getColor("color4")
    readonly property color accentPrimarySubtle: Qt.alpha(getColor("color4"), 0.3)
    readonly property color accentSecondary: getColor("color5")
    // Hardcoded status colors
    readonly property color urgent: "#ff5555"
    readonly property color urgentSubtle: Qt.alpha("#ff5555", 0.3)
    readonly property color success: "#50fa7b"
    readonly property color successSubtle: Qt.alpha("#50fa7b", 0.3)
    readonly property color warning: "#f1fa8c"
    readonly property color warningSubtle: Qt.alpha("#f1fa8c", 0.3)

    // Helper function to resolve color with fallback safely
    function getColor(key) {
        const selected = paletteId === "pywal" ? walColors : palettes[paletteId];
        if (selected && selected[key] !== undefined)
            return selected[key];

        return fallback[key] !== undefined ? fallback[key] : "#000000";
    }

    colorsFile: FileView {
        path: Quickshell.env("HOME") + "/.cache/wal/colors.json"
        onLoaded: {
            try {
                const parsed = JSON.parse(text());
                if (parsed) {
                    // Merge special colors and main colors into one flat object if present
                    let merged = {
                    };
                    if (parsed.special)
                        Object.assign(merged, parsed.special);

                    if (parsed.colors)
                        Object.assign(merged, parsed.colors);

                    root.walColors = merged;
                }
            } catch (e) {
                console.log("Failed to parse Pywal JSON:", e);
            }
        }
    }

}
