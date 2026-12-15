/*
 * Interstellar - Sensor settings entry (GPL-2.0)
 */
import QtQuick 2.2

StelDialog {
    id: root
    title: qsTr("Sensors")
    width: rootStyle.niceMenuWidth

    Column {
        width: parent.width
        StelListItem {
            checkbox: true
            text: qsTr("Use device sensors")
            action: "actionSensorsControl"
            setting: "gui/flag_enable_sensors"
        }
    }
}
