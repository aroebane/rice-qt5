// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.15
import QtQuick.Controls.impl 2.15
import QtQuick.Templates 2.15 as T
import rice 1.0

T.MenuSeparator {
    padding: Rice.padding / 2
    contentItem: Rectangle {
        implicitWidth: 120
        implicitHeight: Rice.borderWidth
        color: Rice.border
    }
}
