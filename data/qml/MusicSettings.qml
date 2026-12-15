/*
 * Interstellar - Background Music Settings
 * Based on Stellarium Mobile (GPL-2.0)
 */

import QtQuick 2.2
import Qt.labs.settings 1.0

StelDialog {
    id: root
    title: qsTr("Background Music")
    width: rootStyle.niceMenuWidth

    Settings {
        id: musicSettings
        category: "audio"
        property bool backgroundMusicEnabled: true
    }

    Column {
        width: parent.width
        StelListItem {
            checkbox: true
            text: qsTr("Background music")
            checked: musicSettings.backgroundMusicEnabled
            onClicked: {
                musicSettings.backgroundMusicEnabled = !musicSettings.backgroundMusicEnabled
            }
        }
        Item {
            width: parent.width
            height: rootStyle.margin
        }
        Text {
            anchors {
                left: parent.left
                right: parent.right
                margins: rootStyle.margin
            }
            color: "white"
            opacity: 0.7
            wrapMode: Text.WordWrap
            font.pixelSize: rootStyle.fontSmallSize
            text: qsTr("Plays snowfall.ogg in the background. Default: ON.")
        }
    }
}
