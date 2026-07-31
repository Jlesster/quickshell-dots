import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import "config"
import "bar"
import "primitives"

PanelWindow {
    id: root

    anchors {
        top: true
        left: true
        right: true
    }
    implicitHeight: 30
    color: Colors.transparent

    WlrLayershell.keyboardFocus:
    bar.run_expanded ?
    WlrKeyboardFocus.Exclusive :
    WlrKeyboardFocus.None;

    Bar{ id: bar }

    IpcHandler {
        function open() { bar.run_expanded = true; }
        function close() { bar.run_expanded = false; }

        target: "run_pill";
    }
}
