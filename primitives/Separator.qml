import QtQuick
import "../config"

Text {
    id: separator;
    color: Colors.overlay0;
    font {
        family: Config.font_family;
        pixelSize: Config.font_size_small;
    }
    text: "/";
}
