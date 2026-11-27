// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.15
import QtQuick.Controls.impl 2.15
import QtQuick.Templates 2.15 as T
import rice 1.0

T.Label {
    color: enabled ? Rice.windowText : Rice.disabledText
    linkColor: Rice.primary
}
