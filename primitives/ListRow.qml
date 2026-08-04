import QtQuick
import QtQuick.Layouts
import "../config"

Rectangle {
    id: root

    default property alias content: row.data
    property bool highlighted: false
    property int pad_width: 8

    signal activated()

    width: ListView.view ? ListView.view.width : implicitWidth
    radius: 6
    color: highlighted ? Colors.overlay0 : "transparent"

    RowLayout {
        id: row
        anchors {
            fill: parent
            leftMargin: root.pad_width
            rightMargin: root.pad_width
        }
        spacing: 8
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        onEntered: root.ListView.view.currentIndex = index
        onClicked: root.activated()
    }
}
