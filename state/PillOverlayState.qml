pragma Singleton
import QtQuick

QtObject {
    property bool expanded: false
    property real anchorX: 0
    property real anchorY: 0
    property real anchorWidth: 0
    property real anchorHeight: 0
    property Component activeContent: null
    property string activePillId: ""

    function expand(pillId, anchorItem, contentComponent) {
        if(expanded && activePillId == pillId) { collapse(); return; }
        var pos = anchorItem.mapToItem(null, 0, 0)
        anchorX = pos.x
        anchorY = pos.y
        anchorWidth = anchorItem.width
        anchorHeight = anchorItem.height
        activeContent = contentComponent
        activePillId = pillId
        expanded = true
    }

    function collapse() {
        expanded = false
        activePillId = ""
        activeContent = null
    }
}
