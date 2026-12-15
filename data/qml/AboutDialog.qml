/*
 * Stellarium
 * Copyright (C) 2013 Fabien Chereau
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License
 * as published by the Free Software Foundation; either version 2
 * of the License, or (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software
 * Foundation, Inc., 51 Franklin Street, Suite 500, Boston, MA  02110-1335, USA.
 */

import QtQuick 2.2

StelDialog {
	id: root
	title: qsTr("About")
	width: rootStyle.niceMenuWidth
	withMargins: true

	Column {
		id: column
		spacing: rootStyle.margin
		width: parent.width
		height: childrenRect.height

		Text {
			color: "white"
			font.pixelSize: rootStyle.fontSmallSize
			text: "<h2>Interstellar v" + stellarium.version + "<br></h2>Developer: Qosim Khoiri<br/>Based on Stellarium Mobile (GPL-2.0)"
			width: parent.width
			horizontalAlignment: Text.AlignHCenter
			wrapMode: Text.Wrap
		}

		Image {
			source: "images/about-logo.png"
			width: parent.width * 0.6
			anchors.horizontalCenter: parent.horizontalCenter
			fillMode: Image.PreserveAspectFit
			smooth: true
		}
		
		Text {
			width: parent.width
			horizontalAlignment: Text.AlignHCenter
			color: "#2166cd"
			font.pixelSize: rootStyle.fontSmallSize
			text: "Contact on WhatsApp"
			MouseArea {
				anchors.fill: parent
				onClicked: {
					Qt.openUrlExternally("https://wa.me/16838884004")
				}
			}
		}
		
		Text {
			color: "white"
			font.pixelSize: rootStyle.fontSmallSize
			text: "Interstellar is an independently maintained build by Qosim Khoiri.\n\nBased on Stellarium / Stellarium Mobile source code.\nCopyright (C) 2000-2014 Fabien Chéreau et al.\nLicensed under the GNU General Public License v2.0 (GPL-2.0).\n\nThis application includes third-party components under their respective licenses. See COPYING and source notices."
			width: parent.width
			horizontalAlignment: Text.AlignHCenter
			wrapMode: Text.Wrap
		}
	}
}
