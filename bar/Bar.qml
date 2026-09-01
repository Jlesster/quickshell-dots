import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import "../config"
import "../widgets"
import "../primitives"

Item {
    id: root

    anchors.fill: parent;

    property alias run_expanded: run.expanded;
    required property string screenName

    RowLayout {
        id: left;
        anchors {
            left: parent.left
            verticalCenter: parent.verticalCenter;
            leftMargin: Config.bar_section_margin;
        }
        spacing: Config.bar_section_spacing;
        Workspaces{ Layout.alignment: Qt.AlignVCenter; outputName: root.screenName }
    }

    RowLayout {
        id: center;
        anchors.centerIn: parent;
        anchors.verticalCenter: parent.verticalCenter
        spacing: Config.bar_section_spacing;

        Run{ id: run; }

        Loader {
            id: launcherAnchorLoader
            Layout.preferredWidth: 24
            Layout.preferredHeight: 24
            active: root.QsWindow !== null
            sourceComponent: OverlayAnchor {
                state: LauncherState
            }
        }
    }

    RowLayout {
        id: right;
        anchors {
            right: parent.right;
            rightMargin: Config.bar_section_margin;
            verticalCenter: parent.verticalCenter;
        }
        spacing: Config.bar_section_spacing;

        Stats{ Layout.alignment: Qt.AlignVCenter; }
        SystemInformation{ Layout.alignment: Qt.AlignVCenter; }
    }
}
