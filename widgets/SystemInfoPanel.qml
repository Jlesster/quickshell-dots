import QtQuick
import QtQuick.Layouts
import "../config"
import "../primitives"
import "../services"
import "../state"

Rectangle {
    id: root
    readonly property int pad: 10
    readonly property int maxListHeight: 260

    color: Config.pill_border_color
    topLeftRadius: 0
    topRightRadius: 0
    bottomLeftRadius: Config.pill_radius
    bottomRightRadius: Config.pill_radius

    implicitWidth: PillOverlayState.anchorWidth
    implicitHeight: layout.implicitHeight + pad * 2

    Rectangle {
        id: fill
        anchors {
            left: parent.left
            right: parent.right
            top: parent.top
            bottom: parent.bottom
            leftMargin: Config.pill_border_thickness
            rightMargin: Config.pill_border_thickness
            bottomMargin: Config.pill_border_thickness
        }
        color: Config.pill_bg_color
        topLeftRadius: 0
        topRightRadius: 0
        bottomLeftRadius: Config.pill_radius
        bottomRightRadius: Config.pill_radius

        ColumnLayout {
            id: layout
            anchors {
                top: parent.top
                left: parent.left
                right: parent.right
                margins: root.pad
            }
            spacing: 8

            RowLayout {
                Layout.fillWidth: true
                spacing: 6

                // Pill {
                //     Layout.fillWidth: true
                //     property bool active: false
                //     Text { text: "DND"; color: Colors.text }
                //     MouseArea { anchors.fill: parent; onClicked: parent.active = !parent.active }
                // }
                // Pill {
                //     Layout.fillWidth: true
                //     property bool active: true
                //     Text { text: "WiFi"; color: Colors.text }
                //     MouseArea { anchors.fill: parent; onClicked: parent.active = !parent.active }
                // }
                // Pill {
                //     Layout.fillWidth: true
                //     property bool active: true
                //     Text { text: "Bluetooth"; color: Colors.text }
                //     MouseArea { anchors.fill: parent; onClicked: parent.active = !parent.active }
                // }
            }
            RowLayout {
                Layout.fillWidth: true
                Text {
                    Layout.fillWidth: true
                    text: "Notifications"
                    color: Colors.lavender
                    font {
                        family: Config.font_family;
                        pixelSize: Config.font_size_small;
                        bold: true;
                    }
                }
                Item {
                    Layout.preferredWidth: clearText.implicitWidth
                    Layout.preferredHeight: clearText.implicitHeight
                    visible: NotificationService.list.count > 0
                    Text {
                        id: clearText
                        text: "Clear"
                        color: Colors.red
                        font {
                            family: Config.font_family;
                            pixelSize: Config.font_size_small;
                            bold: true;
                        }
                    }
                    MouseArea { anchors.fill: parent; onClicked: NotificationService.clear() }
                }
            }
            Text {
                Layout.fillWidth: true
                visible: NotificationService.list.count === 0
                text: "No Notifications"
                color: Colors.text
                font { family: Config.font_family; pixelSize: Config.font_size_small }
            }
            ListView {
                Layout.fillWidth: true
                Layout.preferredHeight: Math.min(contentHeight, root.maxListHeight)
                visible: NotificationService.list.count > 0
                clip: true
                spacing: 4
                model: NotificationService.list

                delegate: Rectangle {
                    width: ListView.view.width
                    height: notifCol.implicitHeight + 12
                    radius: Config.pill_radius
                    color: Colors.mantle

                    ColumnLayout {
                        id: notifCol
                        anchors {
                            left: parent.left;
                            right: parent.right;
                            verticalCenter: parent.verticalCenter;
                            margins: 8;
                        }
                        spacing: 2

                        RowLayout {
                            Layout.fillWidth: true
                            Text {
                                text: model.appName
                                color: Colors.lavender
                                font {
                                    family: Config.font_family;
                                    pixelSize: Config.font_size_small;
                                    bold: true
                                }
                                elide: Text.ElideRight
                            }
                            Text {
                                text: model.time
                                color: Colors.text
                                font {
                                    family: Config.font_family;
                                    pixelSize: Config.font_size_small;
                                }
                            }
                        }
                        Text {
                            Layout.fillWidth: true
                            text: model.summary
                            color: Colors.text
                            font {
                                family: Config.font_family;
                                pixelSize: Config.font_size_small;
                            }
                            wrapMode: Text.WordWrap
                            maximumLineCount: 2
                            elide: Text.ElideRight
                        }
                    }
                }
            }
        }
    }
}
