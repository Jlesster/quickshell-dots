import QtQuick
import "../config"

Item {
    id: root

    property alias text: input.text
    property string suggestion: ""
    property bool active: false
    property font font: Qt.font({ family: Config.font_family, pixelSize: Config.font_size_small, bold: true })

    signal accepted(string text)
    signal cancelled()
    signal tabPressed()
    signal moveDown()
    signal moveUp()
    signal edited(string text)

    implicitHeight: input.implicitHeight

    Text {
        id: prompt
        anchors.verticalCenter: parent.verticalCenter
        text: ">"
        color: Colors.red
        font: input.font
    }

    Text {
        id: ghost
        anchors.verticalCenter: parent.verticalCenter
        x: input.contentWidth + prompt.contentWidth
        color: Colors.overlay1
        font: input.font
        text: (root.suggestion.length > input.text.length &&
            root.suggestion.toLowerCase().startsWith(input.text.toLowerCase()))
        ? root.suggestion.substring(input.text.length) : ""
    }

    TextInput {
        id: input
        anchors.fill: parent
        anchors.leftMargin: prompt.width + 2
        focus: root.active
        color: Colors.red
        font: root.font

        onActiveFocusChanged: if (!activeFocus && root.active) root.cancelled()

        cursorDelegate: Item {
            Rectangle {
                width: 2
                height: Config.font_size_small
                anchors.centerIn: parent
                color: Colors.red
                SequentialAnimation on opacity {
                    running: input.cursorVisible && input.activeFocus
                    loops: Animation.Infinite
                    NumberAnimation { from: 1; to: 0; duration: 500 }
                    PauseAnimation { duration: 500 }
                    NumberAnimation { from: 0; to: 1; duration: 500 }
                    PauseAnimation { duration: 500 }
                }
            }
        }

        Keys.onPressed: (event) => {
            if (event.key === Qt.Key_Escape) {
                root.cancelled(); text = ""; event.accepted = true
            } else if (event.key === Qt.Key_Return) {
                root.accepted(text); event.accepted = true
            } else if (event.key === Qt.Key_Tab) {
                root.tabPressed(); event.accepted = true
            } else if (event.key === Qt.Key_Down) {
                root.moveDown(); event.accepted = true
            } else if (event.key === Qt.Key_Up) {
                root.moveUp(); event.accepted = true
            }
        }
        onTextEdited: root.edited(text)
    }

    function setText(t) { input.text = t; input.cursorPosition = t.length }
}
