import Quickshell
import QtQuick

ShellRoot {
    PanelWindow {
        anchors {
            top: true
            left: true
            right: true
        }

        implicitHeight: 32
        color: "#181818"

        SystemClock {
            id: clock
            precision: SystemClock.Seconds
        }

        Text {
            anchors.centerIn: parent
            text: Qt.formatDateTime(clock.date, "HH:mm")
            color: "#ffffff"
            font.pixelSize: 14
        }
    }
}

