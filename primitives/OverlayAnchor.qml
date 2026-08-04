import QtQuick
import Quickshell

Item {
    id: root
    property alias mouseArea: mouseArea
    property var state
    property int _stableCount: 0

    function updateAnchor() {
        if (!root.QsWindow) return false
        const r = root.mapToItem(root.QsWindow.contentItem, 0, 0, width, height)
        if (r.width <= 0 || r.height <= 0) return false

        const same = r.x === state.anchorX && r.y === state.anchorY
                  && r.width === state.anchorWidth && r.height === state.anchorHeight

        state.anchorX = r.x
        state.anchorY = r.y
        state.anchorWidth = r.width
        state.anchorHeight = r.height

        _stableCount = same ? _stableCount + 1 : 0
        return _stableCount >= 3
    }

    Timer {
        interval: 16
        running: true
        repeat: true
        onTriggered: if (root.updateAnchor()) stop()
    }

    onXChanged: updateAnchor()
    onYChanged: updateAnchor()
    onWidthChanged: updateAnchor()
    onHeightChanged: updateAnchor()

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        visible: !state.expanded
        onClicked: state.expanded = !state.expanded
    }
}
