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
import "services"
import "state"

ShellRoot {
    Component.onCompleted: NotificationService.server
    PanelWindow {
        id: pillOverlay
        anchors { top: true; left: true; right: true; bottom: true; }
        color: Colors.transparent
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus:
        PillOverlayState.expanded ? WlrKeyboardFocus.OnDemand : WlrKeyboardFocus.None

        mask: Region { item: PillOverlayState.expanded ? overlayLoader.item : null }
        Loader {
            id: overlayLoader
            active: PillOverlayState.expanded !== null
            sourceComponent: PillOverlayState.activeContent
            x: PillOverlayState.anchorX + PillOverlayState.anchorWidth - (item ? item.width : 0)
            y: PillOverlayState.anchorY + PillOverlayState.anchorHeight

            transform: Scale {
                origin.x: overlayLoader.item ? overlayLoader.item.width / 2 : 0
                origin.y: 0
                xScale: 1
                yScale: PillOverlayState.expanded ? 1 : 0
                Behavior on xScale {
                    NumberAnimation { duration: 220; easing.type: Easing.OutExpo }
                }
                Behavior on yScale {
                    NumberAnimation { duration: 220; easing.type: Easing.OutExpo }
                }
            }
        }
    }

    PanelWindow {
        id: root

        anchors { top: true; left: true; right: true; }
        implicitHeight: 30
        color: Colors.transparent

        WlrLayershell.keyboardFocus:
        (bar.run_expanded) ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None;

    Bar{ id: bar; screenName: root.screen.name }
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

    PanelWindow {
        id: osdOverlay
        anchors { bottom: true; left: true; right: true; }
        color: Colors.transparent
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

        implicitHeight: osdContent.implicitHeight + 48
        visible: OSDService.shouldShowOsd

        mask: Region { item: osdContent }

        Osd {
            id: osdContent
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 24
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
