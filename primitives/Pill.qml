import QtQuick
import QtQuick.Layouts
import "../config"

Rectangle {
    id: root

    default property alias content: row.data

    property int pad_height: 0
    property int pad_width: 6
    property int spacing: 0

    implicitWidth: row.implicitWidth + pad_width * 2
    implicitHeight: row.implicitHeight + pad_height * 2

    color: Config.pill_bg_color
    border.color: Config.pill_border_color
    border.width: Config.pill_border_thickness
    radius: Config.pill_radius

    RowLayout {
        id: row
        anchors.centerIn: parent
        spacing: root.spacing
    }
}
