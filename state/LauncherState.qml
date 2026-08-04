pragma Singleton
import QtQuick

QtObject {
    property bool launcher_expanded: false;
    property bool clipboard_expanded: false;
    property string suggestion: "";
    property var results: [];
    property int highlightedIndex: -1;

    property real anchorX: 0;
    property real anchorY: 0;
    property real anchorWidth: 0;
    property real anchorHeight: 0;
}
