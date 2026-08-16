import QtQuick
import "../state"

Item {
    id: root
    property string pillId: ""
    property Component expandedContent: null
    default property alias content: inner.data

    readonly property bool isExpanded:
    PillOverlayState.expanded && PillOverlayState.activePillId === pillId

    implicitWidth: inner.implicitWidth
    implicitHeight: inner.implicitHeight
    Item {
        id: inner
        implicitWidth: childrenRect.width
        implicitHeight: childrenRect.height
    }

    MouseArea {
        anchors.fill: parent
        onClicked: PillOverlayState.expand(root.pillId, root, root.expandedContent)
    }
}
