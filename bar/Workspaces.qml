import QtQuick
import Quickshell.Hyprland
import "../config"
import "../primitives"

Item {
    id: root

    readonly property int active_index: (Hyprland.focusedWorkspace?.id ?? 1) - 1
    // display_index is what the blob actually renders at. It mirrors
    // active_index UNLESS we're mid-drag, in which case the drag owns it.
    property int display_index: active_index

    onActive_indexChanged: if (!blob.dragging) display_index = active_index

    implicitWidth: Config.dot_cell_size * 9
    implicitHeight: Config.dot_cell_size

    Pill {
        Item {
            id: track
            implicitWidth: root.implicitWidth
            implicitHeight: root.implicitHeight

            // ── Ticks: purely visual now, no MouseArea per-tile ──────────
            Row {
                anchors.fill: parent

                Repeater {
                    model: 9
                    delegate: Item {
                        width: Config.dot_cell_size
                        height: Config.dot_cell_size

                        readonly property bool occupied:
                        Hyprland.workspaces.values.find(w => w.id === index + 1) !== undefined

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
                    Hyprland.dispatch("hl.dsp.focus({ workspace = " + (clamped + 1) + " })")
                }
            }
        }
    }
}
