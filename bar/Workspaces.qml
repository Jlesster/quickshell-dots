import QtQuick
import "../config"
import "../services"
import "../primitives"

Item {
    id: root

    required property string outputName   // wl_output name — "DP-1", "eDP-1", etc.

    readonly property var tagState: DwlIpc.outputs[outputName] ?? {}
    readonly property int active_index: {
        const mask = tagState.seltags || 1;
        for (let i = 0; i < 9; i++)
            if (mask & (1 << i)) return i;
        return 0;
    }
    property int display_index: active_index

    onActive_indexChanged: if (!blob.dragging) display_index = active_index

    implicitWidth: Config.dot_cell_size * 9
    implicitHeight: Config.dot_cell_size

    Pill {
        Item {
            id: track
            implicitWidth: root.implicitWidth
            implicitHeight: root.implicitHeight

            Row {
                anchors.fill: parent

                Repeater {
                    model: 9
                    delegate: Item {
                        width: Config.dot_cell_size
                        height: Config.dot_cell_size

                        readonly property bool occupied:
                            ((root.tagState.occ || 0) & (1 << index)) !== 0

                        Rectangle {
                            anchors.centerIn: parent
                            width: Config.dot_size * 0.5
                            height: width
                            radius: width / 2
                            color: "transparent"
                            border.width: Config.dot_border_thickness
                            border.color: occupied ? Colors.overlay0 : Colors.base
                        }
                    }
                }
            }

            Rectangle {
                id: blob
                property bool dragging: false

                width: Config.dot_size
                height: Config.dot_size
                radius: width / 2
                color: Colors.sky
                y: (track.height - height) / 2

                Binding {
                    target: blob
                    property: "x"
                    value: root.display_index * Config.dot_cell_size + (Config.dot_cell_size - blob.width) / 2
                    when: !blob.dragging
                }

                Behavior on x {
                    NumberAnimation { duration: 150; easing.type: Easing.OutCubic }
                }
            }

            MouseArea {
                id: dragArea
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor

                readonly property real minX: (Config.dot_cell_size - blob.width) / 2
                readonly property real maxX: 8 * Config.dot_cell_size + minX

                function clampX(px) {
                    return Math.max(minX, Math.min(maxX, px))
                }

                onPressed: (mouse) => {
                    blob.dragging = true
                    blob.x = clampX(mouse.x - blob.width / 2)
                }
                onPositionChanged: (mouse) => {
                    if (pressed) blob.x = clampX(mouse.x - blob.width / 2)
                }
                onReleased: {
                    const raw = Math.round((blob.x - minX) / Config.dot_cell_size)
                    const clamped = Math.max(0, Math.min(8, raw))

                    blob.dragging = false
                    root.display_index = clamped
                    DwlIpc.setTag(root.outputName, clamped)
                }
            }
        }
    }
}
