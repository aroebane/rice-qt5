// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.15
import Qt.labs.calendar 1.0
import rice 1.0

AbstractWeekNumberColumn {
    id: control

    implicitWidth: Math.max(background ? background.implicitWidth : 0,
                            contentItem.implicitWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(background ? background.implicitHeight : 0,
                             contentItem.implicitHeight + topPadding + bottomPadding)

    spacing: Rice.spacing
    leftPadding: Rice.spacing
    rightPadding: Rice.spacing
    font.bold: true

    delegate: Text {
        text: model.weekNumber
        font: control.font
        color: control.enabled ? Rice.windowText : Rice.disabledText
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }

    contentItem: Column {
        spacing: control.spacing
        Repeater {
            model: control.source
            delegate: control.delegate
        }
    }
}
