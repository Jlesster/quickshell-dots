import Quickshell
import Quickshell.Widgets
import Quickshell.Services.Pipewire
import QtQuick.Layouts
import QtQuick
import "../primitives"
import "../config"

Pill {
    implicitWidth: 350
    implicitHeight: 25
    pad_width: 15

    Rectangle {
        Layout.fillWidth: true
        implicitHeight: 10
        radius: 20
        color: Config.pill_bg_color

        Rectangle {
            anchors {
                left: parent.left
                top: parent.top
                bottom: parent.bottom
            }
            width: parent.width * (Pipewire.defaultAudioSink?.audio.volume ?? 0)
            Behavior on width {
                NumberAnimation { duration: 200; easing.type: Easing.OutQuad; }
            }
            radius: parent.radius
            color: Colors.teal
        }
    }
}
