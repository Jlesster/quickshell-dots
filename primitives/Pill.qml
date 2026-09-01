import QtQuick
import QtQuick.Layouts
import "../config"

Rectangle {
    id: root

    default property alias content: row.data

    property int pad_height: 0
    property int pad_width: 6
    property int spacing: 0
    property bool hideBottomBorder: false

    implicitWidth: row.implicitWidth + pad_width * 2
    implicitHeight: row.implicitHeight + pad_height * 2
    width: implicitWidth
    height: implicitHeight

    color: Config.pill_border_color
    radius: Config.pill_radius

    Rectangle {
        id: fill
        anchors {
            left: parent.left;   leftMargin: Config.pill_border_thickness
            right: parent.right; rightMargin: Config.pill_border_thickness
            top: parent.top;     topMargin: Config.pill_border_thickness
            bottom: parent.bottom;
            bottomMargin: root.hideBottomBorder ? 0 : Config.pill_border_thickness
        }
        color: Config.pill_bg_color
        radius: root.radius
        topLeftRadius: root.topLeftRadius
        topRightRadius: root.topRightRadius
        bottomLeftRadius: root.hideBottomBorder ? 0 : root.bottomLeftRadius
        bottomRightRadius: root.hideBottomBorder ? 0 : root.bottomRightRadius
    }

    RowLayout {
        id: row
        anchors {
            left: parent.left; leftMargin: root.pad_width
            right: parent.right; rightMargin: root.pad_width
            top: parent.top; topMargin: root.pad_height
            bottom: parent.bottom; bottomMargin: root.pad_height
        }
        spacing: root.spacing
    }
}
