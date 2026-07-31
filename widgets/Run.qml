import QtQuick
import Quickshell
import Quickshell.Io
import "../primitives"
import "../config"

Pill {
    id: root
    property bool expanded: false
    property string suggestion: ""
    property var pathCommands: []

    property int minExpandedWidth: 60
    property int maxExpandedWidth: 260

    visible: true;

    transform: Scale {
        id:crt_scale;
        origin.x: root.width / 2;
        origin.y: root.height / 2;
        xScale: 0;
        yScale: 0;
    }

    onExpandedChanged: {
        if(expanded) {
            hide_anim.stop();
            root.visible = true;
            show_anim.start();
        } else {
            show_anim.stop();
            hide_anim.start();
        }
    }

    ParallelAnimation {
        id:show_anim;
        NumberAnimation {
            target: crt_scale;
            property: "xScale";
            from: 0; to: 1;
            duration: 330;
            easing.type: Easing.OutExpo;
        }
        NumberAnimation {
            target: crt_scale;
            property: "yScale";
            from: 0; to: 1;
            duration: 220;
            easing.type: Easing.OutExpo;
        }
    }
    ParallelAnimation {
        id:hide_anim;
        NumberAnimation {
            target: crt_scale;
            property: "yScale";
            from: 1; to: 0;
            duration: 220;
            easing.type: Easing.OutExpo;
        }
        NumberAnimation {
            target: crt_scale;
            property: "xScale";
            from: 1; to: 0;
            duration: 330;
            easing.type: Easing.OutExpo;
        }
    }

    // Populate the command list once at startup instead of shelling out per keystroke.
    Process {
        id: pathScanner
        command: ["bash", "-c", "compgen -c | sort -u"]
        stdout: StdioCollector {
            onStreamFinished: {
                root.pathCommands = text.trim().split("\n").filter(c => c.length > 0);
            }
        }
    }

    Component.onCompleted: pathScanner.running = true

    Item {
        id: content
        implicitWidth: root.expanded
        ? Math.min(root.maxExpandedWidth,
            Math.max(root.minExpandedWidth, input.contentWidth + ghost.paintedWidth + 12))
        : icon.implicitWidth
        implicitHeight: Math.max(icon.implicitHeight, input.implicitHeight)

        Behavior on implicitWidth {
            NumberAnimation { duration: 120; easing.type: Easing.OutCubic }
        }

        Text {
            id: icon
            visible: !root.expanded
            color: Colors.lavender
            font { family: Config.font_family; pixelSize: Config.font_size_small; bold: true }
        }

        MouseArea {
            anchors.fill: parent
            visible: !root.expanded
            onClicked: root.expanded = true
        }

        Item {
            visible: root.expanded
            anchors.fill: parent

            Text {
                id: prompt;
                anchors.verticalCenter: parent.verticalCenter;
                text: ">";
                color: Colors.red;
                font: input.font;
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
                anchors.leftMargin: prompt.width + 2;
                focus: root.expanded
                color: Colors.red
                font {
                    family: Config.font_family
                    pixelSize: Config.font_size_small
                    bold: true
                }

                cursorDelegate: Item {
                    Rectangle {
                        width: 2;
                        height: Config.font_size_small;
                        anchors.centerIn: parent;
                        color: Colors.red;
                        SequentialAnimation on opacity {
                            running: input.cursorVisible && input.activeFocus;
                            loops: Animation.Infinite;
                            NumberAnimation { from: 1; to: 0; duration: 500; }
                            PauseAnimation { duration: 500; }
                            NumberAnimation { from: 0; to: 1; duration: 500; }
                            PauseAnimation { duration: 500; }
                        }
                    }
                }

                Keys.onPressed: (event) => {
                    if (event.key === Qt.Key_Escape) {
                        text = "";
                        root.expanded = false;
                        event.accepted = true;
                    } else if (event.key === Qt.Key_Return) {
                        if (text.length > 0) Quickshell.execDetached(["sh", "-c", text]);
                        text = "";
                        root.expanded = false;
                        event.accepted = true;
                    } else if (event.key === Qt.Key_Tab) {
                        if (root.suggestion.length > 0) {
                            text = root.suggestion;
                            cursorPosition = text.length;
                            root.updateSuggestion(text);
                        }
                        event.accepted = true;
                    }
                }
                onTextEdited: root.updateSuggestion(text)
            }
        }
    }

    function updateSuggestion(typed) {
        // Only complete the command itself, not arguments after a space.
        if (typed.length === 0 || typed.indexOf(" ") !== -1) {
            root.suggestion = "";
            return;
        }
        const lower = typed.toLowerCase();
        let best = "";
        for (let i = 0; i < pathCommands.length; i++) {
            const c = pathCommands[i];
            if (c.toLowerCase().startsWith(lower) && (best === "" || c.length < best.length)) {
                best = c;
            }
        }
        root.suggestion = best;
    }
}
