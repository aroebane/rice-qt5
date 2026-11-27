// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.15
import QtQuick.Controls.impl 2.15
import QtQuick.Templates 2.15 as T
import rice 1.0

T.Dialog {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset, contentWidth + leftPadding + rightPadding, implicitHeaderWidth, implicitFooterWidth)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             contentHeight + topPadding + bottomPadding
                             + (implicitHeaderHeight > 0 ? implicitHeaderHeight + spacing : 0)
                             + (implicitFooterHeight > 0 ? implicitFooterHeight + spacing : 0))
    padding: Rice.padding * 2
    spacing: Rice.spacing
    header: Label {
        text: control.title
        visible: control.title
        elide: Label.ElideRight
        font.bold: true
        padding: Rice.padding * 2
    }
    footer: DialogButtonBox {
        visible: count > 0
    }
    background: Rectangle {
        radius: Rice.radiusFor(Rice.Menu, width, height)
        color: Rice.elevated
        border.width: Rice.borderWidth
        border.color: Rice.border
    }
    T.Overlay.modal: Rectangle { color: Rice.alpha(Rice.scrim, 0.5) }
    T.Overlay.modeless: Rectangle { color: Rice.alpha(Rice.scrim, 0.12) }
}
