import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Widgets
import "../config"

Rectangle {
    id: root

    default property alias content: layout.data

    property bool expanded: false
    property bool animsEnabled: true
    property bool animsFinished: false

    onExpandedChanged: {
        if(expanded) {
            animsFinished = false;
            pillTimer.restart();
        } else {
            animsFinished = false;
        }
    }

    property int maxExpandedHeight: 0
    property int maxExpandedWidth: 0
    property int collapsedSize: 24
    property int spacing: 0
    property int pad: 0

    implicitWidth: expanded ? maxExpandedWidth : collapsedSize
    implicitHeight:  layout.implicitHeight + pad * 2

    border.color: Config.pill_border_color
    border.width: Config.pill_border_thickness
    color: Config.pill_bg_color
    radius: Config.pill_radius

    Behavior on implicitWidth {
        enabled: animsEnabled
        NumberAnimation { duration: 220; easing.type: Easing.OutExpo;  }
    }
    Behavior on implicitHeight {
        enabled: animsEnabled
        NumberAnimation { duration: 220; easing.type: Easing.OutExpo }
    }

    transform: Scale {
        id: crt_scale
        origin.x: root.width / 2
        origin.y: root.height / 2
        xScale: root.expanded ? 1 : 0
        yScale: root.expanded ? 1 : 0
        Behavior on xScale {

            enabled: animsEnabled
            NumberAnimation { id: scaleAnim; duration: 330; easing.type: Easing.OutExpo }
        }
        Behavior on yScale {
            enabled: animsEnabled
            NumberAnimation { duration: 330; easing.type: Easing.OutExpo }
        }
    }

    Timer {
        id: pillTimer
        interval: 220
        onTriggered: root.animsFinished = true
    }

    ColumnLayout {
        id: layout
        anchors {
            top: parent.top;
            left: parent.left;
            right: parent.right;
            margins: root.pad;
        }
        Layout.maximumHeight: root.maxExpandedHeight > 0 ? root.maxExpandedHeight : -1
        spacing: 6
    }
}
