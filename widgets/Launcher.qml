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

    expanded: LauncherState.launcher_expanded
    maxExpandedWidth: Config.launcher_width
    maxExpandedHeight: Config.launcher_height
    pad: 4

    property string suggestion: ""
    property var pathCommands: []
    property var desktopApps: []
    property var results: []

    readonly property font uiFont: Qt.font({
            family: Config.font_family, pixelSize: Config.font_size_small, bold: true
    })
    readonly property bool showResults:
    LauncherState.launcher_expanded &&
    promptInput.text.length > 0 &&
    results.length > 0;

    Process {
        id: pathScanner
        command: ["bash", "-c", "compgen -c | sort -u"]
        stdout: StdioCollector {
            onStreamFinished: root.pathCommands = text.trim().split("\n").filter(c => c.length > 0)
        }
    }

    Component.onCompleted: {
        pathScanner.running = true
        reloadDesktopApps()
    }

    Connections {
        target: LauncherState
        function onLauncher_expandedChanged() {
            if(!LauncherState.launcher_expanded) root.reloadDesktopApps()
            else {
                promptInput.setText("")
                results = []
            }
        }
    }

    Connections {
        target: DesktopEntries.applications
        function onValuesChanged() { root.reloadDesktopApps() }
    }

    function reloadDesktopApps() {
        desktopApps = DesktopEntries.applications.values.map(a => (
                { name: a.name, icon: a.icon, entry: a }
        ))
    }

    function close() {
        LauncherState.launcher_expanded = false
    }

    function updateResults(typed) {
        if (typed.length === 0 || typed.indexOf(" ") !== -1) {
            results = []
            return
        }

        let scored = []
        if (typed.startsWith("/")) {
            const cmd = typed.substring(1)
            for (const c of pathCommands) {
                const score = Fuzzy.fuzzyMatch(cmd, c)
                if(score !== null) scored.push({
                        kind: "command",
                        label: c,
                        icon: "",
                        entry: null,
                        score
                })
            }
        } else {
            for(const app of desktopApps) {
                const score = Fuzzy.fuzzyMatch(typed, app.name)
                if(score !== null) scored.push({
                        kind: "app",
                        label: app.name,
                        icon: app.icon,
                        entry: app.entry,
                        score
                })
            }
        }
        scored.sort((a, b) => b.score - a.score)
        results = scored.slice(0, resultsList.maxVisibleResults)
    }

    function runResult(result) {
        if (result.kind === "app") result.entry.execute()
        else Quickshell.execDetached(["sh", "-c", result.label])
    }

    function runHighlightedOrTyped(typed) {
        if(resultsList.currentIndex >= 0) resultsList.activateCurrent()
        else if(typed.length > 0) {
            const cmd = typed.startsWith("/") ? typed.substring(1) : typed
            Quickshell.execDetached(["sh", "-c", cmd])
        }
        promptInput.text = "";
    }

    Item {
        Layout.fillWidth: true
        implicitHeight: Math.max(icon.implicitHeight, promptInput.implicitHeight)

        Text {
            id: icon
            visible: !LauncherState.launcher_expanded
            text: ""
            color: Colors.lavender
            font: root.uiFont
        }

        PromptInput {
            id: promptInput
            visible: LauncherState.launcher_expanded
            anchors.fill: parent
            active: LauncherState.launcher_expanded
            suggestion: root.suggestion
            font: root.uiFont

            onEdited: (t) => root.updateResults(t)
            onAccepted: (t) => { root.runHighlightedOrTyped(t); root.close() }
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
        visible: root.showResults
        model: root.results
        rowHeight: 32
        maxVisibleRows: 8
        scrollOff: Config.launcher_scroll_off
        Layout.fillHeight: true

        onActivated: (item) => { root.runResult(item); root.close() }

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
                    visible: modelData.kind === "command"
                    Layout.alignment: Qt.AlignVCenter
                    color: Colors.lavender
                    font: root.uiFont
                    text: ">_"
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
