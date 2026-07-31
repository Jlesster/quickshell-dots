import QtQuick
import "../config"

Item {
    id: root;
    onActiveChanged: console.log("dot", parent, "active ->", active)

    property bool active: false;
    property bool occupied: false;
    property color active_color: Colors.sky;
    property color filled_color: Colors.blue;
    property color inactive_color: Colors.overlay0;

    implicitWidth: Config.dot_cell_size;
    implicitHeight: Config.dot_cell_size;

    Rectangle {
        id: dot
        anchors.centerIn: parent

        width: Config.dot_size
        height: width
        radius: width/2

        color: root.active ? root.active_color : Colors.transparent;
        border.color: root.active ? root.active_color : (root.occupied ? root.filled_color : root.inactive_color);
        border.width: root.active ? 0 : Config.dot_border_thickness;

        Behavior on color { ColorAnimation { duration: 120 } }
        Behavior on border.color { ColorAnimation { duration: 120 } }
    }
}
