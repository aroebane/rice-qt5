// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.15
import QtQuick.Controls.impl 2.15
import QtQuick.Window 2.15
import QtQuick.Templates 2.15 as T
import rice 1.0

T.Menu {
    id: control
    margins: 0
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, contentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset, contentHeight + topPadding + bottomPadding)
    padding: Rice.borderWidth
    delegate: MenuItem { }
    contentItem: ListView {
        implicitHeight: contentHeight
        model: control.contentModel
        interactive: Window.window ? contentHeight + control.topPadding + control.bottomPadding > Window.window.height : false
        clip: true
        currentIndex: control.currentIndex
        T.ScrollIndicator.vertical: T.ScrollIndicator { }
    }
    background: Rectangle {
        implicitWidth: 160
        implicitHeight: Rice.controlHeight
        radius: Rice.radiusFor(Rice.Menu, width, height)
        color: Rice.elevated
        border.width: Rice.borderWidth
        border.color: Rice.border
    }
    T.Overlay.modal: Rectangle { color: Rice.alpha(Rice.scrim, 0.5) }
    T.Overlay.modeless: Rectangle { color: Rice.alpha(Rice.scrim, 0.12) }
}
