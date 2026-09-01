pragma Singleton
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    // outputName -> { occ, seltags, sel, urg, layout }
    property var outputs: ({})

    Process {
        id: watcher
        command: ["stdbuf", "-oL", "dwlmsg", "-w"]
        running: true
        onRunningChanged: console.log("[DwlIpc] running:", running)
        onExited: (code, status) => console.log("[DwlIpc] exited code:", code, "status:", status)
        stdout: SplitParser {
            onRead: (line) => { root.handleLine(line) }
        }
    }

    function handleLine(line) {
        const parts = line.trim().split(/\s+/);
        if (parts.length < 2) return;
        const output = parts[0];
        const field = parts[1];

        // reassign, don't mutate in place — nested property writes on `var`
        // won't propagate through bindings, same class of issue you hit
        // with LauncherState imperative assignment
        const next = Object.assign({}, root.outputs);
        if (!next[output]) next[output] = {};

        if (field === "tags" && parts.length >= 6) {
            next[output].occ     = parseInt(parts[2]);
            next[output].seltags = parseInt(parts[3]);
            next[output].sel     = parseInt(parts[4]);
            next[output].urg     = parseInt(parts[5]);
        } else if (field === "layout") {
            next[output].layout = parts.slice(2).join(" ");
        }

        root.outputs = next;
    }

    function setTag(output, index) {
        let ops = "";
        for (let i = 0; i < 9; i++)
            ops += (i === index ? "+" : "-");
        setProc.command = ["dwlmsg", "-o", output, "-s", "-t", "!0" + ops];
        setProc.running = true;
    }
    Process { id: setProc }
}
