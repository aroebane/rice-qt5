// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.15
import QtQuick.Controls.impl 2.15
import QtQuick.Templates 2.15 as T
import rice 1.0

T.Popup {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, contentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, contentHeight + topPadding + bottomPadding)
    padding: Rice.padding
    background: Rectangle {
        radius: Rice.radiusFor(Rice.Menu, width, height)
        color: Rice.elevated
        border.width: Rice.borderWidth
        border.color: Rice.border
    }
    T.Overlay.modal: Rectangle { color: Rice.alpha(Rice.scrim, 0.5) }
    T.Overlay.modeless: Rectangle { color: Rice.alpha(Rice.scrim, 0.12) }
}
