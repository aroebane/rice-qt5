// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.15
import QtQuick.Controls.impl 2.15
import QtQuick.Templates 2.15 as T
import rice 1.0

T.ScrollBar {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, implicitContentHeight + topPadding + bottomPadding)
    visible: control.policy !== T.ScrollBar.AlwaysOff
    contentItem: Rectangle {
        implicitWidth: Rice.scrollBarWidth
        implicitHeight: Rice.scrollBarWidth
        readonly property var look: Rice.look("scroll-bar", Rice.Handle,
            Rice.flags(control.enabled, control.hovered, control.pressed, false, control.activeFocus, control.visualFocus),
            Rice.border, "transparent", Rice.text, width, height)
        color: look.fill
        Behavior on color { enabled: Rice.motionDuration > 0; ColorAnimation { duration: Rice.motionDuration } }
    }
    background: Rectangle {
        implicitWidth: Rice.scrollBarWidth
        implicitHeight: Rice.scrollBarWidth
        color: Rice.window
        visible: control.size < 1
    }
}
