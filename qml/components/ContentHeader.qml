// SPDX-FileCopyrightText: 2024 Open Mobile Platform LLC <community@omp.ru>
// SPDX-License-Identifier: BSD-3-Clause

import QtQuick 2.6
import Sailfish.Silica 1.0
import Aurora.Controls 1.0

Item {
    id: contentHeader

    property alias title: appBar.headerText

    width: parent.width
    height: appBar.height

    AppBar {
        id: appBar
    }
}
