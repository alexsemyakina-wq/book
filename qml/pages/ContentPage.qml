// SPDX-FileCopyrightText: 2024-2025 Open Mobile Platform LLC <community@omp.ru>
// SPDX-License-Identifier: BSD-3-Clause

import QtQuick 2.0
import Sailfish.Silica 1.0
import Aurora.Controls 1.0
import ru.omp.amberpdf 1.0

Page {
    id: root

    property string pdfPath

    readonly property var statesNames: ["correctWork", "loadingDocument", "badFile", "fileNotFound"]

    backNavigation: true

    objectName: "contentPage"
    allowedOrientations: Orientation.All
    state: root.statesNames[1]

    onStatusChanged: {
        if (pageStack.currentPage.objectName === objectName) {
            if (status === PageStatus.Active && state === statesNames[1]) {
                pdfPagesView.pdfPath = pdfPath;
            }
        }
    }

    TextArea {
        id: errorText

        width: parent.width
        visible: root.state !== root.statesNames[0]
        color: Theme.highlightColor
        readOnly: true
        horizontalAlignment: TextEdit.AlignHCenter
        font.pixelSize: Theme.fontSizeExtraLarge
        anchors {
            verticalCenter: parent.verticalCenter
            horizontalCenter: parent.horizontalCenter
        }

        background: Rectangle {
            color: "transparent"
            border.color: "transparent"
        }
    }

    PdfView {
        id: pdfPagesView

        property real previousStatus: PdfDocument.Null

        documentProvider: pdfiumProvider
        clip: true
        width: parent.width
        height: parent.height
        annotationsPaint: false
        notesPaint: false
        anchors.horizontalCenter: parent.horizontalCenter
        // deviceOrientation: root.orientation

        onClickedUrl: Qt.openUrlExternally(url)

        onStatusChanged: {
            progressBar.value = status;
            if (previousStatus === status)
                return
            switch (previousStatus) {
            case PdfDocument.Null:
                root.state = (status === PdfDocument.Loading ? root.statesNames[1] : root.statesNames[2])
                break
            case PdfDocument.Loading:
                root.state = (status === PdfDocument.Ready ? root.statesNames[0] : root.statesNames[2])
                break
            case PdfDocument.Ready:
                root.state = root.statesNames[3]
                previousStatus = PdfDocument.Error
                break
            }

            if (previousStatus !== PdfDocument.Error)
                previousStatus = status
        }
    }

    PdfDocument {
        id: pdfiumProvider

        objectName: "pdfDocument"
    }

    Item {
        id: progressItem

        anchors {
            left: parent.left
            right: parent.right
            bottom: parent.bottom
        }
        visible: pdfPagesView.status !== PdfDocument.Ready
        height: Theme.itemSizeMedium

        Column {
            anchors.fill: parent
            ProgressBar {
                id: progressBar

                anchors {
                    left: parent.left
                    right: parent.right
                }
                minimumValue: PdfDocument.Null
                maximumValue: PdfDocument.Ready
            }
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                color: Theme.highlightColor
                font.pixelSize: Theme.fontSizeLarge
                horizontalAlignment: Text.AlignHCenter
                text: pdfPagesView.status === PdfDocument.Loading ? qsTr("Document is loading") : ""
            }
        }
    }

    states: [
        State {
            name: root.statesNames[0]

            PropertyChanges {
                target: pdfPagesView
                visible: true
            }
        },
        State {
            name: root.statesNames[1]

            PropertyChanges {
                target: pdfPagesView
                visible: false
            }
        },
        State {
            name: root.statesNames[2]

            PropertyChanges {
                target: root
                pdfPath: ""
            }
            PropertyChanges {
                target: errorText
                text: qsTr("Could not open document")
            }
            PropertyChanges {
                target: pdfPagesView
                enabled: false
            }
        },
        State {
            name: root.statesNames[3]

            PropertyChanges {
                target: root
                pdfPath: ""
            }
            PropertyChanges {
                target: errorText
                text: qsTr("File not found")
            }
            PropertyChanges {
                target: pdfPagesView
                enabled: false
            }
        }
    ]
}
