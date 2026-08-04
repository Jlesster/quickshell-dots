//@ pragma IconTheme Papirus
import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import "config"
import "bar"
import "widgets"
import "primitives"

ShellRoot {
    PanelWindow {
        id: root

        anchors { top: true; left: true; right: true; }
        implicitHeight: 30
        color: Colors.transparent

        WlrLayershell.keyboardFocus:
        (bar.run_expanded) ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None;

        Bar{ id: bar }

    }

    PanelWindow {
        id: launcherOverlay
        anchors { top: true; left: true; right: true; bottom: true; }
        color: Colors.transparent
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus:
        LauncherState.launcher_expanded ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

        mask: Region { item: launcherContent }

        Launcher {
            id: launcherContent
            x: LauncherState.anchorX + (LauncherState.anchorWidth - launcherContent.width) / 2
            y: LauncherState.anchorY;
        }
    }

    PanelWindow {
        id: clipboardOverlay
        anchors { top: true; left: true; right: true; bottom: true; }
        color: Colors.transparent
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus:
        LauncherState.clipboard_expanded ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

        mask: Region { item: clipboardContent }

        Clipboard {
            id: clipboardContent
            x: LauncherState.anchorX + (LauncherState.anchorWidth - clipboardContent.width) / 2
            y: LauncherState.anchorY;

        }
    }

    IpcHandler {
        function open() { bar.run_expanded = true; }
        function close() { bar.run_expanded = false; }

        target: "run";
    }
    IpcHandler {
        function toggle() { LauncherState.launcher_expanded = !LauncherState.launcher_expanded; }
        target: "launcher";
    }
    IpcHandler {
        function toggle() { LauncherState.clipboard_expanded = !LauncherState.clipboard_expanded; }
        target: "clipboard";
    }
}
