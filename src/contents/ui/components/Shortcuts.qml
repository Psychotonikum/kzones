import QtQuick
import org.kde.kwin

Item {
    signal moveActiveWindowToNextZone
    signal moveActiveWindowToPreviousZone
    signal toggleZoneOverlay
    signal toggleZoneSpanning
    signal spanWhileMoving
    signal spanWithShift
    signal showZoneNumbers
    signal focusZone(int zone)
    signal switchToNextWindowInCurrentZone
    signal switchToPreviousWindowInCurrentZone
    signal moveActiveWindowToZone(int zone)
    signal moveActiveWindowUp
    signal moveActiveWindowDown
    signal moveActiveWindowLeft
    signal moveActiveWindowRight
    signal snapActiveWindow
    signal snapAllWindows
    signal restoreActiveWindow
    signal adjustActiveWindowSpan(string direction)

    ShortcutHandler {
        name: "FancyKZones: Move active window to next zone"
        text: "FancyKZones: Move active window to next zone"
        sequence: "Ctrl+Alt+Right"
        onActivated: {
            moveActiveWindowToNextZone();
        }
    }

    ShortcutHandler {
        name: "FancyKZones: Move active window to previous zone"
        text: "FancyKZones: Move active window to previous zone"
        sequence: "Ctrl+Alt+Left"
        onActivated: {
            moveActiveWindowToPreviousZone();
        }
    }

    ShortcutHandler {
        name: "FancyKZones: Toggle zone overlay"
        text: "FancyKZones: Toggle zone overlay"
        sequence: "Ctrl+Alt+C"
        onActivated: {
            toggleZoneOverlay();
        }
    }

    ShortcutHandler {
        name: "FancyKZones: Toggle zone spanning"
        text: "FancyKZones: Toggle zone spanning"
        sequence: "Ctrl+Alt+V"
        onActivated: {
            toggleZoneSpanning();
        }
    }

    // Shift tapped while dragging (PowerToys FancyZones style); main.qml ignores it unless moving
    ShortcutHandler {
        name: "FancyKZones: Span multiple zones with Shift"
        text: "FancyKZones: Span multiple zones with Shift"
        sequence: "Shift"
        onActivated: {
            spanWithShift();
        }
    }

    // Meta+Ctrl shows the zone numbers overlay so the focus/move shortcuts can be picked
    ShortcutHandler {
        name: "FancyKZones: Show zone numbers"
        text: "FancyKZones: Show zone numbers"
        sequence: "Meta+Ctrl"
        onActivated: {
            showZoneNumbers();
        }
    }

    // FancyZones-style Ctrl to select multiple zones while dragging (PR #226). KWin
    // scripts cannot read modifier state during a drag, so this is a global shortcut
    // on the bare Control key; main.qml ignores it unless a window is being moved.
    ShortcutHandler {
        name: "FancyKZones: Span multiple zones while moving"
        text: "FancyKZones: Span multiple zones while moving"
        sequence: "Control"
        onActivated: {
            spanWhileMoving();
        }
    }

    ShortcutHandler {
        name: "FancyKZones: Switch to next window in current zone"
        text: "FancyKZones: Switch to next window in current zone"
        sequence: "Ctrl+Alt+Up"
        onActivated: {
            switchToNextWindowInCurrentZone();
        }
    }

    ShortcutHandler {
        name: "FancyKZones: Switch to previous window in current zone"
        text: "FancyKZones: Switch to previous window in current zone"
        sequence: "Ctrl+Alt+Down"
        onActivated: {
            switchToPreviousWindowInCurrentZone();
        }
    }

    Repeater {
        model: [1, 2, 3, 4, 5, 6, 7, 8, 9]

        delegate: Item {
            ShortcutHandler {
                name: "FancyKZones: Move active window to zone " + modelData
                text: "FancyKZones: Move active window to zone " + modelData
                sequence: "Ctrl+Alt+Num+" + modelData
                onActivated: {
                    moveActiveWindowToZone(modelData - 1);
                }
            }
        }
    }

    // Alt+Ctrl+Num moves the active window to a zone, Meta+Ctrl+Num focuses the window in it (PR #219)
    Repeater {
        model: [1, 2, 3, 4, 5, 6, 7, 8, 9]

        delegate: Item {
            ShortcutHandler {
                name: "FancyKZones: Focus window in zone " + modelData
                text: "FancyKZones: Focus window in zone " + modelData
                sequence: "Meta+Ctrl+Num+" + modelData
                onActivated: {
                    focusZone(modelData - 1);
                }
            }
        }
    }

    ShortcutHandler {
        name: "FancyKZones: Move active window up"
        text: "FancyKZones: Move active window up"
        sequence: "Meta+Up"
        onActivated: {
            moveActiveWindowUp();
        }
    }

    ShortcutHandler {
        name: "FancyKZones: Move active window down"
        text: "FancyKZones: Move active window down"
        sequence: "Meta+Down"
        onActivated: {
            moveActiveWindowDown();
        }
    }

    ShortcutHandler {
        name: "FancyKZones: Move active window left"
        text: "FancyKZones: Move active window left"
        sequence: "Meta+Left"
        onActivated: {
            moveActiveWindowLeft();
        }
    }

    ShortcutHandler {
        name: "FancyKZones: Move active window right"
        text: "FancyKZones: Move active window right"
        sequence: "Meta+Right"
        onActivated: {
            moveActiveWindowRight();
        }
    }

    ShortcutHandler {
        name: "FancyKZones: Snap active window"
        text: "FancyKZones: Snap active window"
        sequence: "Meta+Shift+Space"
        onActivated: {
            snapActiveWindow();
        }
    }

    ShortcutHandler {
        name: "FancyKZones: Snap all windows"
        text: "FancyKZones: Snap all windows"
        sequence: "Meta+Space"
        onActivated: {
            snapAllWindows();
        }
    }

    ShortcutHandler {
        name: "FancyKZones: Restore active window"
        text: "FancyKZones: Restore active window"
        sequence: "Meta+Backspace"
        onActivated: {
            restoreActiveWindow();
        }
    }

    // grow or shrink the span of the active window, the zone it started in stays and the arrows move the opposite edge
    Repeater {
        model: [
            {
                direction: "left",
                key: "Left"
            },
            {
                direction: "right",
                key: "Right"
            },
            {
                direction: "up",
                key: "Up"
            },
            {
                direction: "down",
                key: "Down"
            }
        ]
        delegate: Item {
            ShortcutHandler {
                name: "FancyKZones: Adjust active window span " + modelData.direction
                text: "FancyKZones: Adjust active window span " + modelData.direction
                sequence: "Meta+Ctrl+Alt+" + modelData.key
                onActivated: {
                    adjustActiveWindowSpan(modelData.direction);
                }
            }
        }
    }
}
