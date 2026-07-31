# Quickshell API Reference

> A complete reference for every Quickshell QML module installed on this machine.
>
> - **Quickshell version**: `0.3.0` (revision `68c2c85c33845385f7ab8147b32f1450b1e468e0`, packaged as `quickshell-git` from AUR)
> - **Source paths**:
>   - Runtime modules: `/usr/lib/qt6/qml/Quickshell/`
>   - Plugin shared objects: `/usr/lib/qt6/qml/Quickshell/<module>/<plugin>.so`
>   - Reference qmltypes: `/usr/lib/qt6/qml/Quickshell/<module>/*.qmltypes`
> - **Qt version**: Qt 6.11.1 (header `/usr/include/qt6/QtWaylandCompositor/`); some types require Qt ≥ 6.7 (`ClippingRectangle`).
> - **Generated from**: every `.qmltypes` and `.qml` file in the install tree, plus the eight inline `.qml` source files in `Quickshell/Io/` and `Quickshell/Widgets/`.

Property/signal/method signatures mirror the values recorded in `*.qmltypes` files. Where the type is from another Quickshell module, the module prefix is preserved (e.g. `qs::pipewire::PwNodeIface`).

---

## Table of Contents

1. [Module dependency graph](#module-dependency-graph)
2. [Quickshell (core)](#1-quickshell-core-module-quickshell)
3. [Quickshell._Window](#2-quickshell_window-module-quickshell_window)
4. [Quickshell.Widgets](#3-quickshellwidgets-module-quickshellwidgets)
5. [Quickshell.Io](#4-quickshellio-module-quickshellio)
6. [Quickshell.Networking](#5-quickshellnetworking-module-quickshellnetworking)
7. [Quickshell.Bluetooth](#6-quickshellbluetooth-module-quickshellbluetooth)
8. [Quickshell.DBusMenu](#7-quickshelldbusmenu-module-quickshelldbusmenu)
9. [Quickshell.X11](#8-quickshellx11-module-quickshellx11)
10. [Quickshell.WindowManager](#9-quickshellwindowmanager-module-quickshellwindowmanager)
11. [Quickshell.Wayland](#10-quickshellwayland-module-quickshellwayland)
12. [Quickshell.Wayland._BackgroundEffect](#11-quickshellwayland_backgroundeffect)
13. [Quickshell.Wayland._IdleInhibitor](#12-quickshellwayland_idleinhibitor)
14. [Quickshell.Wayland._IdleNotify](#13-quickshellwayland_idlenotify)
15. [Quickshell.Wayland._Screencopy](#14-quickshellwayland_screencopy)
16. [Quickshell.Wayland._ShortcutsInhibitor](#15-quickshellwayland_shortcutsinhibitor)
17. [Quickshell.Wayland._ToplevelManagement](#16-quickshellwayland_toplevelmanagement)
18. [Quickshell.Wayland._WlrLayerShell](#17-quickshellwayland_wlrlayershell)
19. [Quickshell.Hyprland](#18-quickshellhyprland-module-quickshellhyprland)
20. [Quickshell.Hyprland._FocusGrab](#19-quickshellhyprland_focusgrab)
21. [Quickshell.Hyprland._GlobalShortcuts](#20-quickshellhyprland_globalshortcuts)
22. [Quickshell.Hyprland._Ipc](#21-quickshellhyprland_ipc)
23. [Quickshell.Hyprland._SurfaceExtensions](#22-quickshellhyprland_surfaceextensions)
24. [Quickshell.I3](#23-quickshelli3-module-quickshelli3)
25. [Quickshell.I3._Ipc](#24-quickshelli3_ipc)
26. [Quickshell.Services.Greetd](#25-quickshellservicesgreetd)
27. [Quickshell.Services.Mpris](#26-quickshellservicesmpris)
28. [Quickshell.Services.Notifications](#27-quickshellservicesnotifications)
29. [Quickshell.Services.Pam](#28-quickshellservicespam)
30. [Quickshell.Services.Pipewire](#29-quickshellservicespipewire)
31. [Quickshell.Services.Polkit](#30-quickshellservicespolkit)
32. [Quickshell.Services.SystemTray](#31-quickshellservicessystemtray)
33. [Quickshell.Services.UPower](#32-quickshellservicesupower)
34. [Reading guide](#reading-guide)

---

## Module dependency graph

| Module | Plugin file | Depends on |
| ------ | ----------- | ---------- |
| `Quickshell` (core) | `quickshell-coreplugin` | `QtQuick`, `Quickshell._Window` |
| `Quickshell._Window` | `quickshell-windowplugin` | `Quickshell`, `QtQuick` |
| `Quickshell.Widgets` | `quickshell-widgetsplugin` | `QtQuick` |
| `Quickshell.Io` | `quickshell-ioplugin` | `Quickshell`, `QtQuick` |
| `Quickshell.Networking` | `quickshell-networkplugin` | `Quickshell`, `QtQml` |
| `Quickshell.Bluetooth` | `quickshell-bluetoothplugin` | `QtQml` |
| `Quickshell.DBusMenu` | `quickshell-dbusmenuplugin` | `Quickshell`, `QtQuick` |
| `Quickshell.WindowManager` | `quickshell-windowmanagerplugin` | `Quickshell`, `QtQuick` |
| `Quickshell.X11` | `quickshell-x11plugin` | `QtQuick` |
| `Quickshell.Wayland` | `quickshell-waylandplugin` | `Quickshell`, `QtQuick` (re-exports all `_Wayland._*` submodules) |
| `Quickshell.Wayland._BackgroundEffect` | `quickshell-wayland-background-effectplugin` | `QtQuick` |
| `Quickshell.Wayland._IdleInhibitor` | `quickshell-wayland-idle-inhibitplugin` | `Quickshell`, `QtQuick` |
| `Quickshell.Wayland._IdleNotify` | `quickshell-wayland-idle-notifyplugin` | `Quickshell`, `QtQuick` |
| `Quickshell.Wayland._Screencopy` | `quickshell-wayland-screencopyplugin` | `QtQuick` |
| `Quickshell.Wayland._ShortcutsInhibitor` | `quickshell-wayland-shortcuts-inhibitplugin` | `Quickshell`, `QtQuick` |
| `Quickshell.Wayland._ToplevelManagement` | `quickshell-wayland-toplevel-managementplugin` | `Quickshell`, `Quickshell.Wayland`, `QtQuick` |
| `Quickshell.Wayland._WlrLayerShell` | `quickshell-wayland-layershellplugin` | `Quickshell`, `Quickshell.Wayland`, `QtQuick` |
| `Quickshell.Hyprland` | `quickshell-hyprlandplugin` | (re-exports Hyprland submodules) |
| `Quickshell.Hyprland._FocusGrab` | `quickshell-hyprland-focus-grabplugin` | `Quickshell`, `QtQuick` |
| `Quickshell.Hyprland._GlobalShortcuts` | `quickshell-hyprland-global-shortcutsplugin` | `QtQuick` |
| `Quickshell.Hyprland._Ipc` | `quickshell-hyprland-ipcplugin` | `Quickshell`, `QtQuick` |
| `Quickshell.Hyprland._SurfaceExtensions` | `quickshell-hyprland-surface-extensionsplugin` | `QtQuick` |
| `Quickshell.I3` | `quickshell-i3plugin` | (re-exports `I3._Ipc`) |
| `Quickshell.I3._Ipc` | `quickshell-i3-ipcplugin` | `Quickshell`, `QtQuick` |
| `Quickshell.Services.Greetd` | `quickshell-service-greetdplugin` | `QtQuick` |
| `Quickshell.Services.Mpris` | `quickshell-service-mprisplugin` | `Quickshell` |
| `Quickshell.Services.Notifications` | `quickshell-service-notificationsplugin` | `Quickshell`, `QtQuick` |
| `Quickshell.Services.Pam` | `quickshell-service-pamplugin` | `QtQuick` |
| `Quickshell.Services.Pipewire` | `quickshell-service-pipewireplugin` | `Quickshell`, `QtQuick` |
| `Quickshell.Services.Polkit` | `quickshell-service-polkitplugin` | `QtQuick` |
| `Quickshell.Services.SystemTray` | `quickshell-service-statusnotifierplugin` | `Quickshell`, `Quickshell.DBusMenu`, `QtQuick` |
| `Quickshell.Services.UPower` | `quickshell-service-upowerplugin` | `Quickshell` |

The leading underscore prefix in modules like `Quickshell._Window` and `Quickshell.Hyprland._FocusGrab` is convention for "internal/auto-imported" submodules. They are auto-imported by their parent module — you only need `import Quickshell` in your QML.

---

## 1. Quickshell (core) — module `Quickshell`

Base plugin for global access, property retention, clocks, regions, menus, etc.

### `Quickshell.Icon` — built-in image provider

Quickshell installs the `Quickshell.Icon` image provider, registered globally. Use it like:

```qml
Image { source: "icon://system/folder" }
```

(The type has no JavaScript-facing API in qmltypes; image URLs are constructed by the provider's rules.)

### `Quickshell.qmlGlobal` (singleton `Quickshell`)

> **Import**: `import Quickshell` (re-exports `Quickshell._Window` automatically).
> **Header ref**: `qmlglobal.hpp`.

| Property | Type | Read | Write | Notify | Notes |
| -------- | ---- | ---- | ----- | ------ | ----- |
| `processId` | `int` | ✓ |   |   | PID of the shell process. |
| `instanceId` | `QString` | ✓ |   |   | Unique per-shell instance. |
| `shellId` | `QString` | ✓ |   |   | Per-shell config identity. |
| `appId` | `QString` | ✓ |   |   | Wayland `app_id` of the compositor role. |
| `launchTime` | `QDateTime` | ✓ |   |   |   |
| `screens` | `QuickshellScreenInfo` (model) | ✓ |   | `screensChanged` | List of `QuickshellScreenInfo`. |
| `shellDir` | `QString` | ✓ |   |   | Absolute path to the config directory. |
| `configDir` | `QString` | ✓ |   |   | Config directory (XDG-aware). |
| `shellRoot` | `QString` | ✓ |   |   | The QML file loaded for the shell. |
| `workingDirectory` | `QString` | ✓ | ✓ | `workingDirectoryChanged` | Working directory used by `Process`. |
| `watchFiles` | `bool` | ✓ | ✓ | `watchFilesChanged` | Reload shell when files change. |
| `clipboardText` | `QString` | ✓ | ✓ | `clipboardTextChanged` | Read/write clipboard text. |
| `dataDir` | `QString` | ✓ |   |   | `XDG_DATA_HOME/quickshell`. |
| `stateDir` | `QString` | ✓ |   |   | `XDG_STATE_HOME/quickshell`. |
| `cacheDir` | `QString` | ✓ |   |   | `XDG_CACHE_HOME/quickshell`. |

| Signal | Args |
| ------ | ---- |
| `lastWindowClosed()` | |
| `reloadCompleted()` | |
| `reloadFailed(errorString)` | `errorString: QString` |
| `screensChanged()` | |
| `workingDirectoryChanged()` | |
| `watchFilesChanged()` | |
| `clipboardTextChanged()` | |

| Method | Returns | Args | Notes |
| ------ | ------- | ---- | ----- |
| `onClipboardChanged(mode)` | `void` | `mode: QClipboard::Mode` | |
| `reload(hard)` | `void` | `hard: bool` | Soft vs hard reload. |
| `env(variable)` | `QVariant` | `variable: QString` | Read an env var. |
| `execDetached(command)` | `void` | `command: QString` | Spawn detached process (string cmd). |
| `execDetached(context)` | `void` | `context: ProcessContext` | Spawn detached process (context). |
| `iconPath(icon)` | `QString` | `icon: QString` | Resolve icon path. |
| `iconPath(icon, check)` | `QString` | `icon: QString, check: bool` | |
| `iconPath(icon, fallback)` | `QString` | `icon: QString, fallback: QString` | |
| `hasThemeIcon(icon)` | `bool` | `icon: QString` | |
| `shellPath(path)` | `QString` | `path: QString` | Resolve under shell dir. |
| `configPath(path)` | `QString` | `path: QString` | Resolve under config dir. |
| `dataPath(path)` | `QString` | `path: QString` | Resolve under data dir. |
| `statePath(path)` | `QString` | `path: QString` | Resolve under state dir. |
| `cachePath(path)` | `QString` | `path: QString` | Resolve under cache dir. |
| `inhibitReloadPopup()` | `void` | | Stops the "config reloaded — restart your apps" toast. |
| `hasVersion(major, minor)` | `bool` | `major: int, minor: int` | Quickshell version gate. |
| `hasVersion(major, minor, features)` | `bool` | `major: int, minor: int, features: QStringList` | |
| `hasQtVersion(major, minor)` | `bool` | `major: int, minor: int` | Qt version gate. |

### `QuickshellScreenInfo` — `QObject`

> **Header ref**: `qmlscreen.hpp`.

| Property | Type | Notes |
| -------- | ---- | ----- |
| `name` | `QString` (RO) | EDID name. |
| `model` | `QString` (RO) | |
| `serialNumber` | `QString` (RO) | |
| `x`, `y`, `width`, `height` | `int` (RO) | Geometry. Notify: `geometryChanged`. |
| `physicalPixelDensity` | `double` (RO) | |
| `logicalPixelDensity` | `double` (RO) | |
| `devicePixelRatio` | `double` (RO) | |
| `orientation` | `Qt::ScreenOrientation` (RO) | |
| `primaryOrientation` | `Qt::ScreenOrientation` (RO) | |

Signals: `geometryChanged`, `physicalPixelDensityChanged`, `logicalPixelDensityChanged`, `orientationChanged`, `primaryOrientationChanged`.
Methods: `screenDestroyed()`, `toString()` → `QString`.

### `QuickshellSettings` — `QObject`

> **Header ref**: `qmlglobal.hpp`.

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `workingDirectory` | `QString` | RW | `workingDirectoryChanged` |
| `watchFiles` | `bool` | RW | `watchFilesChanged` |

Signals: `lastWindowClosed`, `workingDirectoryChanged`, `watchFilesChanged`.

### `ShellRoot` — `QObject` (extends `ReloadPropagator`)

> Top-level `ShellRoot { ... }` block used in `shell.qml`. Holds `settings: QuickshellSettings`.

### `Singleton` (abstract reloadable)

### `Reloadable` — `QObject`

Base type for objects that participate in config reloads.

| Property | Type | Notes |
| -------- | ---- | ----- |
| `reloadableId` | `QString` | (read-only; internal). |

Methods: `onReloadFinished()`, `onGenerationDestroyed()`.

### `ReloadPropagator`

A `Reloadable` whose `children` re-load together.

### `PostReloadHook`

Provides `postReload()` callback right after a reload completes.

### `RetainableHook` (interface) & `RetainableLock` (concrete)

`RetainableHook` provides `lock()`, `unlock()`, `forceUnlock()`. Tracks `retained: bool`. Signals: `dropped`, `aboutToDestroy`, `retainedChanged`.

`RetainableLock` lets you lock an arbitrary `QObject`:
- Properties: `object: QObject` (RW), `locked: bool` (RW), `retained: bool` (RO).
- Signals: `dropped`, `aboutToDestroy`, `retainedChanged`, `objectChanged`, `lockedChanged`.

### `SystemClock` — `QObject`

> **Header ref**: `clock.hpp`. Live-ticking clock.

| Property | Type | RW | Notify | Notes |
| -------- | ---- | -- | ------ | ----- |
| `enabled` | `bool` | RW | `enabledChanged` | |
| `precision` | `SystemClock::Enum` | RW | `precisionChanged` | `Hours` / `Minutes` / `Seconds`. |
| `date` | `QDateTime` | RO | `dateChanged` | Current local time. |
| `hours` | `uint` | RO | `dateChanged` | |
| `minutes` | `uint` | RO | `dateChanged` | |
| `seconds` | `uint` | RO | `dateChanged` | |

Signals: `enabledChanged`, `precisionChanged`, `dateChanged`.
Methods: `onTimeout()`.

Enum `SystemClock.Enum`: `Hours=0`, `Minutes=1`, `Seconds=2`.

### `ElapsedTimer` — `QObject`

Methods (all RO unless noted): `elapsed()`, `restart()` (RW semantics) → `double` (seconds); `elapsedMs()`, `restartMs()` → `qlonglong` (ms); `elapsedNs()`, `restartNs()` → `qlonglong` (ns).

### `EasingCurve` — `QObject`

Wraps `QEasingCurve`. Properties: `curve: QEasingCurve` (RW, notify `curveChanged`).
Methods: `valueAt(x) → double`, `interpolate(x, a, b)` for `double/QPointF/QRectF` inputs.

### `ColorQuantizer` — `QObject`

Pulls dominant colors from an image.

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `colors` | `QColor` (RO) | | `colorsChanged` |
| `source` | `QUrl` | RW | `sourceChanged` |
| `depth` | `double` | RW | `depthChanged` |
| `imageRect` | `QRect` | RW | `imageRectChanged` |
| `rescaleSize` | `double` | RW | `rescaleSizeChanged` |

Signal: `operationFinished(result: QColor)`.

### `LazyLoader` — `QObject`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `item` | `QObject` (RO) | | `itemChanged` |
| `loading` | `bool` | RW | `loadingChanged` |
| `active` | `bool` | RW | `activeChanged` |
| `activeAsync` | `bool` | RW | `activeChanged` |
| `component` | `QQmlComponent` | RW | `componentChanged` |
| `source` | `QString` | RW | `sourceChanged` |

Methods: `onIncubationCompleted()`, `onIncubationFailed()`, `onComponentDestroyed()`.

### `BoundComponent` — `QQuickItem`

Deferred component loader that creates an item only once visible.

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `item` | `QObject` (RO) | | `loaded` |
| `sourceComponent` | `QQmlComponent` | RW | `sourceComponentChanged` |
| `source` | `QString` | RW | `sourceChanged` |
| `bindValues` | `bool` | RW | `bindValuesChanged` |
| `implicitWidth` | `double` | RO | `implicitWidthChanged` |
| `implicitHeight` | `double` | RO | `implicitHeightChanged` |

Signals: `loaded`, `sourceComponentChanged`, `sourceChanged`, `bindValuesChanged`.
Methods: `onComponentDestroyed()`, `onIncubationCompleted()`, `onIncubationFailed()`, `updateSize()`, `updateImplicitSize()`.

### `PersistentProperties` — `QObject`

Cross-reload-persistent QObject bag. Signals: `loaded`, `reloaded`.

### `Variants` — `QObject`

Variant rendering helper.

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `delegate` | `QQmlComponent` | | (default property) |
| `model` | `QVariant` | RW | `modelChanged` |
| `instances` | `QObject` | RO | `instancesChanged` |

### `UntypedObjectModel` — `QAbstractListModel`

Generic list of QObject pointers used everywhere.

| Property | Type | Notes |
| -------- | ---- | ----- |
| `values` | `QObjectList` (RO) | Notify `valuesChanged`. |

Signals: `objectInsertedPre(object, index)`, `objectInsertedPost(object, index)`, `objectRemovedPre(object, index)`, `objectRemovedPost(object, index)`.
Methods: `indexOf(object) → qsizetype`.

### `ScriptModel` — `QAbstractListModel`

Wrap a list of QML values as a model.

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `values` | `QVariantList` | RW | `valuesChanged` |
| `objectProp` | `QString` | RW | `objectPropChanged` |

### `PopupAnchor` — `QObject`

Anchor a child window to a region in a parent window with edge/gravity heuristics.

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `window` | `QObject` | RW | `windowChanged` |
| `item` | `QQuickItem` | RW | `itemChanged` |
| `rect` | `Box` | RW | `rectChanged` |
| `margins` | `Margins` | RW | `marginsChanged` |
| `edges` | `Edges::Flags` | RW | `edgesChanged` |
| `gravity` | `Edges::Flags` | RW | `gravityChanged` |
| `adjustment` | `PopupAdjustment::Flags` | RW | `adjustmentChanged` |

Signals: `anchoring`, `backingWindowVisibilityChanged`, `windowRectChanged`.
Methods: `onWindowDestroyed()`, `onItemDestroyed()`, `onItemWindowChanged()`, `updateAnchor()`.

### `Box` (QmlType, value-like) and `Margins` (QmlType)

- `Box` has constructors `Box(rect: QRect)`, `Box(point: QPoint)`, `Box(rect: QRectF)`, `Box(point: QPointF)` plus fields `x`, `y`, `w`, `h`, `width`, `height` (all `int`).
- `Margins` is `{ left, top, right, bottom }`, each `int`.

### `PendingRegion` — `QObject`

Declarative region builder.

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `shape` | `RegionShape::Enum` | | `shapeChanged` |
| `intersection` | `Intersection::Enum` | | `intersectionChanged` |
| `item` | `QQuickItem` | RW | `itemChanged` |
| `x`, `y`, `width`, `height` | `int` | RW | `*Changed` |
| `radius` | `int` | RW | `radiusChanged` |
| `topLeftRadius`, `topRightRadius`, `bottomLeftRadius`, `bottomRightRadius` | `int` | RW | `*Changed` |
| `regions` | `PendingRegion` (default property) | | |

Signals: `childrenChanged`, `changed`.
Methods: `onItemDestroyed()`, `onChildDestroyed()`.

### Enums

| Type | Values |
| ---- | ------ |
| `Edges::Enum` | `None=0`, `Top=1`, `Left=2`, `Right=3`, `Bottom=4` (Flags). |
| `RegionShape::Enum` | `Rect=0`, `Ellipse=1`. |
| `Intersection::Enum` | `Combine=0`, `Subtract=1`, `Intersect=2`, `Xor=3`. |
| `PopupAdjustment::Enum` | `None=0`, `SlideX=1`, `SlideY=2`, `Slide=3`, `FlipX=4`, `FlipY=5`, `Flip=6`, `ResizeX=7`, `ResizeY=8`, `Resize=9`, `All=10` (Flags). |

### Menu types: `qs::menu::QsMenuHandle`, `QsMenuEntry`, `QsMenuAnchor`, `QsMenuOpener`

`QsMenuHandle` — base; signal `menuChanged()`.

`QsMenuEntry` — extends `QsMenuHandle`.

| Property | Type | Notes |
| -------- | ---- | ----- |
| `isSeparator` | `bool` (RO) | |
| `enabled` | `bool` (RO) | |
| `text` | `QString` (RO) | |
| `icon` | `QString` (RO) | |
| `buttonType` | `QsMenuButtonType::Enum` (RO) | None / CheckBox / RadioButton. |
| `checkState` | `Qt::CheckState` (RO) | |
| `hasChildren` | `bool` (RO) | |

Signals: `triggered()`, `opened()`, `closed()`.
Methods: `display(parentWindow: QObject, relativeX: int, relativeY: int)`.

`QsMenuAnchor`:

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `anchor` | `PopupAnchor` (RO) | | |
| `menu` | `QsMenuHandle` | RW | `menuChanged` |
| `visible` | `bool` (RO) | | `visibleChanged` |

Signals: `opened()`, `closed()`.
Methods: `open()`, `close()`.

`QsMenuOpener`:

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `menu` | `QsMenuHandle` | RW | `menuChanged` |
| `children` | `UntypedObjectModel` (RO) | | `childrenChanged` |

Methods: `onMenuDestroyed()`.

### `DesktopEntries` (singleton) / `DesktopEntry` / `DesktopAction`

Singleton `DesktopEntries`:
- `applications: UntypedObjectModel` (RO), `applicationsChanged`.
- Methods: `byId(id) → DesktopEntry`, `heuristicLookup(name) → DesktopEntry`.

`DesktopEntry` (RW unless noted):
- `id: QString` (RO)
- `name`, `genericName`, `startupClass`, `noDisplay`, `comment`, `icon`, `execString`, `command`, `workingDirectory`, `runInTerminal`, `categories`, `keywords` — each paired with `*Changed` notify.
- `actions: QList<DesktopAction*>` (RO)

`DesktopAction`:
- `id: QString` (RO), `name`, `icon`, `execString`, `command` — RW.
- Methods: `execute()`.

---

## 2. Quickshell._Window — module `Quickshell._Window`

> **Auto-imported** by `import Quickshell`.

### `WindowInterface` — `QObject` (extends `Reloadable`)

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `contentItem` | `QQuickItem` | RO | |
| `visible` | `bool` | RW | `visibleChanged` |
| `backingWindowVisible` | `bool` | RO | `backingWindowVisibleChanged` |
| `implicitWidth`, `implicitHeight` | `int` | RW | `implicitWidthChanged` / `implicitHeightChanged` |
| `width`, `height` | `int` | RW | `widthChanged` / `heightChanged` |
| `devicePixelRatio` | `double` | RO | `devicePixelRatioChanged` |
| `screen` | `QuickshellScreenInfo` | RW | `screenChanged` |
| `windowTransform` | `QObject` | RO | `windowTransformChanged` |
| `color` | `QColor` | RW | `colorChanged` |
| `mask` | `PendingRegion` | RW | `maskChanged` |
| `surfaceFormat` | `QsSurfaceFormat` | RW | `surfaceFormatChanged` |
| `updatesEnabled` | `bool` | RW | `updatesEnabledChanged` |
| `data` | `QObject` (default) | RO | |

Signals: `closed`, `resourcesLost`, `windowConnected`.

Methods for coordinate mapping:
- `itemPosition(item: QQuickItem) → QPointF`
- `itemRect(item: QQuickItem) → QRectF`
- `mapFromItem(item, point: QPointF) → QPointF`
- `mapFromItem(item, x: double, y: double) → QPointF`
- `mapFromItem(item, rect: QRectF) → QRectF`
- `mapFromItem(item, x: double, y: double, w: double, h: double) → QRectF`

### `FloatingWindowInterface` — extends `WindowInterface`

Adds floating-window behavior.

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `title` | `QString` | RW | `titleChanged` |
| `minimumSize`, `maximumSize` | `QSize` | RW | `*SizeChanged` |
| `minimized`, `maximized`, `fullscreen` | `bool` | RW | `*Changed` |
| `parentWindow` | `QObject` | RW | `parentWindowChanged` |

Methods: `onWindowConnected()`, `onWindowStateChanged()`, `startSystemMove() → bool`, `startSystemResize(edges: Qt::Edges) → bool`.

### `PanelWindowInterface` — extends `WindowInterface`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `anchors` | `Anchors` | RW | `anchorsChanged` |
| `margins` | `Margins` | RW | `marginsChanged` |
| `exclusiveZone` | `int` | RW | `exclusiveZoneChanged` |
| `exclusionMode` | `ExclusionMode::Enum` | RW | `exclusionModeChanged` |
| `aboveWindows` | `bool` | RW | `aboveWindowsChanged` |
| `focusable` | `bool` | RW | `focusableChanged` |

### `ProxyPopupWindow` — extends `ProxyWindowBase`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `parentWindow` | `QObject` | RW | `parentWindowChanged` |
| `relativeX`, `relativeY` | `int` | RW | `*Changed` |
| `anchor` | `PopupAnchor` (RO) | | |
| `grabFocus` | `bool` | RW | `grabFocusChanged` |

Methods: `onParentWindowChanged()`, `onClosed()`, `reposition()`.

### `ProxyWindowBase` — base for all window classes

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `_backingWindow` | `QQuickWindow` (RO) | | |
| `contentItem` | `QQuickItem` (RO) | | |
| `visible` | `bool` | RW | `visibleChanged` |
| `implicitWidth`, `implicitHeight` | `int` | RW | `implicit*Changed` |
| `width`, `height` | `int` | RW | `*Changed` |
| `devicePixelRatio` | `double` | RO | `devicePixelRatioChanged` |
| `screen` | `QuickshellScreenInfo` | RW | `screenChanged` |
| `color` | `QColor` | RW | `colorChanged` |
| `mask` | `PendingRegion` | RW | `maskChanged` |
| `windowTransform` | `QObject` | RO | `windowTransformChanged` |
| `backingWindowVisible` | `bool` | RO | `backerVisibilityChanged` |
| `surfaceFormat` | `QsSurfaceFormat` | RW | `surfaceFormatChanged` |
| `updatesEnabled` | `bool` | RW | `updatesEnabledChanged` |
| `data` | `QObject` (default) | RO | |

Signals: `closed`, `resourcesLost`, `windowConnected`, `windowDestroyed`, `xChanged`, `yChanged`, `polished`.
Methods: `onWidthChanged()`, `onHeightChanged()`, `onPolished()`, `onSceneGraphError(error, message)`, `onVisibleChanged()`, `onMaskChanged()`, `onMaskDestroyed()`, `onScreenDestroyed()`, `onExposed()`, and the same coordinate-mapping helpers as `WindowInterface`.

### `QsSurfaceFormat` (QmlType)

Properties: `opaque: bool`.

### `QsWindowAttached` (interface)

Attached properties:
- `window: QObject` (RO; notify `windowChanged`)
- `contentItem: QQuickItem` (RO)
- Methods: `updateWindow()`, plus all `mapFromItem`/`itemPosition`/`itemRect` helpers.

### Enums / Types

- `Anchors` (QmlType): `{ left: bool, right: bool, top: bool, bottom: bool }`.
- `ExclusionMode::Enum`: `Normal=0`, `Ignore=1`, `Auto=2`.

### Window types you will use

The actual `Window` QML elements are exposed via:
- **`FloatingWindow`** — provided by `WindowInterface`/`FloatingWindowInterface` semantics; use it for any normal window.
- **`PopupWindow`** — provided by `ProxyPopupWindow`; for menus, tooltips, drop-downs.
- **`PanelWindow`** — provided by `PanelWindowInterface`; dock/anchored bars.
- **Platform-specific**: Wayland (`WlrLayershell` attached in module 17), X11 (`XPanelWindow` in module 8).

```qml
import Quickshell

FloatingWindow {
  visible: true
  title: "Hello"
  width: 400; height: 200
  // root has ProxyWindowBase.data as default
}
```

---

## 3. Quickshell.Widgets — module `Quickshell.Widgets`

> Source files: `Widgets/IconImage.qml`, `Widgets/WrapperItem.qml`, `Widgets/WrapperMouseArea.qml`, `Widgets/WrapperRectangle.qml`, `Widgets/ClippingRectangle.qml`, `Widgets/ClippingWrapperRectangle.qml`, `Widgets/ClippingWrapperRectangleInternal.qml`.

### `IconImage` — `Item`

A configured `QtQuick.Image` specialised for fixed-size icon use. Forces 1:1 aspect: actual rendered size is `Math.min(width, height)` and `sourceSize` is set to that.

| Property | Type | Notes |
| -------- | ---- | ----- |
| `source` | `string` | Image URL. |
| `asynchronous` | `bool` | |
| `status` | `Image.Status` | (readonly alias to internal `Image`) |
| `mipmap` | `bool` | |
| `backer` | `Image` | The backing `QtQuick.Image` if you need lower-level control. |
| `implicitSize` | `real` | Defaults both `implicitWidth` and `implicitHeight` to this. |
| `actualSize` | `real` (RO) | What the image is actually rendered at. |

Usage:
```qml
import Quickshell.Widgets
IconImage { implicitSize: 24; source: "icon://system/folder" }
```

### `WrapperItem` — `Item`

Wraps a single child with margin & sizing controls. All margins/sizes are aliases to `MarginWrapperManager`.

| Property | Type | Notes |
| -------- | ---- | ----- |
| `margin` | `real` | Default for all four sides. Default `0`. |
| `extraMargin` | `real` | Added to all four sides. |
| `topMargin`, `bottomMargin`, `leftMargin`, `rightMargin` | `real` | Per-side overrides; reset to `margin` when set to `undefined`. |
| `resizeChild` | `bool` | Default `true`. |
| `implicitWidth`, `implicitHeight` | `real` | Default: child `implicitWidth/Height + side margins`. |
| `child: Item` | RW (alias) | Either declare child inline, or assign here. |

Warnings (from source):
- Do **not** set `x/y/width/height/anchors` on the child.
- Set `implicitWidth/implicitHeight` on the child instead.

### `WrapperMouseArea` — `MouseArea`

Same API as `WrapperItem` but root type is `MouseArea`. Useful for click handlers inside margin wrappers.

### `WrapperRectangle` — `Rectangle`

A `Rectangle` with the same margin/wrapping behaviour plus:

| Property | Type | Notes |
| -------- | ---- | ----- |
| `contentInsideBorder` | `bool` | Default `true`. If `true`, `border.width` is added to `extraMargin`. |
| `extraMargin` | `real` | Additive; combined with `(border.width if contentInsideBorder) + extraMargin`. |

NB: source sets `border.width: 0` initially as a workaround for `QTBUG-137166`.

### `ClippingRectangle` — `Item`

> **Requires Qt ≥ 6.7.** Clips its `data` (visual children) to the rectangle including rounded corners, using a `ShaderEffect` and `ShaderEffectSource`. Custom shaders live under `qrc:/Quickshell/Widgets/shaders/cliprect{-ub}.frag.qsb`.

| Property | Type | Notes |
| -------- | ---- | ----- |
| `contentUnderBorder` | `bool` | Default `false`. Show content beneath border. |
| `contentInsideBorder` | `bool` | Default `!contentUnderBorder`. |
| `antialiasing` | `bool` | Auto-true when any radius is non-zero. |
| `color` | `color` | Background. |
| `border: clippingRectangleBorder` | See below | |
| `radius`, `topLeftRadius`, `topRightRadius`, `bottomLeftRadius`, `bottomRightRadius` | `real` | Per-corner radius. |
| `data` | `list<QtObject>` | Default property (mirrors `QtQuick.Item.data`). |
| `children: list<Item>` | RO | Visual children. |
| `contentItem` | RO | The container item. |

`clippingRectangleBorder`: value type with `color: QColor`, `pixelAligned: bool`, `width: int`.

### `ClippingWrapperRectangle` → `ClippingWrapperRectangleInternal`

Combines `ClippingRectangle` + `MarginWrapperManager`. Same margin API as `WrapperRectangle` plus `border.width: 0` initial, with `__implicitWidthInternal`/`__implicitHeightInternal` set to `contentItem.implicit* + 2 * border.width` when `contentInsideBorder` is true.

### Underlying types (qmltypes-only)

`qs::widgets::WrapperManager`:
- `child: QQuickItem` (RW), `wrapper: QQuickItem` (RW).
- Signals: `childChanged`, `wrapperChanged`, `initializedChildChanged`.
- Methods: `onChildDestroyed()`.

`qs::widgets::MarginWrapperManager` extends `WrapperManager`:
- `margin`, `extraMargin`, `topMargin`, `bottomMargin`, `leftMargin`, `rightMargin`, `resizeChild`, `implicitWidth`, `implicitHeight` — all `double`, RW with `*Changed`.
- Methods: `onChildImplicitWidthChanged()`, `onChildImplicitHeightChanged()`, `setWrapperImplicitWidth()`, `setWrapperImplicitHeight()`.

---

## 4. Quickshell.Io — module `Quickshell.Io`

> `import Quickshell.Io` (depends on `Quickshell`). Provides `Process`, `Socket`, `SocketServer`, `FileView`, `DataStream` parsers, and `IpcHandler`.

### `Process` — `QObject` (extends `PostReloadHook`)

Spawn and manage child processes.

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `running` | `bool` | RW | `runningChanged` |
| `processId` | `QVariant` | RO | `processIdChanged` |
| `command` | `QStringList` | RW | `commandChanged` |
| `workingDirectory` | `QString` | RW | `workingDirectoryChanged` |
| `environment` | `QVariantHash` | RW | `environmentChanged` |
| `clearEnvironment` | `bool` | RW | `environmentClearChanged` |
| `stdout`, `stderr` | `DataStreamParser` | RW | `stdoutParserChanged` / `stderrParserChanged` |
| `stdinEnabled` | `bool` | RW | `stdinEnabledChanged` |

Signals: `started()`, `exited(exitCode, exitStatus)`.
Methods:
- `exec(command: QStringList)` — run sync (detached internal), one-shot.
- `exec(context: ProcessContext)` — same, with env/cwd.
- `signal(sig: int)` — POSIX signal.
- `write(data: QString)` — to stdin.
- `startDetached()` — disown process.

### `processContext` (QmlType value)

| Property | Type | Notes |
| -------- | ---- | ----- |
| `command` | `QStringList` | |
| `environment` | `QVariantHash` | |
| `clearEnvironment` | `bool` | |
| `workingDirectory` | `QString` | |
| `unbindStdout` | `bool` | Detach from stdout. |

### `DataStream` — `QObject`

Base class for streams. Has `parser: DataStreamParser` (RW, notify `readerChanged`); signals/methods are exposed through subclasses.

### `DataStreamParser` — `QObject`

Subclass and override `read(data: QString)`. Wire it to a `Socket`/`Process`.

### `SplitParser` — extends `DataStreamParser`

Splits stream content on a marker.

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `splitMarker` | `QString` | RW | `splitMarkerChanged` |

### `StdioCollector` — extends `DataStreamParser`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `text` | `QString` | RO | `dataChanged` |
| `data` | `QByteArray` | RO | `dataChanged` |
| `waitForEnd` | `bool` | RW | `waitForEndChanged` |

Signals: `streamFinished()`.

### `Socket` — extends `DataStream`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `connected` | `bool` | RW | `connectionStateChanged` |
| `path` | `QString` | RW | `pathChanged` |

Signals: `error(error: QLocalSocket::LocalSocketError)`.
Methods: `write(data: QString)`, `flush()`.

### `SocketServer` — extends `Reloadable`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `active` | `bool` | RW | `activeStatusChanged` |
| `path` | `QString` | RW | `pathChanged` |
| `handler` | `QQmlComponent` | RW | `handlerChanged` |

(Override `onNewConnection()` in QML.)

### `FileView` (QML wrapper around `FileViewInternal`)

Read and write files reactively. Source file at `Io/FileView.qml`:

| Property | Type | Notes |
| -------- | ---- | ----- |
| `path: string` | RW | File to load. |
| `preload: bool` | RW | If `true`, async-load on creation. Otherwise load on demand. |
| `blockLoading: bool` | RW | Block on first load. |
| `blockAllReads: bool` | RW | All reads block. |
| `printErrors: bool` | RW | Print failures. |
| `text(): string` | fn | Read text on demand. |
| `data(): var` | fn | Read bytes on demand. |

```qml
import Quickshell.Io

FileView {
  id: config
  path: Quickshell.shellDir + "/config.json"
  watchChanges: true  // from FileViewInternal

  Text { text: config.text() }
}
```

### `FileViewInternal` (`qs::io::FileView`) — internal C++ side

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `blockWrites` | `bool` |   | `blockWritesChanged` |
| `atomicWrites` | `bool` |   | `atomicWritesChanged` |
| `watchChanges` | `bool` |   | `watchChangesChanged` |
| `adapter` | `FileViewAdapter` | RW | `adapterChanged` |
| `__path` | `QString` | RW | `pathChanged` |
| `__text` | `QString` | RO | `internalTextChanged` |
| `__data` | `QByteArray` | RO | `internalDataChanged` |
| `__preload` | `bool` | RW | `preloadChanged` |
| `loaded` | `bool` | RO | `loadedOrAsyncChanged` |
| `__blockLoading`, `__blockAllReads`, `__printErrors` | RW |   | `*Changed` |

Signals: `loadFailed(error)`, `saved`, `saveFailed(error)`, `fileChanged`, `adapterUpdated`, `textChanged`, `dataChanged`.
Methods: `waitForJob() → bool`, `reload()`, `writeAdapter()`, `setData(data: QByteArray)`, `setText(text: QString)`.

### `FileViewAdapter` (interface)

Implement `onDataChanged()` to react.

### `FileViewError` (singleton enum)

`Success=0`, `Unknown=1`, `FileNotFound=2`, `PermissionDenied=3`, `NotAFile=4`. Method: `toString(value) → QString`.

### `JsonAdapter` — extends `FileViewAdapter`

File content is parsed as JSON; properties of the adapter are filled in based on object properties. Implement `onPropertyChanged()` to react.

### `JsonObject` — QObject wrapper for a JSON object.

### `IpcHandler` — `QObject`

Receive messages from other Quickshell instances.

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `enabled` | `bool` | RW | `enabledChanged` |
| `target` | `QString` | RW | `targetChanged` |

Methods: `onSignalTriggered(signal: QString, value: QString)`.

---

## 5. Quickshell.Networking — module `Quickshell.Networking`

> Backed by `NetworkManager` (no other backend supported in this build).

### `Networking` (singleton)

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `devices` | `UntypedObjectModel` (RO) | | |
| `backend` | `NetworkBackendType::Enum` (RO) | | |
| `wifiEnabled` | `bool` | RW | `wifiEnabledChanged` |
| `wifiHardwareEnabled` | `bool` (RO) | | `wifiHardwareEnabledChanged` |
| `canCheckConnectivity` | `bool` (RO) | | `canCheckConnectivityChanged` |
| `connectivityCheckEnabled` | `bool` | RW | `connectivityCheckEnabledChanged` |
| `connectivity` | `NetworkConnectivity::Enum` (RO) | | `connectivityChanged` |

Methods: `checkConnectivity()`.

### `NetworkDevice` — `QObject`

| Property | Type | Notes |
| -------- | ---- | ----- |
| `type` | `DeviceType::Enum` (RO) | |
| `name` | `QString` (RO) | |
| `networks` | `UntypedObjectModel` (RO) | |
| `address` | `QString` (RO) | |
| `connected` | `bool` (RO) | |
| `state` | `ConnectionState::Enum` (RO) | |
| `nmManaged` | `bool` | RW |
| `autoconnect` | `bool` | RW |

Methods: `disconnect()`.

### `Network` (extends nothing exported)

| Property | Type | Notes |
| -------- | ---- | ----- |
| `name` | `QString` (RO) | |
| `device` | `NetworkDevice` (RO) | |
| `nmSettings` | `QList<NMSettings*>` (RO) | |
| `connected` | `bool` (RO) | |
| `known` | `bool` (RO) | |
| `state` | `ConnectionState::Enum` (RO) | |
| `stateChanging` | `bool` (RO) | |

Signals: `connectionFailed(reason: ConnectionFailReason::Enum)`.
Methods: `connect()`, `connectWithSettings(settings: NMSettings*)`, `disconnect()`, `forget()`.

### `WiredDevice` — extends `NetworkDevice`

`network: Network` (RO), `linkSpeed: uint` (RO), `hasLink: bool` (RO).

### `WifiDevice` — extends `NetworkDevice`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `scannerEnabled` | `bool` | RW | `scannerEnabledChanged` |
| `mode` | `WifiDeviceMode::Enum` (RO) | | `modeChanged` |

### `WifiNetwork` — extends `Network`

| Property | Type | Notes |
| -------- | ---- | ----- |
| `signalStrength` | `double` (RO) | dBm, 0–100. |
| `security` | `WifiSecurityType::Enum` (RO) | |

Methods: `connectWithPsk(psk: QString)`.

### Enum singletons

| Name | Values |
| ---- | ------ |
| `NetworkBackendType` | `None=0`, `NetworkManager=1`. |
| `DeviceType` | `None=0`, `Wifi=1`, `Wired=2`. |
| `ConnectionState` | `Unknown=0`, `Connecting=1`, `Connected=2`, `Disconnecting=3`, `Disconnected=4`. |
| `ConnectionFailReason` | `Unknown=0`, `NoSecrets=1`, `WifiClientDisconnected=2`, `WifiClientFailed=3`, `WifiAuthTimeout=4`, `WifiNetworkLost=5`. |
| `NetworkConnectivity` | `Unknown=0`, `None=1`, `Portal=2`, `Limited=3`, `Full=4`. |
| `WifiDeviceMode` | `AdHoc=0`, `Station=1`, `AccessPoint=2`, `Mesh=3`, `Unknown=4`. |
| `WifiSecurityType` | `Wpa3SuiteB192=0`, `Sae=1`, `Wpa2Eap=2`, `Wpa2Psk=3`, `WpaEap=4`, `WpaPsk=5`, `StaticWep=6`, `DynamicWep=7`, `Leap=8`, `Owe=9`, `Open=10`, `Unknown=11`. |

Each enum singleton exposes `toString(value) → QString`.

---

## 6. Quickshell.Bluetooth — module `Quickshell.Bluetooth`

> Backed by BlueZ.

### `Bluetooth` (singleton `qs::bluetooth::BluezQml`)

| Property | Type | Notes |
| -------- | ---- | ----- |
| `defaultAdapter` | `BluetoothAdapter` (RO) | Notify `defaultAdapterChanged`. |
| `adapters` | `UntypedObjectModel` (RO) | |
| `devices` | `UntypedObjectModel` (RO) | |

### `BluetoothAdapter` — `QObject`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `name` | `QString` (RO) | | `nameChanged` |
| `enabled` | `bool` | RW | `enabledChanged` |
| `state` | `BluetoothAdapterState::Enum` (RO) | | `stateChanged` |
| `discoverable` | `bool` | RW | `discoverableChanged` |
| `discoverableTimeout` | `uint` | RW | `discoverableTimeoutChanged` |
| `discovering` | `bool` | RW | `discoveringChanged` |
| `pairable` | `bool` | RW | `pairableChanged` |
| `pairableTimeout` | `uint` | RW | `pairableTimeoutChanged` |
| `devices` | `UntypedObjectModel` (RO) | | |
| `adapterId` | `QString` (RO) | | |
| `dbusPath` | `QString` (RO) | | |

### `BluetoothDevice` — `QObject`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `address` | `QString` (RO) | | `addressChanged` |
| `name` | `QString` | RW | `nameChanged` |
| `deviceName` | `QString` (RO) | | `deviceNameChanged` |
| `icon` | `QString` (RO) | | `iconChanged` |
| `state` | `BluetoothDeviceState::Enum` (RO) | | `stateChanged` |
| `connected` | `bool` | RW | `connectedChanged` |
| `paired` | `bool` (RO) | | `pairedChanged` |
| `bonded` | `bool` (RO) | | `bondedChanged` |
| `pairing` | `bool` (RO) | | `pairingChanged` |
| `trusted` | `bool` | RW | `trustedChanged` |
| `blocked` | `bool` | RW | `blockedChanged` |
| `wakeAllowed` | `bool` | RW | `wakeAllowedChanged` |
| `batteryAvailable` | `bool` (RO) | | `batteryAvailableChanged` |
| `battery` | `double` (RO) | | `batteryChanged` |
| `adapter` | `BluetoothAdapter` (RO) | | `adapterChanged` |
| `dbusPath` | `QString` (RO) | | |

Methods: `connect()`, `disconnect()`, `pair()`, `cancelPair()`, `forget()`.

### Enum singletons

- `BluetoothAdapterState::Enum`: `Disabled=0`, `Enabled=1`, `Enabling=2`, `Disabling=3`, `Blocked=4`.
- `BluetoothDeviceState::Enum`: `Disconnected=0`, `Connected=1`, `Disconnecting=2`, `Connecting=3`.

---

## 7. Quickshell.DBusMenu — module `Quickshell.DBusMenu`

DBusMenu protocol bridge — typically used via `Quickshell.Services.SystemTray`.

### `DBusMenuHandle` — `QObject`

| Property | Type | Notes |
| -------- | ---- | ----- |
| `menu` | `DBusMenuItem*` (RO) | Root item. |

Signals: `iconThemePathChanged`.
Methods: `onLayoutUpdated(revision: uint, parent: int)`, `onItemPropertiesUpdated(updatedProps: DBusMenuItemPropertiesList, removedProps: DBusMenuItemPropertyNamesList)`.

### `DBusMenuItem` — extends `QsMenuEntry`

| Property | Type | Notes |
| -------- | ---- | ----- |
| `menuHandle` | `DBusMenu*` (RO) | |

Signals: `layoutUpdated`.
Methods: `sendOpened()`, `sendClosed()`, `sendTriggered()`, `updateLayout()`.

---

## 8. Quickshell.X11 — module `Quickshell.X11`

### `XPanelWindow` — extends `ProxyWindowBase`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `anchors` | `Anchors` | RW | `anchorsChanged` |
| `exclusiveZone` | `int` | RW | `exclusiveZoneChanged` |
| `exclusionMode` | `ExclusionMode::Enum` | RW | `exclusionModeChanged` |
| `margins` | `Margins` | RW | `marginsChanged` |
| `aboveWindows` | `bool` | RW | `aboveWindowsChanged` |
| `focusable` | `bool` | RW | `focusableChanged` |

Methods: `xInit()`, `updatePanelStack()`, `updateDimensionsSlot()`, `onScreenVirtualGeometryChanged()`.

Used as the root window when running on X11 (no plugin import needed — module loads automatically based on `XDG_SESSION_TYPE`).

---

## 9. Quickshell.WindowManager — module `Quickshell.WindowManager`

### `WindowManagerQml` (singleton)

| Property | Type | Notes |
| -------- | ---- | ----- |
| `windowsets` | `QList<Windowset*>` (RO) | Windowing-system window groups. |
| `windowsetProjections` | `QList<WindowsetProjection*>` (RO) | |

Methods: `screenProjection(screen: QuickshellScreenInfo) → ScreenProjection`.

### `Windowset` — `QObject`

| Property | Type | Notes |
| -------- | ---- | ----- |
| `id`, `name` | `QString` (RO) | |
| `coordinates` | `int` (RO) | |
| `active` | `bool` (RO) | |
| `projection` | `WindowsetProjection` (RO) | |
| `shouldDisplay`, `urgent` | `bool` (RO) | |
| `canActivate`, `canDeactivate`, `canRemove`, `canSetProjection` | `bool` (RO) | |

Methods: `activate()`, `deactivate()`, `remove()`, `setProjection(projection)`.

### `WindowsetProjection` — `QObject`

`screens: QList<QuickshellScreenInfo*>` (RO), `windowsets: QList<Windowset*>` (RO).
Signals: `screensChanged`, `windowsetsChanged`.

### `ScreenProjection` — extends `WindowsetProjection`

---

## 10. Quickshell.Wayland — module `Quickshell.Wayland`

> `import Quickshell.Wayland` automatically pulls in the seven `Quickshell.Wayland._*` submodules.

### `WlSessionLock` — `QObject` (extends `Reloadable`)

Implements the `ext-session-lock-v1` Wayland protocol.

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `locked` | `bool` | RW | `lockStateChanged` |
| `secure` | `bool` | RO | `secureStateChanged` |
| `surface` | `QQmlComponent` | RW | `surfaceComponentChanged` (default property) |

Methods: `unlock()`, `onScreensChanged()`.

```qml
WlSessionLock {
  locked: true
  surface: Component {
    WlSessionLockSurface { /* per screen */ }
  }
}
```

### `WlSessionLockSurface` — extends `Reloadable`

A single lock screen per screen.

| Property | Type | Notes |
| -------- | ---- | ----- |
| `contentItem` | `QQuickItem` (RO) | |
| `visible` | `bool` (RO) | |
| `width`, `height` | `int` (RO) | |
| `screen` | `QuickshellScreenInfo` (RO) | |
| `color` | `QColor` | RW |
| `data` | `QObject` (default, list) | |

---

## 11. Quickshell.Wayland._BackgroundEffect

### `BackgroundEffect` (attached)

> Get with `BackgroundEffect {}` on a `WlLayershell`/`PanelWindowInterface` descendant.
> Source: `wayland/background_effect/manager.cpp`.

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `blurRegion` | `PendingRegion*` | RW | `blurRegionChanged` |

Methods: `onWindowConnected()`, `onWindowVisibleChanged()`, `onWaylandWindowDestroyed()`, `onWaylandSurfaceCreated()`, `onWaylandSurfaceDestroyed()`, `onProxyWindowDestroyed()`, `onBlurRegionDestroyed()`, `onWindowPolished()`, `updateBlurRegion()`.

---

## 12. Quickshell.Wayland._IdleInhibitor

### `IdleInhibitor` — `QObject`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `enabled` | `bool` | RW | `enabledChanged` |
| `window` | `QObject*` | RW | `windowChanged` |

Methods: `onWindowDestroyed()`, `onWindowVisibilityChanged()`, `onWaylandWindowDestroyed()`, `onWaylandSurfaceCreated()`, `onWaylandSurfaceDestroyed()`.

---

## 13. Quickshell.Wayland._IdleNotify

### `IdleMonitor` — `QObject` (extends `PostReloadHook`)

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `enabled` | `bool` | RW | `enabledChanged` |
| `timeout` | `double` | RW | `timeoutChanged` |
| `respectInhibitors` | `bool` | RW | `respectInhibitorsChanged` |
| `isIdle` | `bool` (RO) | | `isIdleChanged` |

---

## 14. Quickshell.Wayland._Screencopy

### `ScreencopyView` — `QQuickItem`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `captureSource` | `QObject*` | RW | `captureSourceChanged` |
| `paintCursor` | `bool` | RW | `paintCursorsChanged` |
| `live` | `bool` | RW | `liveChanged` |
| `hasContent` | `bool` (RO) | | `hasContentChanged` |
| `sourceSize` | `QSize` (RO) | | `sourceSizeChanged` |
| `constraintSize` | `QSizeF` | RW | `constraintSizeChanged` |
| `data` | list | (default) | |

Signals: `stopped()`.
Methods: `onCaptureSourceDestroyed()`, `onFrameCaptured()`, `destroyContextWithUpdate()`, `onBuffersReady()`, `captureFrame()`.

---

## 15. Quickshell.Wayland._ShortcutsInhibitor

### `ShortcutInhibitor` — `QObject`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `enabled` | `bool` | RW | `enabledChanged` |
| `window` | `QObject*` | RW | `windowChanged` |
| `active` | `bool` (RO) | | `activeChanged` |

Signals: `cancelled()`.

---

## 16. Quickshell.Wayland._ToplevelManagement

### `Toplevel` — `QObject`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `appId`, `title` | `QString` (RO) | | `appIdChanged` / `titleChanged` |
| `parent` | `Toplevel*` (RO) | | `parentChanged` |
| `activated` | `bool` (RO) | | `activatedChanged` |
| `screens` | `QList<QuickshellScreenInfo*>` (RO) | | `screensChanged` |
| `maximized`, `minimized`, `fullscreen` | `bool` | RW | `*Changed` |

Signals: `closed()`.
Methods: `activate()`, `close()`, `fullscreenOn(screen: QuickshellScreenInfo*)`, `setRectangle(window: QObject*, rect: QRect)`, `unsetRectangle()`.

### `ToplevelManager` (singleton)

| Property | Type | Notes |
| -------- | ---- | ----- |
| `toplevels` | `UntypedObjectModel*` (RO) | |
| `activeToplevel` | `Toplevel*` (RO) | Notify `activeToplevelChanged`. |

---

## 17. Quickshell.Wayland._WlrLayerShell

### `WlrLayershell` (attached on `ProxyWindowBase`-descended window)

> Attached to a `WlLayershell`/`PanelWindowInterface` window automatically; you don't usually instantiate directly — rather you use it as `WlLayershell { ... }` in QML within a window.

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `layer` | `WlrLayer::Enum` | RW | `layerChanged` |
| `namespace` | `QString` | RW | `namespaceChanged` |
| `keyboardFocus` | `WlrKeyboardFocus::Enum` | RW | `keyboardFocusChanged` |
| `anchors` | `Anchors` | RW | `anchorsChanged` |
| `exclusiveZone` | `int` | RW | `exclusiveZoneChanged` |
| `exclusionMode` | `ExclusionMode::Enum` | RW | `exclusionModeChanged` |
| `margins` | `Margins` | RW | `marginsChanged` |
| `aboveWindows` | `bool` | RW | (shares notify `layerChanged`) |
| `focusable` | `bool` | RW | (shares notify `keyboardFocusChanged`) |

Methods: `updateAutoExclusion()`, `onBridgeDestroyed()`.

### Enums

`WlrLayer::Enum`: `Background=0`, `Bottom=1`, `Top=2`, `Overlay=3`.
`WlrKeyboardFocus::Enum`: `None=0`, `Exclusive=1`, `OnDemand=2`.

```qml
import Quickshell
import Quickshell.Wayland

PanelWindow {
  WlrLayershell.layer: WlrLayer.Bottom
  WlrLayershell.anchors: { left: true; right: true; bottom: true }
  WlrLayershell.margins: { bottom: 30 }
}
```

---

## 18. Quickshell.Hyprland — module `Quickshell.Hyprland`

> No types in the top-level qmltypes file — it auto-imports the four submodules (`._Ipc`, `._FocusGrab`, `._GlobalShortcuts`, `._SurfaceExtensions`) so you can `import Quickshell.Hyprland` once.

---

## 19. Quickshell.Hyprland._FocusGrab

### `HyprlandFocusGrab` — `QObject`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `active` | `bool` | RW | `activeChanged` |
| `windows` | `QObjectList` | RW | `windowsChanged` |

Signals: `cleared()`.
Methods: `onGrabActivated()`, `onGrabCleared()`, `onProxyConnected()`, `onObjectDestroyed(object: QObject*)`.

---

## 20. Quickshell.Hyprland._GlobalShortcuts

### `GlobalShortcut` — `QObject` (extends `PostReloadHook`)

Registers a Hyprland global shortcut.

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `pressed` | `bool` (RO) | | `pressedChanged` |
| `appid` | `QString` | RW | `appidChanged` |
| `name`, `description`, `triggerDescription` | `QString` | RW | `nameChanged` / `descriptionChanged` / `triggerDescriptionChanged` |

Signals: `pressed()`, `released()`.

---

## 21. Quickshell.Hyprland._Ipc

### `Hyprland` (singleton)

| Property | Type | Notes |
| -------- | ---- | ----- |
| `usingLua` | `bool` (RO) | Whether Hyprland is running with the Lua API. |
| `requestSocketPath`, `eventSocketPath` | `QString` (RO) | |
| `focusedMonitor` | `HyprlandMonitor*` (RO) | |
| `focusedWorkspace` | `HyprlandWorkspace*` (RO) | |
| `activeToplevel` | `HyprlandToplevel*` (RO) | |
| `monitors`, `workspaces`, `toplevels` | `UntypedObjectModel*` (RO) | |

Methods: `dispatch(request: QString)`, `monitorFor(screen: QuickshellScreenInfo*) → HyprlandMonitor*`, `refreshMonitors()`, `refreshWorkspaces()`, `refreshToplevels()`.

### `HyprlandMonitor` — `QObject`

`id: int`, `name`, `description: QString`, `x`, `y`, `width`, `height: int`, `scale: double`, `lastIpcObject: QVariantMap`, `activeWorkspace: HyprlandWorkspace*`, `focused: bool` — all RO with corresponding notify signals.

### `HyprlandWorkspace` — `QObject`

| Property | Type | RO notify |
| -------- | ---- | --------- |
| `id`, `number` | `int` | `idChanged`, `numberChanged` (also aliased as `num`) |
| `name` | `QString` | `nameChanged` |
| `active`, `focused`, `urgent` | `bool` | `*Changed` |
| `hasFullscreen` | `bool` | `hasFullscreenChanged` |
| `lastIpcObject` | `QVariantMap` | `lastIpcObjectChanged` |
| `monitor` | `HyprlandMonitor*` | `monitorChanged` |
| `toplevels` | `UntypedObjectModel*` | (constant) |

Methods: `activate()`, `updateUrgent()`, `onMonitorDestroyed()`.

### `HyprlandToplevel` — `QObject` (also attached)

| Property | Type | RO notify |
| -------- | ---- | --------- |
| `address` | `QString` | `addressChanged` |
| `handle` | `HyprlandToplevel*` | `hyprlandHandleChanged` |
| `wayland` | `Toplevel*` | `waylandHandleChanged` |
| `title` | `QString` | `titleChanged` |
| `activated`, `urgent` | `bool` | `*Changed` |
| `lastIpcObject` | `QVariantMap` | `lastIpcObjectChanged` |
| `workspace` | `HyprlandWorkspace*` | `workspaceChanged` |
| `monitor` | `HyprlandMonitor*` | `monitorChanged` |

Methods: `onActivatedChanged()`.

### `HyprlandEvent` — `QObject`

| Property | Type | Notes |
| -------- | ---- | ----- |
| `name` | `QString` (RO) | Constant. |
| `data` | `QString` (RO) | Constant. |

Methods: `parse(argumentCount: int) → QStringList`.

---

## 22. Quickshell.Hyprland._SurfaceExtensions

### `HyprlandWindow` (attached)

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `opacity` | `double` | RW | `opacityChanged` |
| `visibleMask` | `PendingRegion*` | RW | `visibleMaskChanged` |

Methods: same housekeeping callbacks as `BackgroundEffect` plus `updateVisibleMask()`.

---

## 23. Quickshell.I3 — module `Quickshell.I3`

> No types in top-level qmltypes; auto-imports `Quickshell.I3._Ipc`.

---

## 24. Quickshell.I3._Ipc

### `I3` (singleton)

| Property | Type | Notes |
| -------- | ---- | ----- |
| `socketPath` | `QString` (RO) | |
| `focusedWorkspace` | `I3Workspace*` (RO) | |
| `focusedMonitor` | `I3Monitor*` (RO) | |
| `monitors`, `workspaces` | `UntypedObjectModel*` (RO) | |

Methods: `dispatch(request: QString)`, `refreshMonitors()`, `refreshWorkspaces()`, `findWorkspaceByName(name) → I3Workspace*`, `findMonitorByName(name) → I3Monitor*`, `monitorFor(screen) → I3Monitor*`.

### `I3Monitor` — `QObject`

| Property | Type | RO notify |
| -------- | ---- | --------- |
| `id`, `x`, `y`, `width`, `height` | `int` | `*Changed` |
| `name` | `QString` | `nameChanged` |
| `power` | `bool` | `powerChanged` |
| `activeWorkspace` | `I3Workspace*` | `activeWorkspaceChanged` |
| `focusedWorkspace` | `I3Workspace*` | (shares notify `activeWorkspaceChanged`) |
| `scale` | `double` | `scaleChanged` |
| `focused` | `bool` | `focusedChanged` |
| `lastIpcObject` | `QVariantMap` | `lastIpcObjectChanged` |

### `I3Workspace` — `QObject`

| Property | Type | RO notify |
| -------- | ---- | --------- |
| `id`, `number` (also `num`) | `int` | `idChanged`, `numberChanged` |
| `name` | `QString` | `nameChanged` |
| `urgent`, `active`, `focused` | `bool` | `*Changed` |
| `monitor` | `I3Monitor*` | `monitorChanged` |
| `lastIpcObject` | `QVariantMap` | `lastIpcObjectChanged` |

Methods: `activate()`, `onMonitorDestroyed()`.

### `I3IpcListener` — `QObject` (extends `PostReloadHook`)

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `subscriptions` | `QStringList` | RW | `subscriptionsChanged` |

Signals: `ipcEvent(event: I3IpcEvent*)`.

### `I3Event` — `QObject`

| Property | Type | Notes |
| -------- | ---- | ----- |
| `type`, `data` | `QString` (RO) | |

---

## 25. Quickshell.Services.Greetd

### `Greetd` (singleton)

| Property | Type | Notes |
| -------- | ---- | ----- |
| `available` | `bool` (RO) | |
| `state` | `GreetdState::Enum` (RO) | Notify `stateChanged`. |
| `user` | `QString` (RO) | Notify `userChanged`. |

Signals:
- `authMessage(message: QString, error: bool, responseRequired: bool, echoResponse: bool)`
- `authFailure(message)`
- `readyToLaunch()`, `launched()`
- `error(error: QString)`

Methods:
- `createSession(user)`
- `cancelSession()`
- `respond(response)`
- `launch(command)`, `launch(command, environment)`, `launch(command, environment, quit)`

### `GreetdState` (singleton enum)

`Inactive=0`, `Authenticating=1`, `ReadyToLaunch=2`, `Launching=3`, `Launched=4`.

---

## 26. Quickshell.Services.Mpris

### `MprisQml` (singleton)

| Property | Type | Notes |
| -------- | ---- | ----- |
| `players` | `UntypedObjectModel` (RO) | All known players. |

### `MprisPlayer` — `QObject`

A single MPRIS-controllable player. Capabilities all notify independently.

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `canControl`, `canPlay`, `canPause`, `canTogglePlaying`, `canSeek`, `canGoNext`, `canGoPrevious`, `canQuit`, `canRaise`, `canSetFullscreen` | `bool` | RO | `*Changed` |
| `identity`, `desktopEntry`, `dbusName` | `QString` | RO | `*Changed` (dbusName is constant) |
| `position` | `double` | RW | `positionChanged` |
| `positionSupported` | `bool` | RO | `positionSupportedChanged` |
| `length` | `double` | RO | `lengthChanged` |
| `lengthSupported` | `bool` | RO | `lengthSupportedChanged` |
| `volume` | `double` | RW | `volumeChanged` |
| `volumeSupported` | `bool` | RO | `volumeSupportedChanged` |
| `metadata` | `QVariantMap` | RO | `metadataChanged` |
| `uniqueId` | `uint` | RO | `uniqueIdChanged` |
| `trackTitle`, `trackArtist`, `trackArtists` (multi-artist), `trackAlbum`, `trackAlbumArtist`, `trackArtUrl` | `QString` | RO | `track*Changed` |
| `playbackState` | `MprisPlaybackState::Enum` | RW | `playbackStateChanged` |
| `isPlaying` | `bool` | RW | `isPlayingChanged` |
| `loopState` | `MprisLoopState::Enum` | RW | `loopStateChanged` |
| `loopSupported` | `bool` | RO | `loopSupportedChanged` |
| `rate`, `minRate`, `maxRate` | `double` | RW/RO | `*Changed` |
| `shuffle` | `bool` | RW | `shuffleChanged` |
| `shuffleSupported` | `bool` | RO | `shuffleSupportedChanged` |
| `fullscreen` | `bool` | RW | `fullscreenChanged` |
| `supportedUriSchemes`, `supportedMimeTypes` | `QString` | RO | `*Changed` |

Methods: `raise()`, `quit()`, `openUri(uri)`, `next()`, `previous()`, `seek(offset)`, `play()`, `pause()`, `stop()`, `togglePlaying()`.

Signals also include `trackChanged`, `postTrackChanged`, `ready`.

### `MprisPlaybackState` enum singleton

`Stopped=0`, `Playing=1`, `Paused=2`.

### `MprisLoopState` enum singleton

`None=0`, `Track=1`, `Playlist=2`.

---

## 27. Quickshell.Services.Notifications

> Server-side notifications (org.freedesktop.Notifications).

### `NotificationServerQml` — `PostReloadHook`

Properties (RO unless noted): `keepOnReload`, `persistenceSupported`, `bodySupported`, `bodyMarkupSupported`, `bodyHyperlinksSupported`, `bodyImagesSupported`, `actionsSupported`, `actionIconsSupported`, `imageSupported`, `inlineReplySupported`, `extraHints`, `trackedNotifications: UntypedObjectModel` (RO).

Signals: `notification(notification: Notification)`.

### `Notification` — `QObject`

| Property | Type | RO notify |
| -------- | ---- | --------- |
| `id` | `uint` | (constant) |
| `tracked` | `bool` (RW) | `trackedChanged` |
| `lastGeneration` | `bool` | |
| `expireTimeout` | `double` | `expireTimeoutChanged` |
| `appName`, `appIcon`, `summary`, `body` | `QString` | `*Changed` |
| `urgency` | `NotificationUrgency::Enum` | `urgencyChanged` |
| `actions` | `QList<NotificationAction*>` | `actionsChanged` |
| `hasActionIcons`, `resident`, `transient` | `bool` | `*Changed` |
| `desktopEntry` | `QString` | `desktopEntryChanged` |
| `image` | `QString` | `imageChanged` |
| `hasInlineReply` | `bool` | `hasInlineReplyChanged` |
| `inlineReplyPlaceholder` | `QString` | `inlineReplyPlaceholderChanged` |
| `hints` | `QVariantMap` | `hintsChanged` |

Signals: `closed(reason: NotificationCloseReason::Enum)`.
Methods: `expire()`, `dismiss()`, `sendInlineReply(replyText)`.

### `NotificationAction` — `QObject`

| Property | Type | Notes |
| -------- | ---- | ----- |
| `identifier` | `QString` | (constant) |
| `text` | `QString` | notify `textChanged` |

Methods: `invoke()`.

### Enum singletons

| Name | Values |
| ---- | ------ |
| `NotificationUrgency` | `Low=0`, `Normal=1`, `Critical=2`. |
| `NotificationCloseReason` | `Expired=0`, `Dismissed=1`, `CloseRequested=2`. |

---

## 28. Quickshell.Services.Pam

### `PamContext` — `QObject`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `active` | `bool` | RW | `activeChanged` |
| `config` | `QString` | RW | `configChanged` |
| `configDirectory` | `QString` | RW | `configDirectoryChanged` |
| `user` | `QString` | RW | `userChanged` |
| `message` | `QString` | RO | `messageChanged` |
| `messageIsError` | `bool` | RO | `messageIsErrorChanged` |
| `responseRequired` | `bool` | RO | `responseRequiredChanged` |
| `responseVisible` | `bool` | RO | `responseVisibleChanged` |

Signals: `completed(result: PamResult::Enum)`, `error(error: PamError::Enum)`, `pamMessage()`.

Methods: `start() → bool`, `abort()`, `respond(response: QString)`, `onCompleted(result)`, `onError(error)`, `onMessage(message, isError, responseRequired, responseVisible)`.

### Enum singletons

| Name | Values |
| ---- | ------ |
| `PamResult` | `Success=0`, `Failed=1`, `Error=2`, `MaxTries=3`. |
| `PamError` | `StartFailed=0`, `TryAuthFailed=1`, `InternalError=2`. |

---

## 29. Quickshell.Services.Pipewire

### `Pipewire` (singleton `qs::service::pipewire::Pipewire`)

| Property | Type | RO notify |
| -------- | ---- | --------- |
| `nodes` | `UntypedObjectModel` | |
| `links` | `UntypedObjectModel` | |
| `linkGroups` | `UntypedObjectModel` | |
| `defaultAudioSink`, `defaultAudioSource`, `preferredDefaultAudioSink` (RW), `preferredDefaultAudioSource` (RW) | `PwNodeIface` | `*Changed` |
| `ready` | `bool` | `readyChanged` |

Methods: `onNodeAdded(node)`, `onNodeRemoved(object)`, `onLinkAdded(link)`, `onLinkRemoved(object)`, `onLinkGroupAdded(group)`, `onLinkGroupRemoved(object)`.

### `PwNodeIface` — `QObject`

| Property | Type | Notes |
| -------- | ---- | ----- |
| `id` | `uint` (RO) | |
| `name`, `description`, `nickname` | `QString` (RO) | |
| `isSink`, `isStream` | `bool` (RO) | |
| `type` | `PwNodeType::Flags` (RO) | |
| `properties` | `QVariantMap` (RO) | Notify `propertiesChanged`. |
| `audio` | `PwNodeAudioIface` (RO) | Audio-specific channels. |
| `ready` | `bool` (RO) | Notify `readyChanged`. |

### `PwNodeAudioIface` — `QObject`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `muted` | `bool` | RW | `mutedChanged` |
| `volume` | `float` | RW | `volumesChanged` |
| `channels` | `PwAudioChannel::Enum` | RO | `channelsChanged` |
| `volumes` | `float` (list) | RW | `volumesChanged` |

### `PwLinkIface` — extends `PwObjectIface`

`id: uint`, `target: PwNodeIface`, `source: PwNodeIface` (all RO). `state: PwLinkState::Enum` (RO; notify `stateChanged`).

### `PwLinkGroupIface` — `QObject`

`target`, `source: PwNodeIface`, `state: PwLinkState::Enum` — notify `stateChanged`.

### Helper QmlTypes

- `PwNodePeakMonitor`: bind to `node: PwNodeIface`, set `enabled: bool`, watch `peaks: float`, `peak: float`, `channels: PwAudioChannel::Enum`.
- `PwNodeLinkTracker`: similar — bind a `node`, watch its `linkGroups`.

### Enum singletons / Flags

- `PwNodeType::Flag`: `Untracked=0`, `Audio=1`, `Video=2`, `Stream=3`, `Source=4`, `Sink=5`, `AudioSink=6`, `AudioSource=7`, `AudioDuplex=8`, `AudioOutStream=9`, `AudioInStream=10`, `VideoSource=11`, `VideoSink=12`.
- `PwLinkState::Enum`: `Error=0`, `Unlinked=1`, `Init=2`, `Negotiating=3`, `Allocating=4`, `Paused=5`, `Active=6`.
- `PwAudioChannel::Enum`: large set including `Mono=2`, `FrontCenter=3`, `FrontLeft=4`, `FrontRight=5`, `LFE=13`, `RearLeft=20`, `RearRight=21`, `SideLeft=17`, `SideRight=18`, `TopCenter=24`, `BottomCenter=35`, plus `AuxRangeStart=38`, `AuxRangeEnd=39`, `CustomRangeStart=40`.

---

## 30. Quickshell.Services.Polkit

### `PolkitAgent` — `QObject`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `path` | `QString` | RW | |
| `isRegistered` | `bool` | RO | `isRegisteredChanged` |
| `isActive` | `bool` | RO | `isActiveChanged` |
| `flow` | `AuthFlow` | RO | `flowChanged` |

Signals: `authenticationRequestStarted()`.

### `AuthFlow` — `QObject`

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `message`, `iconName`, `actionId`, `cookie` | `QString` | RO | |
| `identities` | `QList<Identity*>` | RO | |
| `selectedIdentity` | `Identity` | RW | `selectedIdentityChanged` |
| `isResponseRequired` | `bool` | RO | `isResponseRequiredChanged` |
| `inputPrompt` | `QString` | RO | `inputPromptChanged` |
| `responseVisible` | `bool` | RO | `responseVisibleChanged` |
| `supplementaryMessage` | `QString` | RO | `supplementaryMessageChanged` |
| `supplementaryIsError` | `bool` | RO | `supplementaryIsErrorChanged` |
| `isCompleted` | `bool` | RO | `isCompletedChanged` |
| `isSuccessful` | `bool` | RO | `isSuccessfulChanged` |
| `isCancelled` | `bool` | RO | `isCancelledChanged` |
| `failed` | `bool` | RO | `failedChanged` |

Signals: `authenticationSucceeded()`, `authenticationFailed()`, `authenticationRequestCancelled()`.
Methods:
- `request(message, echo)` — ask for credentials.
- `completed(gainedAuthorization)` — finalize.
- `showError(message)`, `showInfo(message)`.
- `submit(value: QString)` — send the credential.
- `cancelAuthenticationRequest()`.

---

## 31. Quickshell.Services.SystemTray

### `SystemTray` (singleton)

| Property | Type | Notes |
| -------- | ---- | ----- |
| `items` | `UntypedObjectModel` (RO) | All registered items. |

Methods: `onItemRegistered(item)`, `onItemUnregistered(item)`.

### `StatusNotifierItem` — `QObject`

| Property | Type | RO notify |
| -------- | ---- | --------- |
| `id` | `QString` | `idChanged` |
| `title` | `QString` | `titleChanged` |
| `status` | `Category::Enum` | `statusChanged` |
| `category` | `Status::Enum` | `categoryChanged` |
| `icon` | `QString` | `iconChanged` |
| `tooltipTitle` | `QString` | `tooltipTitleChanged` |
| `tooltipDescription` | `QString` | `tooltipDescriptionChanged` |
| `hasMenu` | `bool` | `hasMenuChanged` |
| `menu` | `DBusMenuHandle` | (shares notify `hasMenuChanged`) |
| `onlyMenu` | `bool` | `onlyMenuChanged` |

Signals: `ready()`.
Methods: `activate()`, `secondaryActivate()`, `scroll(delta: int, horizontal: bool)`, `display(parentWindow, relativeX, relativeY)`.

### Enum singletons

`Category::Enum`: `Hardware=0`, `SystemServices=1`, `ApplicationStatus=2`, `Communications=3`.
`Status::Enum`: `Passive=0`, `Active=1`, `NeedsAttention=2`.

---

## 32. Quickshell.Services.UPower

### `UPowerQml` (singleton)

| Property | Type | RO notify |
| -------- | ---- | --------- |
| `displayDevice` | `UPowerDevice` | |
| `devices` | `UntypedObjectModel` | |
| `onBattery` | `bool` | `onBatteryChanged` |

### `UPowerDevice` — `QObject`

| Property | Type | RO notify |
| -------- | ---- | --------- |
| `type` | `UPowerDeviceType::Enum` | `typeChanged` |
| `powerSupply` | `bool` | `powerSupplyChanged` |
| `energy`, `energyCapacity`, `changeRate`, `timeToEmpty`, `timeToFull`, `percentage`, `healthPercentage` | `double` | `*Changed` |
| `isPresent`, `healthSupported`, `isLaptopBattery` | `bool` | `*Changed` |
| `state` | `UPowerDeviceState::Enum` | `stateChanged` |
| `iconName`, `nativePath`, `model` | `QString` | `*Changed` |
| `ready` | `bool` | `readyChanged` |

### `PowerProfilesQml` (singleton)

| Property | Type | RW | Notify |
| -------- | ---- | -- | ------ |
| `profile` | `PowerProfile::Enum` | RW | `profileChanged` |
| `hasPerformanceProfile` | `bool` | RO | `hasPerformanceProfileChanged` |
| `degradationReason` | `PerformanceDegradationReason::Enum` | RO | `degradationReasonChanged` |
| `holds` | `PowerProfileHold` (RO list) | | `holdsChanged` |

### `PowerProfileHold` (value type)

`profile: PowerProfile::Enum`, `applicationId: QString`, `reason: QString`.

### Enum singletons

| Name | Values |
| ---- | ------ |
| `PowerProfile` | `PowerSaver=0`, `Balanced=1`, `Performance=2`. |
| `PerformanceDegradationReason` | `None=0`, `LapDetected=1`, `HighTemperature=2`. |
| `UPowerDeviceState` | `Unknown=0`, `Charging=1`, `Discharging=2`, `Empty=3`, `FullyCharged=4`, `PendingCharge=5`, `PendingDischarge=6`. |
| `UPowerDeviceType` | (28 values starting with `Unknown=0`, `LinePower=1`, `Battery=2`, `Ups=3`, … up through `BluetoothGeneric=28`). |

---

## Reading guide

- **Enums vs singletons**: every `qmltypes` entry with `"isSingleton": true` is exposed as a singleton namespace via `import <module>; <Singleton>.Enum` — useful when you need `MprisPlaybackState.Paused` in bindings.
- **Attached properties**: Look for `"isAttached": true`. In QML, you write them as if they were members of the parent (e.g. `WlrLayershell.layer:`), not via `<attached id>.layer:`. Examples in this build: `BackgroundEffect`, `HyprlandToplevel`, `HyprlandWindow`, `WlrLayershell`.
- **`UntypedObjectModel`**: Almost every service returns these. Use them as a model (`Repeater { model: ... }`) and reach into individual properties via role bindings or instance lookups. They emit `objectInsertedPre/Post` and `objectRemovedPre/Post` signals if you need fine-grained change tracking.
- **Reload model**: The `Reloadable`/`ReloadPropagator`/`PostReloadHook` hierarchy lets you persist values across hot-reloads. Anything that survives a reload implements one of these.
- **Image provider**: `Quickshell.Icon` resolves icon names like `icon://theme/name`. See `Quickshell.iconPath()` for the underlying file path.
- **Hyprland/I3 layering**: Always prefer the singleton + model trio (`monitors`, `workspaces`, `toplevels`) instead of polling via dispatch; the bindings will auto-refresh.
- **ProcessContext**: Pass to `Quickshell.execDetached()` for one-shot commands needing precise cwd/env control.
- **Reloading with persistence**: Wrap long-lived state with `RetainableHook` or use `PersistentProperties`.

If you spot anything missing or need a specific example expanded, let me know which module and I'll add it.
