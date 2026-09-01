pragma Singleton

import QtQuick

QtObject {
    property var bar_bg_color: Colors.transparent;
    property var bar_section_margin: 6;
    property var bar_section_spacing: 2;

    property var launcher_width: 400;
    property var launcher_height: 10;
    property var launcher_rows: 8;
    property var launcher_scroll_off: 3;

    property var clipboard_width: 800;
    property var clipboard_rows: 8;
    property var clipboard_scroll_off: 2;

    property var dot_cell_size: font_size_medium * 1.3;
    property var dot_size: font_size_medium * 1.0;
    property var dot_border_thickness: 1.5;
    property var dot_spacing: 0;

    property var stats_spacing: 4

    property var pill_radius: 12
    property var pill_border_thickness: 2

    property var pill_bg_color: Colors.base
    property var pill_border_color: Colors.mantle

    property var font_family: "Maple Mono NF"
    property var font_size_small: 16
    property var font_size_medium: 19
    property var font_size_large: 22
}
