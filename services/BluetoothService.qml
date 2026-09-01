import QtQuick
import Quickshell.Bluetooth
import "../config"

Row {
    id: btIndicator
    spacing: 4
    visible: Bluetooth.defaultAdapter && Bluetooth.defaultAdapter.enabled

    property var connectedDevice: {
        const adapter = Bluetooth.defaultAdapter
        if(!adapter) return null;
        for(const dev of adapter.devices.values) {
            if(dev.connected) return dev;
        }
        return null;
    }

    Text {
        text: connectedDevice ? "\uf294" : "\uf293"
        color: connectedDevice ? Colors.blue : Colors.overlay0
        font.family: Config.font_family_icons ?? Config.font_family
        font.pixelSize: Config.font_size_small
        font.bold: true
    }
    Text {
        visible: connectedDevice !== null && connectedDevice.batteryAvailable
        text: connectedDevice ? Math.round(connectedDevice.battery * 100) + "%" : ""
        color: Colors.lavender
        font.family: Config.font_family
        font.pixelSize: Config.font_size_small
        font.bold: true
    }
}
