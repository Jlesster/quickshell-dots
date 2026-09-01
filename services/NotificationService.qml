pragma Singleton
import Quickshell
import Quickshell.Wayland
import Quickshell.Widgets
import Quickshell.Services.Notifications
import QtQuick
import QtQuick.Layouts
import "../config"
import "../primitives"

Scope {
    id: root

    property NotificationServer server: NotificationServer {
        id: server
        bodySupported: true
        imageSupported: true
        actionsSupported: true
        bodyMarkupSupported: true
        onNotification: n => {
            n.tracked = true
            console.log("APP:", n.appName)
            console.log("ICON:", n.appIcon)
            console.log("IMAGE:", n.image)
            console.log("DESKTOP:", n.desktopEntry)
            list.append({
                    appName: n.appName,
                    summary: n.summary,
                    body: n.body,
                    time: Qt.formatDateTime(new Date(), "HH:mm")
            })
        }
    }
    property ListModel list: ListModel{}
    function clear() { list.clear() }

    PanelWindow {
        anchors {top: true; right: true}
        margins {top: 28; right: 12}

        implicitWidth: 380
        implicitHeight: Math.max(1, column.implicitHeight)
        color: "transparent"

        exclusionMode: ExclusionMode.Ignore

        ColumnLayout {
            id: column
            width: parent.width
            implicitHeight: card.modelData.height
            spacing: 10

            Repeater {
                model: root.server.trackedNotifications

                delegate: Pill {
                    id: card
                    required property var modelData

                    Timer {
                        running: card.modelData.urgency !== NotificationUrgency.Critical
                        interval: 5000
                        onTriggered: card.modelData.dismiss()
                    }

                    Layout.fillWidth: true
                    Layout.preferredHeight: 60
                    radius: 8
                    color: Colors.base
                    border.width: 2
                    border.color: modelData.urgency === NotificationUrgency.Critical
                    ? Colors.red : Colors.mantle

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 10

                        IconImage {
                            Layout.preferredWidth: 36
                            Layout.preferredHeight: 36
                            Layout.alignment: Qt.AlignTop
                            source: card.modelData.image || card.modelData.appIcon
                        }
                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 2

                            Text {
                                Layout.fillWidth: true
                                text: card.modelData.summary
                                color: Colors.teal
                                font.family: Config.font_family
                                font.pixelSize: Config.font_size_small + 2
                                font.bold: true
                                elide: Text.ElideRight
                            }
                            Text {
                                Layout.fillWidth: true
                                visible: text !== ""
                                text: card.modelData.body
                                color: Colors.text
                                font.family: Config.font_family
                                font.pixelSize: Config.font_size_small
                                wrapMode: Text.WordWrap
                            }
                        }
                    }
                    MouseArea {
                        anchors.fill: parent
                        onClicked: card.modelData.dismiss()
                    }
                }
            }
        }
    }
}
