// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.15
import QtQuick.Controls.impl 2.15
import QtQuick.Templates 2.15 as T
import rice 1.0

T.ToolSeparator {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, implicitContentHeight + topPadding + bottomPadding)
    padding: Rice.padding
    verticalPadding: Rice.padding * 2
    contentItem: Rectangle {
        implicitWidth: control.vertical ? Rice.borderWidth : Rice.controlHeight
        implicitHeight: control.vertical ? Rice.controlHeight : Rice.borderWidth
        color: Rice.border
    }
}
