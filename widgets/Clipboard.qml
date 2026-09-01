import "fuzzy.js" as Fuzzy
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Widgets
import "../primitives"
import "../config"

ExpandablePill {
    id: root

    expanded: LauncherState.clipboard_expanded
    maxExpandedWidth: Config.clipboard_width
    pad: 4

    property string suggestion: ""
    property string currentFilter: ""
    property var clipboardEntries: []
    property var results: []

    readonly property font uiFont: Qt.font({
            family: Config.font_family, pixelSize: Config.font_size_small, bold: true
    })

    readonly property bool showResults:
    LauncherState.clipboard_expanded && results.length > 0;

    Process {
        id: cliphistScanner
        command: ["sh", "-c", "cliphist list"]
        stdout: StdioCollector {
            onStreamFinished: {
                root.clipboardEntries = text.trim()
                .split("\n")
                .filter(c => c.length > 0)
                root.updateResults(root.currentFilter)
            }
        }
    }

    Component.onCompleted: {
        cliphistScanner.running = true;
        reloadClips()
    }

    Connections {
        target: LauncherState
        function onClipboard_expandedChanged() {
            if(LauncherState.clipboard_expanded) root.reloadClips()
            else {
                root.currentFilter = ""
                updateResults("")
                promptInput.setText("")
            }
        }
    }

    function reloadClips() {
        cliphistScanner.running = true
    }

    function close() {
        LauncherState.clipboard_expanded = false
    }

    function updateResults(typed) {
        let scored = []
        if(typed.length === 0) {
            for(const clip of clipboardEntries) {
                scored.push({
                        kind: "clip",
                        label: clip,
                        icon: "",
                        index: parseInt(clip.split("\t")[0], 10),
                        score: 0
                })
            }
        } else {
            for(const clips of clipboardEntries) {
                const score = Fuzzy.fuzzyMatch(typed, clips)
                if(score !== null) scored.push({
                        kind: "clip",
                        label: clips,
                        icon: "",
                        index: parseInt(clips.split("\t")[0], 10),
                        score
                })
            }
        }
        scored.sort((a, b) => b.index - a.index)
        results = scored.slice(0, resultsList.maxVisibleResults)
    }

    function copyResult(result) {
        Quickshell.execDetached(
            ["sh", "-c", "cliphist decode " + result.label + " | wl-copy"]
        )
    }

    function copyHighlightedOrTyped(typed) {
        if(resultsList.currentIndex >= 0) resultsList.activateCurrent()
        else if(typed.length > 0 && results.length > 0) {
            resultsList.currentIndex = 0
            resultsList.activateCurrent()
        }
    }

    Item {
        Layout.fillWidth: true
        implicitHeight: Math.max(icon.implicitHeight, promptInput.implicitHeight)

        Text {
            id: icon
            visible: !LauncherState.clipboard_expanded
            text: ""
            color: Colors.lavender
            font: root.uiFont
        }

        PromptInput {
            id: promptInput
            visible: LauncherState.clipboard_expanded
            anchors.fill: parent
            active: LauncherState.clipboard_expanded
            suggestion: root.suggestion
            font: root.uiFont

            onEdited: (t) => { root.currentFilter = t; root.updateResults(t) }
            onAccepted: (t) => { root.copyHighlightedOrTyped(t); root.close(); }
            onCancelled: root.close()
            onTabPressed: {
                if(root.suggestion.length > 0) {
                    promptInput.setText(root.suggestion)
                    root.updateResults(root.suggestion)
                }
            }
            onMoveDown: resultsList.selectNext()
            onMoveUp: resultsList.selectPrev()
        }
    }

    SelectableList {
        id: resultsList
        visible: root.showResults && root.animsFinished
        model: root.results
        rowHeight: 32
        maxVisibleRows: Config.clipboard_rows
        scrollOff: Config.clipboard_scroll_off
        Layout.fillHeight: true
        opacity: root.animsFinished ? 1 : 0
        transform: Translate{ y: root.animsFinished ? 0 : 10 }

        Behavior on opacity {
            NumberAnimation { duration: 200; easing.type: Easing.OutExpo }
        }
        Behavior on y {
            NumberAnimation { duration: 200; easing.type: Easing.OutExpo }
        }

        onActivated: (item) => { root.copyResult(item); root.close(); }

        delegate: Component {
            ListRow {
                highlighted: ListView.isCurrentItem
                height: resultsList.rowHeight

                Item {
                    Layout.preferredHeight: resultsList.rowHeight - 10
                    Layout.preferredWidth: resultsList.rowHeight - 10
                    Layout.alignment: Qt.AlignVCenter

                    IconImage {
                        implicitSize: resultsList.rowHeight - 10
                        visible: modelData.icon.length > 0
                        anchors.centerIn: parent
                        source: modelData.icon.length > 0 ?
                        Quickshell.iconPath(modelData.icon, true) : ""
                    }
                }

                Text {
                    visible: modelData.kind === "clip"
                    Layout.alignment: Qt.AlignVCenter
                    color: Colors.lavender
                    font: root.uiFont
                    text: ""
                }
                Text {
                    horizontalAlignment: Text.AlignLeft
                    Layout.alignment: Qt.AlignVCenter
                    Layout.fillWidth: true
                    text: modelData.label
                    color: Colors.text
                    font: root.uiFont
                }
            }
        }
    }
}
