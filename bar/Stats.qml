import QtQuick
import Quickshell
import Quickshell.Io
import QtQuick.Layouts
import "../config"
import "../primitives"

Item {
    id: stats;
    implicitWidth: row.implicitWidth;
    implicitHeight: row.implicitHeight;

    property var cpu_usage: 0;
    property var ram_usage: 0;
    property var bat_percent: 0;
    property var prev_idle: 0;
    property var prev_total: 0;
    property bool bat_charge_state: false;

    FileView {
        id: cpu_file;
        path: "/proc/stat";
        blockLoading: true;
    }
    FileView {
        id: ram_file;
        path: "/proc/meminfo";
        blockLoading: true;
    }
    FileView {
        id: bat_file;
        path: "/sys/class/power_supply/BAT1/capacity";
        blockLoading: true;
        printErrors: false;
    }
    FileView {
        id: bat_state;
        path: "/sys/class/power_supply/BAT1/status";
        blockLoading: true;
        printErrors: false;
    }

    function bat_icon_compute(charging, percent) {
        if(charging) return "󰂄";
        if (percent >= 90) return "󰁹";
        else if (percent >= 80 && percent < 90) return "󰂂";
        else if (percent >= 70 && percent < 80) return "󰂁";
        else if (percent >= 60 && percent < 70) return "󰂀";
        else if (percent >= 50 && percent < 60) return "󰁿";
        else if (percent >= 40 && percent < 50) return "󰁾";
        else if (percent >= 30 && percent < 40) return "󰁽";
        else if (percent >= 20 && percent < 30) return "󰁼";
        else if (percent >= 10 && percent < 20) return "󰁻";
        else return "󰁺";
    }

    function color_percentage(stat, percentage) {
        switch(stat) {
            case bat: {
                if(percentage <= 30) return Colors.red;
                if(percentage <= 65) return Colors.yellow;
                return Colors.teal;
            }
            default: {
                if(percentage >= 80) return Colors.red;
                if(percentage >= 50) return Colors.yellow;
                return Colors.teal;
            }
        }
    }

    Timer {
        interval: 2000;
        running: true;
        repeat: true;
        triggeredOnStart: true;
        onTriggered: {
            cpu_file.reload();
            ram_file.reload();
            bat_file.reload();
            bat_state.reload();

            bat_charge_state = bat_state.text().includes('Charging');

            const cpu_line = cpu_file.text().split("\n")[0];
            const f = cpu_line.trim().split(/\s+/).slice(1).map(Number);
            const [user, nice, system, idle, iowait, irq, softirq, steal] = f

            const idle_all = idle + iowait;
            const total = user + nice + system + idle + iowait + irq + softirq + steal;
            const diff_idle = idle_all - prev_idle;
            const diff_total = total - prev_total;

            if(diff_total > 0) {
                cpu_usage = Math.round(100 * (diff_total - diff_idle) / diff_total);
            }

            prev_idle = idle_all;
            prev_total = total;

            const ram_text = ram_file.text();
            const ram_total = Number(ram_text.match(/MemTotal:\s+(\d+)/)[1]);
            const ram_avail = Number(ram_text.match(/MemAvailable:\s+(\d+)/)[1]);
            ram_usage = Math.round((ram_total - ram_avail) * 100 / ram_total);

            const bat_text = bat_file.text().trim();
            bat_percent = bat_text.length > 0 ? Number(bat_text) : 0;
        }
    }

    FontMetrics {
        id: stats_metrics
        font.family: Config.font_family
        font.pixelSize: Config.font_size_small
        font.bold: true
    }

    RowLayout {
        id: row;
        anchors.fill: parent;
        spacing: Config.stats_spacing;

        Pill {
            id: cpu
            Text {
                text: " ";
                color: color_percentage(cpu, cpu_usage);
                horizontalAlignment: Text.AlignLeft;
                font {
                    family: Config.font_family;
                    pixelSize: Config.font_size_small;
                    bold: true
                }
            }
            Text {
                text: " " + cpu_usage + "%";
                color: color_percentage(cpu, cpu_usage);
                Layout.fillWidth: true
                Layout.preferredWidth: stats_metrics.advanceWidth("100%");
                horizontalAlignment: Text.AlignRight;
                font {
                    family: Config.font_family;
                    pixelSize: Config.font_size_small;
                    bold: true
                }
            }
        }
        Pill {
            id: ram
            Text {
                text: " "
                color: color_percentage(ram, ram_usage);
                horizontalAlignment: Text.AlignLeft;
                font {
                    family: Config.font_family;
                    pixelSize: Config.font_size_small;
                    bold: true
                }
            }
            Text {
                text: " " + ram_usage + "%";
                color: color_percentage(ram, ram_usage);
                Layout.fillWidth: true
                Layout.preferredWidth: stats_metrics.advanceWidth("100%");
                horizontalAlignment: Text.AlignRight;
                font {
                    family: Config.font_family;
                    pixelSize: Config.font_size_small;
                    bold: true
                }
            }
        }
        Pill {
            id: bat
            Text {
                text: bat_icon_compute(bat_charge_state, bat_percent);
                color: color_percentage(bat, bat_percent);
                horizontalAlignment: Text.AlignLeft;
                font {
                    family: Config.font_family;
                    pixelSize: Config.font_size_small;
                    bold: true
                }
            }
            Text {
                text: " " + bat_percent + "%";
                color: color_percentage(bat, bat_percent);
                Layout.fillWidth: true
                Layout.preferredWidth: stats_metrics.advanceWidth(" 100%");
                horizontalAlignment: Text.AlignRight;
                font {
                    family: Config.font_family;
                    pixelSize: Config.font_size_small;
                    bold: true
                }
            }
        }
    }
}
