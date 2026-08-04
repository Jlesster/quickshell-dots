import QtQuick
import QtQuick.Layouts

Item {
    id: root

    property alias model: view.model
    property alias delegate: view.delegate
    property alias currentIndex: view.currentIndex
    property alias count: view.count

    property int scrollOff: 0
    property int rowHeight: 32
    property int maxVisibleRows: 8
    property bool animsEnabled: true

    signal activated(var item, int index)

    Layout.fillWidth: true
    Layout.preferredHeight: visible ? Math.min(view.count, maxVisibleRows) * rowHeight : 0
    implicitHeight: Layout.preferredHeight
    clip: true

    Behavior on Layout.preferredHeight {
        enabled: root.animsEnabled
        NumberAnimation { duration: 220; easing.type: Easing.OutExpo }
    }

    function selectNext() {
        if(view.count === 0) return
        view.currentIndex = (view.currentIndex + 1) % view.count
        ensureVisible(view.currentIndex)
    }

    function selectPrev() {
        if(view.count === 0) return
        view.currentIndex = (view.currentIndex - 1 + view.count) % view.count
        ensureVisible(view.currentIndex)
    }

    function activateCurrent() {
        if(view.currentIndex >= 0 && view.currentIndex < view.count)
        root.activated(view.model[view.currentIndex], view.currentIndex)
    }

    function ensureVisible(index) {
        if(index < 0 || !view.currentItem) return
        var itemTop = index * rowHeight
        var itemBottom = itemTop + rowHeight
        var viewHeight = view.height
        var contentTop = view.contentY
        var contentBottom = contentTop + viewHeight
        var scrollOffPx = scrollOff * rowHeight

        if(itemTop < contentTop + scrollOffPx) {
            view.contentY = Math.max(0, itemTop - scrollOffPx)
        } else if(itemBottom > contentBottom - scrollOffPx) {
            view.contentY = Math.min(
                view.contentHeight - viewHeight,
                itemBottom - viewHeight + scrollOffPx
            )
        }
    }

    ListView {
        id: view
        anchors.fill: parent
        interactive: false
        highlightMoveDuration: 0
        onModelChanged: currentIndex = count > 0 ? 0 : -1
    }
}
