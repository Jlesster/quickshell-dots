import QtQuick
import Quickshell
import Quickshell.Io
import "../primitives"
import "../config"

// [TODO] Make it a dropdown bar widget with pretty anims pls future me
Pill {
    id: root;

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
        id: show_anim;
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
        id: hide_anim;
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

    Item {
        id: content;
        implicitWidth: root.expanded ?
        Math.min(root.maxExpandedWidth,
            Math.max(root.minExpandedWidth, root.maxExpandedWidth)) : icon.implicitWidth;

        implicitHeight: Math.max(icon.implicitHeight, input.implicitHeight)

        Text {
            id: icon;
            visible: !root.expanded;
            color: Colors.lavender;
            font { family: Config.font_family; pixelSize: Config.font_size_small; bold: true; }
        }

        Item {
            visible: root.expanded;
            anchors.fill: parent;

            Text {
                id: prompt;
                anchors.verticalCenter: parent.verticalCenter;
                text: "";
                color: Colors.rosewater;
                font: input.font;
            }

            TextInput {
                id: input;
                anchors.fill: parent;
                anchors.leftMargin: Config.launcher_width;
                focus: root.expanded;
                color: Colors.red;
                font {
                    family: Config.font_family;
                    pixelSize: Config.font_size_small;
                    bold: true;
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
                    if(event.key === Qt.Key_Escape) {
                        text = "";
                        root.expanded = false;
                        event.accepted = true;
                    } else if(event.key === Qt.Key_Return) {
                        if(text.length > 0) Quickshell.execDetached(["sh", "-c", text]);
                        text = "";
                        root.expanded = false;
                        event.accepted = true;
                    } else if(event.key === Qt.Key_Tab) {
                        if(root.suggestion.length > 0) {
                            text = root.suggestion;
                            cursorPosition = text.length;
                            root.updateSuggestion(text);
                        }
                        event.accepted = true;
                    }
                }
                onTextEdited: root.updateSuggestion(text);
            }
        }
    }

    function updateSuggestion(text) {
        if(text.length === 0 || text.indexOf(" ") !== -1) {
            root.suggestion = "";
            return;
        }

        const lower = text.loLowerCase();
        let best = "";
        for(let i = 0; i < pathCommands.length; i++) {
            const c = pathCommands[i];
            if(c.toLowerCase().startsWith(lower) && (best === "" || c.length < best.length)) {
                best = c;
            }
        }
        root.suggestion = best;
    }
}
