import QtQuick
import "../primitives"
import "../config"
import "../widgets"
import "../services"

ExpandableBarPill {
    id: root
    pillId: "system_info"
    expandedContent: Component { SystemInfoPanel{} }

    Pill {
        id: pill
        height: 26
        hideBottomBorder: root.isExpanded
        bottomLeftRadius: root.isExpanded ? 0 : Config.pill_radius
        bottomRightRadius: root.isExpanded ? 0 : Config.pill_radius

        BluetoothService{}
        Separator{}
        // bottom rect anims
        Behavior on bottomLeftRadius { NumberAnimation {
                duration: 180; easing.type: Easing.OutExpo
            } }
        Behavior on bottomRightRadius { NumberAnimation {
                duration: 180; easing.type: Easing.OutExpo
            } }

        // clock
        Text {
            id: clock_date;
            color: Colors.sky;
            font {
                family: Config.font_family;
                pixelSize: Config.font_size_small;
                bold: true;
            }
            text: Qt.formatDateTime(new Date(), "ddd-dd");
        }
        Separator{}
        Text {
            id: clock_time;
            color: Colors.lavender;
            font {
                family: Config.font_family;
                pixelSize: Config.font_size_medium;
                bold: true;
            }
            text: Qt.formatDateTime(new Date(), "HH:mm");
        }
        Separator{}
        Text {
            id: clock_seconds;
            color: Colors.green;
            font {
                family: Config.font_family;
                pixelSize: Config.font_size_small;
                bold: true;
            }
            text: Qt.formatDateTime(new Date(), "ss");
        }

        // clock timer
        Timer {
            interval: 1000;
            running: true;
            repeat: true;
            onTriggered: {
                clock_date.text = Qt.formatDateTime(new Date(), "ddd-dd");
                clock_time.text = Qt.formatDateTime(new Date(), "HH:mm");
                clock_seconds.text = Qt.formatDateTime(new Date(), "ss");
            }
        }
    }
}
