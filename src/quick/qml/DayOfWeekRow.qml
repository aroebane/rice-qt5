// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.15
import Qt.labs.calendar 1.0
import rice 1.0

AbstractDayOfWeekRow {
    id: control

    implicitWidth: Math.max(background ? background.implicitWidth : 0,
                            contentItem.implicitWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(background ? background.implicitHeight : 0,
                             contentItem.implicitHeight + topPadding + bottomPadding)

    spacing: Rice.spacing
    topPadding: Rice.spacing
    bottomPadding: Rice.spacing
    font.bold: true

    delegate: Text {
        text: model.shortName
        font: control.font
        color: control.enabled ? Rice.windowText : Rice.disabledText
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    contentItem: Row {
        spacing: control.spacing
        Repeater {
            model: control.source
            delegate: control.delegate
        }
    }
}
