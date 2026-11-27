// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.15
import QtQuick.Controls.impl 2.15
import QtQuick.Templates 2.15 as T
import rice 1.0

T.ToolBar {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, contentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, contentHeight + topPadding + bottomPadding)
    spacing: Rice.spacing
    padding: Rice.padding
    background: Rectangle {
        implicitHeight: Rice.controlHeight
        color: Rice.window
        Rectangle {
            width: parent.width
            height: Rice.borderWidth
            y: control.position === T.ToolBar.Footer ? 0 : parent.height - height
            color: Rice.border
        }
    }
}
