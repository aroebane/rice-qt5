// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.15
import QtQuick.Controls.impl 2.15
import QtQuick.Templates 2.15 as T
import rice 1.0

T.Drawer {
    id: control
    parent: T.Overlay.overlay
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, contentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, contentHeight + topPadding + bottomPadding)
    topPadding: (edge === Qt.BottomEdge)
    leftPadding: (edge === Qt.RightEdge)
    rightPadding: (edge === Qt.LeftEdge)
    bottomPadding: (edge === Qt.TopEdge)
    // The slide is the popup's position moving 0 -> 1: without a transition the drawer opens but never
    // leaves its closed position. Its length is the theme's [Motion] duration (0 = it just appears).
    enter: Transition { NumberAnimation { duration: Rice.motionDuration } }
    exit: Transition { NumberAnimation { duration: Rice.motionDuration } }
    background: Rectangle {
        color: Rice.elevated
        Rectangle {
            readonly property bool horizontal: control.edge === Qt.LeftEdge || control.edge === Qt.RightEdge
            width: horizontal ? Rice.borderWidth : parent.width
            height: horizontal ? parent.height : Rice.borderWidth
            x: control.edge === Qt.LeftEdge ? parent.width - width : 0
            y: control.edge === Qt.TopEdge ? parent.height - height : 0
            color: Rice.border
        }
    }
    T.Overlay.modal: Rectangle { color: Rice.alpha(Rice.scrim, 0.5) }
    T.Overlay.modeless: Rectangle { color: Rice.alpha(Rice.scrim, 0.12) }
}
