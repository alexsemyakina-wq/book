// SPDX-FileCopyrightText: 2024 Open Mobile Platform LLC <community@omp.ru>
// SPDX-License-Identifier: BSD-3-Clause

import QtQuick 2.0
import Sailfish.Silica 1.0
import Aurora.Controls 1.0

Page {
    id: root

    function chooseFile(path) {
        while (pageStack.depth > 1) {
            pageStack.pop(undefined, PageStackAction.Immediate);
        }
        pageStack.push(Qt.resolvedUrl("ContentPage.qml"), {
                           "pdfPath": path === undefined ? "" : path
                       });
    }

    objectName: "filesPage"
    allowedOrientations: Orientation.All

    AppBar {
        id: topBar

        headerText: qsTr("Каталог")

        AppBarSpacer {}
    }

    SilicaListView {
        id: filesView
        objectName: "filesView"
        anchors.fill: parent
        anchors.topMargin: topBar.height
        delegate: fileDelegateComponent
        model: ListModel {
            ListElement {
                fileName: "Кафе на краю земли - Джон П. Стрелеки"
                filePath: "/usr/share/ru.template.Book/qml/data/Kafe_na_krayu_zemli.pdf"
            }
            ListElement {
                fileName: "Рассвет Жатвы - Сьюзен Коллинз"
                filePath: "/usr/share/ru.template.Book/qml/data/Rassvet_Zhatvy_-_Syuzen_Kollinz.pdf"
            }
            ListElement {
                fileName: "Скорбь Сатаны - Мария Корелли"
                filePath: "/usr/share/ru.template.Book/qml/data/13442479_korelli_skorb_satany.pdf"
            }
            ListElement {
                fileName: "1984 - Джордж Оруэлл"
                filePath: "/usr/share/ru.template.Book/qml/data/Oruell_Dzhordzh_-_1984_novy_perevod__Roman_-_Alpina_Proza_Alpina_Antiutopii_-_2021_a4.pdf"
            }
            ListElement {
                fileName: "По ком звонит колокол - Эрнест Хемингуэй"
                filePath: "/usr/share/ru.template.Book/qml/data/3028d27c639560210f52cbdbb3de71db.pdf"
            }
            ListElement {
                fileName: "Робинзон Крузо - Даниэль Дефо"
                filePath: "/usr/share/ru.template.Book/qml/data/defo_robinzon_kruzo_ru.pdf"
            }
            ListElement {
                fileName: "Зелёная миля - Стивен Кинг"
                filePath: "/usr/share/ru.template.Book/qml/data/Stiven-King-Zelenaya-milya2.pdf"
            }
            ListElement {
                fileName: "Мастер и Маргарита - Михаил Булгаков"
                filePath: "/usr/share/ru.template.Book/qml/data/Master-i-Margarita.pdf"
            }
            ListElement {
                fileName: "Отцы и дети - И.С. Тургенев"
                filePath: "/usr/share/ru.template.Book/qml/data/Turgenev_Otcy_i_deti.pdf"
            }
            ListElement {
                fileName: "Приключения Оливера Твиста - Чарльз Диккенс"
                filePath: "/usr/share/ru.template.Book/qml/data/Dikkens_Priklyucheniya_Olivera_Tvista.pdf"
            }
        }
    }

    Component {
        id: fileDelegateComponent

        ListItem {
            id: fileDelegate

            onClicked: root.chooseFile(model.filePath)

            objectName: "delegateItem"
            contentHeight: Theme.itemSizeMedium


            Icon {
                id: fileIcon

                objectName: "fileIcon"
                anchors {
                    left: parent.left
                    leftMargin: Theme.horizontalPageMargin
                    verticalCenter: parent.verticalCenter
                }
                source: "image://theme/icon-m-pdf-file-light"
            }

            Column {
                objectName: "delegateColumn"
                anchors {
                    left: fileIcon.right
                    leftMargin: Theme.paddingMedium
                    right: parent.right
                    rightMargin: Theme.horizontalPageMargin
                    verticalCenter: parent.verticalCenter
                }

                Label {
                    objectName: "filenameLabel"
                    width: parent.width
                    color: fileDelegate.highlighted ? Theme.LightOnDark : Theme.primaryColor
                    text: model.fileName
                    textFormat: Text.PlainText
                    font.pixelSize: Theme.fontSizeMedium
                    truncationMode: TruncationMode.Fade
                }
            }
        }
    }
}
