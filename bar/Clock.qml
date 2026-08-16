import QtQuick
import QtQuick.Layouts
import "../config"
import "../primitives"

Pill {
    Text {
        id: clock_date;
        color: Colors.sky;
        font {
            family: Config.font_family;
            pixelSize: Config.font_size_small;
            bold: true;
        }
        text: Qt.formatDateTime(new Date(), "ddd-dd");
    }
    Separator{}
    Text {
        id: clock_time;
        color: Colors.lavender;
        font {
            family: Config.font_family;
            pixelSize: Config.font_size_medium;
            bold: true;
        }
        text: Qt.formatDateTime(new Date(), "HH:mm");
    }
    Separator{}
    Text {
        id: clock_seconds;
        color: Colors.green;
        font {
            family: Config.font_family;
            pixelSize: Config.font_size_small;
            bold: true;
        }
        text: Qt.formatDateTime(new Date(), "ss");
    }

    Timer {
        interval: 1;
        running: true;
        repeat: true;
        onTriggered: {
            clock_date.text = Qt.formatDateTime(new Date(), "ddd-dd");
            clock_time.text = Qt.formatDateTime(new Date(), "HH:mm");
            clock_seconds.text = Qt.formatDateTime(new Date(), "ss");
        }
    }
}
