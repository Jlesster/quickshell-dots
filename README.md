# Quickshell Config — A Beginner's Tour

This directory is a [Quickshell](https://quickshell.org/) configuration: a
status bar, popups, and a couple of utility windows for a Hyprland (Wayland)
desktop. Everything in here is written in **QML** (Qt Modeling Language), the
declarative UI language Qt uses.

If you've never touched QML or Quickshell before, read this top-to-bottom once.
After that the per-file comments in each `.qml` will make sense.

---

## 1. What is Quickshell?

Quickshell is a *shell for Wayland compositors* (it talks natively to Hyprland,
Niri, Sway, etc.). Instead of configuring your bar in a static config file
like `waybar`, you build it out of normal Qt widgets and QML components, and
Quickshell hosts them as real Wayland surfaces.

The most important things Quickshell gives you on top of plain Qt:

- **`ShellRoot`** — the top-level QML object. The engine loads whatever is
  inside `ShellRoot` and treats it as your shell.
- **`PanelWindow`** — a panel-shaped Wayland surface. It has `anchors` (left,
  right, top, bottom), can reserve a screen edge with `exclusiveZone`, and
  doesn't get a window decoration. This is what the bar uses.
- **`PopupWindow`** — a floating popup surface that is positioned relative to
  another window. Quickshell handles the focus stealing, the layering, and the
  close-on-outside-click for you. Used for the launcher, clipboard, etc.
- **`IpcHandler`** — exposes QML methods as IPC endpoints. Anything calling
  `qs ipc call launcher toggle` from a shell hits the matching `function toggle`
  in the matching `IpcHandler { target: "launcher" }`. This is how keybindings
  (set in your Hyprland config) talk to the bar.
- **`Variants`** — instantiates a child component once per monitor. Combined
  with `model: Quickshell.screens`, it gives you a separate `Bar` on every
  connected display.
- **`Hyprland.*`** — a property namespace that mirrors Hyprland's IPC
  (`Hyprland.workspaces`, `Hyprland.monitors`, `Hyprland.dispatch(...)`).
- **`Quickshell.Io.Process`** — a `QObject` that runs an external command.
  Anything you'd otherwise shell out for (battery level, network status, a
  playerctl call) goes through here.
- **`Quickshell.Services.Mpris`** — live metadata for whatever media player is
  running. `MprisController.currentPlayer.playbackState` and friends.

## 2. What is QML?

QML is a *declarative* language. You describe what the scene tree looks like
and how it behaves; the engine does the rest. The mental model is JSON +
JavaScript + a few small extensions for reactive bindings.

### A 30-second example

```qml
import QtQuick
import Quickshell

PanelWindow {
    id: root
    width: 200
    height: 40
    anchors { left: true; top: true }

    Rectangle {
        anchors.fill: parent
        color: hover.containsMouse ? "dodgerblue" : "gray"
        radius: 8

        Text {
            anchors.centerIn: parent
            text: "hi"
            color: "white"
        }

        MouseArea {
            id: hover
            anchors.fill: parent
            hoverEnabled: true
        }
    }
}
```

That declares a panel window with one rectangle, one text label, and a
hover-aware mouse area. Save it as `shell.qml`, point `quickshell` at this
directory, and a small blue bar appears on the top-left of your screen.

### Key QML concepts used heavily in this config

- **Properties**: `id: root` and `width: 200` are *property assignments*. Every
  visual object is just a bag of properties. You can declare your own:
  `property int cpu: 0`.
- **`readonly` properties**: `readonly property bool horiz: ...` — cannot be
  reassigned after construction. Used for derived values.
- **Aliases**: `default property alias content: row.data` lets you write
  `<Pill> <Text/> <Text/> </Pill>` and have the children flow into `row.data`.
- **Reactive bindings**: `color: hover.containsMouse ? "blue" : "gray"` is
  *re-evaluated* whenever `hover.containsMouse` changes. Bindings are not
  functions; they are pure expressions tied to their dependencies. This is the
  single most important QML idea.
- **`Component.onCompleted`**: code that runs once when the object is built.
- **`Behavior on <property>`**: an animation that runs *every time* that
  property changes by binding. `Behavior on opacity { NumberAnimation { ... } }`
  gives you a free fade-out whenever `opacity` is bound to something.
- **Layouts**: `Row`, `Column`, `RowLayout`, `ColumnLayout`, `Grid` — the
  layout primitives Qt ships. The `-Layout` variants understand `Layout.*`
  attached properties (e.g. `Layout.fillWidth`).
- **`Repeater`**: instantiates a delegate N times over a model. Inside
  `delegate:`, the magic properties `index` and `modelData` are injected.
  With `model: Config.wsCount` you get 9 cells; with `model: [{...}, {...}]`
  you get one delegate per object literal.
- **`required property`**: marks a property that *must* be supplied by the
  parent. Replaces the old `property var` + hope-for-the-best pattern.
- **Inline `component Foo: Rectangle { ... }`**: defines a reusable component
  *inline* in the parent file. Used in `Bar.qml` for `Island`, `LaunchIconButton`,
  and friends so the bar can compose its own building blocks.
- **Singletons**: a QML file marked `pragma Singleton` plus an entry in
  `qmldir` is accessible by name from anywhere. `Colors` and `Config` are
  singletons. The `qsconfig.json` file tells Quickshell which files are
  singletons.
- **`SplitParser`**: a special `Process.stdout` that splits incoming bytes by
  newlines and fires `onRead(data)` per line. Almost every external command in
  this config uses it.
- **Creating a one-off process**: `Qt.createQmlObject('import Quickshell.Io;
  Process { command: [...]; running: true }', root)` lets you spawn a process
  without declaring it as a member. Used for "fire and forget" commands like
  "play this track" or "delete this clipboard entry".

## 3. How this config is organized

```
quickshell/
├── shell.qml                ← entry point (Quickshell loads this first)
├── qmldir                   ← type registry (which .qml file = which component)
├── qsconfig.json            ← tells Quickshell which .qml files are singletons
├── Colors.qml               ← singleton: color palette
├── Config.qml               ← singleton: all tunable numbers (sizes, durations)
├── State.qml                ← singleton: tiny shared mutable state + signals
│
├── Bar.qml                  ← the actual bar (one instance per monitor)
│
├── BattIcon.qml             ← battery glyph + %
├── CircularStat.qml         ← segmented meter used for cpu/mem/vol
├── ClockColumn.qml          ← time readout + weekday dot strip
├── MediaIcon.qml            ← play/pause + animated gif while playing
├── NetIcon.qml              ← wifi/ethernet icon
├── Pill.qml                 ← generic rounded container
├── RunButton.qml            ← the ">" button that opens the run pill
├── SidebarDivider.qml       ← hairline divider
├── StatsColumn.qml          ← cpu/mem/vol meters in the bar
├── WorkspacesColumn.qml     ← workspace track with sliding highlight
│
├── ClipboardPopup.qml       ← :clipboard popup
├── Launcher.qml             ← :launcher popup (pinned + fuzzy search)
├── RunPill.qml              ← :run popup (one-off command runner)
├── SystemPopup.qml          ← :system popup (stats + toggles + power)
├── VolumeOsd.qml            ← transient volume toast
├── VolumeSliderPopup.qml    ← the hover-popping volume slider
│
├── assets/                  ← gifs used as decorative accents
│   ├── audio_nobg.gif
│   ├── crumb-crumbtoast.gif
│   └── drums.gif
└── scripts/                 ← external helpers (called via Process)
    ├── cpu.sh
    ├── net.sh
    ├── parse-desktops.py   ← .desktop file scanner for the launcher
    └── ...
```

### Entry flow

1. `quickshell` is launched and pointed at this directory.
2. It reads `shell.qml` first.
3. `shell.qml` is a `ShellRoot` with a `Variants` over `Quickshell.screens`,
   so for each connected display it instantiates one `Bar {}`.
4. `Bar.qml` is a `PanelWindow` — it gets its own Wayland surface, reserves a
   strip of the screen edge, and lays out a vertical (or horizontal) stack of
   "island" capsules. Inside each island live the small modules
   (`WorkspacesColumn`, `MediaIcon`, etc.) and the popup handles.

### Singletons

- **`Colors`** — raw palette + semantic aliases. Edit colors here, the whole
  bar updates.
- **`Config`** — every tunable number, plus font choice, asset paths, and a
  helper function `s(px)` that multiplies by `uiScale`. The point of `Config`
  is that resizing the bar should be a one-line change.
- **`State`** — a tiny bag of mutable flags shared between components
  (`State.touchpadEnabled`, `State.osdVisible`, etc.) plus a `showOsd` signal.
  Used for the few cases where a property has to live outside a single file.

### How an outside keybinding reaches the bar

Say you have in your Hyprland config:

```
bind , exec, qs ipc call launcher toggle
```

When you press `,`, `qs ipc` connects to Quickshell's IPC socket and calls
the function named `toggle` on the `IpcHandler` whose `target` is
`"launcher"`. In `Bar.qml` you can see those four handlers, one per popup:

```qml
IpcHandler {
    function toggle() { ... launcher.visible = !launcher.visible; }
    target: "launcher"
}
```

That's the whole bridge.

### How a polled value (e.g. battery) flows

1. A `Process` runs a command like `cat /sys/class/power_supply/BAT1/capacity`.
2. `SplitParser.onRead` parses the line and assigns the result to a property
   on the parent (`root.capacity = parseInt(data.trim())`).
3. Bindings downstream (`text: root.capacity + "%"`, `color: root.low ?
   Colors.red : ...`) re-evaluate automatically.
4. A `Timer` with `repeat: true` and `interval: Config.battPollMs` re-fires
   the process.

That's the whole pattern. You'll see it repeated in `BattIcon`, `NetIcon`,
`StatsColumn`, `MediaIcon`, and `SystemPopup`.

## 4. Things that surprised me when I learned this

- **`Behavior` is per-property**: `Behavior on scale { ... }` only animates
  changes to `scale` of *that* object, not of its children.
- **Property bindings are not "set once"**: if you write `text: foo.value`,
  QML keeps watching `foo.value` and re-renders forever. If you need
  one-shot assignment, use `Component.onCompleted` or a function.
- **`anchors.fill: parent` requires the parent to have a known size** — if
  you put it inside a `Column`/`Row` it'll silently get 0×0. Use a `Layout`
  variant when the parent is a layout, not a positional one.
- **`required property var modelData`** in a delegate is how you tell QML
  "yes, I really do want the row's data as `modelData`." Without it, you're
  relying on a context property that newer Qt versions warn about.
- **`Qt.callLater(() => ...)`** defers the call to the next event loop tick.
  It is the standard workaround for "I want to set this property and then
  focus the thing that depends on it" — the focus won't work if the object
  isn't fully constructed yet.

## 5. Where to start reading

If you want to make a change, here's a sensible order:

1. `Config.qml` — change a number, see it move.
2. `Colors.qml` — change a color, watch the whole bar re-tint.
3. `BattIcon.qml` or `NetIcon.qml` — the smallest "polled value" examples.
4. `WorkspacesColumn.qml` — a real Hyprland integration with a sliding
   highlight, all done in 170 lines.
5. `Launcher.qml` — the most complex file; fuzzy search, .desktop scanning,
   per-result icons, focus grabbing, two view modes.

Happy hacking.
